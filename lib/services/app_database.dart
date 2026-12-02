import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import 'app_database_tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    MealRecords,
    WeightRecords,
    DailyLifestyleRecords,
    ActivityRecords,
    FastRecords,
    FavoriteRecipeRecords,
    ShoppingItemRecords,
    RecipeCacheRecords,
    RecipeTranslationRecords,
    SyncQueueRecords,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @visibleForTesting
  AppDatabase.forTesting(super.executor);

  static const int maxRecipeCacheEntries = 150;
  static const int maxRecipeTranslationEntries = 300;

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {
          // Future schema upgrades must add explicit migration steps here.
        },
      );

  static QueryExecutor _openConnection() {
    return LazyDatabase(() async {
      if (kIsWeb) {
        throw UnsupportedError('Native SQLite is unavailable on Web.');
      }
      final dir = await getApplicationDocumentsDirectory();
      final file =
          File('${dir.path}${Platform.pathSeparator}yakurtlife.sqlite');
      return NativeDatabase.createInBackground(file);
    });
  }

  // ── Recipe cache & translation helpers with TTL + LRU eviction ───────────

  Future<RecipeCacheRecord?> readValidRecipeCache(
    String cacheKey, {
    DateTime? now,
    bool allowExpired = false,
  }) async {
    final row = await (select(recipeCacheRecords)
          ..where((t) => t.cacheKey.equals(cacheKey)))
        .getSingleOrNull();
    if (row == null) {
      return null;
    }
    final nowMs = (now ?? DateTime.now()).millisecondsSinceEpoch;
    if (!allowExpired && row.expiresAtMs < nowMs) {
      return null;
    }
    await (update(recipeCacheRecords)
          ..where((t) => t.cacheKey.equals(cacheKey)))
        .write(RecipeCacheRecordsCompanion(lastAccessedAtMs: Value(nowMs)));
    return row;
  }

  Future<void> writeRecipeCache({
    required String cacheKey,
    required String payloadJson,
    Duration ttl = const Duration(hours: 24),
    DateTime? now,
  }) async {
    final nowMs = (now ?? DateTime.now()).millisecondsSinceEpoch;
    await into(recipeCacheRecords).insertOnConflictUpdate(
      RecipeCacheRecordsCompanion(
        cacheKey: Value(cacheKey),
        payloadJson: Value(payloadJson),
        cachedAtMs: Value(nowMs),
        expiresAtMs: Value(nowMs + ttl.inMilliseconds),
        lastAccessedAtMs: Value(nowMs),
      ),
    );
    await _pruneRecipeCache(nowMs);
  }

  Future<void> _pruneRecipeCache(int nowMs) async {
    await (delete(recipeCacheRecords)
          ..where((t) => t.expiresAtMs.isSmallerThanValue(nowMs)))
        .go();
    final all = await (select(recipeCacheRecords)
          ..orderBy([(t) => OrderingTerm.desc(t.lastAccessedAtMs)]))
        .get();
    if (all.length > maxRecipeCacheEntries) {
      final staleKeys =
          all.skip(maxRecipeCacheEntries).map((e) => e.cacheKey).toList();
      await (delete(recipeCacheRecords)
            ..where((t) => t.cacheKey.isIn(staleKeys)))
          .go();
    }
  }

  Future<String?> readRecipeTranslation({
    required String recipeId,
    required String language,
    required String kind,
    Duration maxAge = const Duration(days: 7),
    DateTime? now,
  }) async {
    final row = await (select(recipeTranslationRecords)
          ..where(
            (t) =>
                t.recipeId.equals(recipeId) &
                t.language.equals(language) &
                t.kind.equals(kind),
          ))
        .getSingleOrNull();
    if (row == null) {
      return null;
    }
    final nowMs = (now ?? DateTime.now()).millisecondsSinceEpoch;
    if (nowMs - row.updatedAtMs > maxAge.inMilliseconds) {
      return null;
    }
    return row.payloadJson;
  }

  Future<void> writeRecipeTranslation({
    required String recipeId,
    required String language,
    required String kind,
    required String payloadJson,
    DateTime? now,
  }) async {
    final nowMs = (now ?? DateTime.now()).millisecondsSinceEpoch;
    await into(recipeTranslationRecords).insertOnConflictUpdate(
      RecipeTranslationRecordsCompanion(
        recipeId: Value(recipeId),
        language: Value(language),
        kind: Value(kind),
        payloadJson: Value(payloadJson),
        updatedAtMs: Value(nowMs),
      ),
    );
    await _pruneRecipeTranslations();
  }

  Future<void> _pruneRecipeTranslations() async {
    final all = await (select(recipeTranslationRecords)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAtMs)]))
        .get();
    if (all.length > maxRecipeTranslationEntries) {
      for (final stale in all.skip(maxRecipeTranslationEntries)) {
        await (delete(recipeTranslationRecords)
              ..where(
                (t) =>
                    t.recipeId.equals(stale.recipeId) &
                    t.language.equals(stale.language) &
                    t.kind.equals(stale.kind),
              ))
            .go();
      }
    }
  }
}
