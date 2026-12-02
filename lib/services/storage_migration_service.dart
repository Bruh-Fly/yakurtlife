import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_database.dart';

class MigrationCounts {
  const MigrationCounts({
    this.meals = 0,
    this.activities = 0,
    this.fasts = 0,
    this.weights = 0,
    this.favorites = 0,
    this.shoppingItems = 0,
    this.dailyLogs = 0,
    this.corruptedSkipped = 0,
  });

  final int meals;
  final int activities;
  final int fasts;
  final int weights;
  final int favorites;
  final int shoppingItems;
  final int dailyLogs;
  final int corruptedSkipped;
}

class MigrationResult {
  const MigrationResult({
    required this.succeeded,
    required this.fallbackToLegacy,
    required this.state,
    this.counts = const MigrationCounts(),
    this.cleanedLegacyKeys = false,
    this.errorMessage,
  });

  final bool succeeded;
  final bool fallbackToLegacy;
  final String state;
  final MigrationCounts counts;
  final bool cleanedLegacyKeys;
  final String? errorMessage;
}

class StorageMigrationService {
  StorageMigrationService._();

  static const stateKey = 'yakurtlife_drift_migration_v1_state';
  static const verifiedAtKey = 'yakurtlife_drift_migration_v1_verified_at';
  static const lastErrorKey = 'yakurtlife_drift_migration_v1_error';
  static const Duration legacyKeyRetention = Duration(days: 14);

  static const stateNone = 'none';
  static const stateInProgress = 'in_progress';
  static const stateVerified = 'verified';
  static const stateCleaned = 'cleaned';

  static Future<MigrationResult> migrateIfNeeded({
    required AppDatabase db,
    required SharedPreferences prefs,
    String accountUid = 'default',
    DateTime? now,
  }) async {
    final timestamp = (now ?? DateTime.now()).toUtc();
    final currentState = prefs.getString(stateKey) ?? stateNone;

    if (currentState == stateCleaned) {
      return const MigrationResult(
        succeeded: true,
        fallbackToLegacy: false,
        state: stateCleaned,
      );
    }

    if (currentState == stateVerified) {
      final cleaned = await cleanupLegacyKeysIfEligible(
        db: db,
        prefs: prefs,
        now: timestamp,
      );
      return MigrationResult(
        succeeded: true,
        fallbackToLegacy: false,
        state: cleaned ? stateCleaned : stateVerified,
        cleanedLegacyKeys: cleaned,
      );
    }

    try {
      await prefs.setString(stateKey, stateInProgress);
      final parsed = _parseLegacyData(prefs, accountUid, timestamp);

      await db.transaction(() async {
        for (final row in parsed.meals) {
          await db
              .into(db.mealRecords)
              .insert(row, mode: InsertMode.insertOrIgnore);
        }
        for (final row in parsed.activities) {
          await db
              .into(db.activityRecords)
              .insert(row, mode: InsertMode.insertOrIgnore);
        }
        for (final row in parsed.fasts) {
          await db
              .into(db.fastRecords)
              .insert(row, mode: InsertMode.insertOrIgnore);
        }
        for (final row in parsed.weights) {
          await db
              .into(db.weightRecords)
              .insert(row, mode: InsertMode.insertOrIgnore);
        }
        for (final row in parsed.favorites) {
          await db
              .into(db.favoriteRecipeRecords)
              .insert(row, mode: InsertMode.insertOrIgnore);
        }
        for (final row in parsed.shopping) {
          await db
              .into(db.shoppingItemRecords)
              .insert(row, mode: InsertMode.insertOrIgnore);
        }
        for (final row in parsed.dailyLogs) {
          await db
              .into(db.dailyLifestyleRecords)
              .insert(row, mode: InsertMode.insertOrIgnore);
        }
      });

      await _verifyExactCountsAndSamples(db, accountUid, parsed);

      await prefs.setString(stateKey, stateVerified);
      await prefs.setString(verifiedAtKey, timestamp.toIso8601String());
      await prefs.remove(lastErrorKey);

      return MigrationResult(
        succeeded: true,
        fallbackToLegacy: false,
        state: stateVerified,
        counts: MigrationCounts(
          meals: parsed.meals.length,
          activities: parsed.activities.length,
          fasts: parsed.fasts.length,
          weights: parsed.weights.length,
          favorites: parsed.favorites.length,
          shoppingItems: parsed.shopping.length,
          dailyLogs: parsed.dailyLogs.length,
          corruptedSkipped: parsed.corruptedSkipped,
        ),
      );
    } catch (error) {
      if (kDebugMode) {
        debugPrint('[StorageMigrationService] Migration failed: $error');
      }
      await prefs.setString(stateKey, stateNone);
      await prefs.setString(lastErrorKey, error.toString());
      return MigrationResult(
        succeeded: false,
        fallbackToLegacy: true,
        state: stateNone,
        errorMessage: error.toString(),
      );
    }
  }

  /// Removes old SharedPreferences payload keys ONLY after migration is
  /// verified AND the 14-day retention period has elapsed AND Drift passes a
  /// live health check.
  static Future<bool> cleanupLegacyKeysIfEligible({
    required AppDatabase db,
    required SharedPreferences prefs,
    DateTime? now,
  }) async {
    if (prefs.getString(stateKey) != stateVerified) {
      return false;
    }
    final verifiedRaw = prefs.getString(verifiedAtKey);
    final verifiedAt =
        verifiedRaw == null ? null : DateTime.tryParse(verifiedRaw);
    if (verifiedAt == null) {
      return false;
    }
    final current = (now ?? DateTime.now()).toUtc();
    if (current.difference(verifiedAt.toUtc()) < legacyKeyRetention) {
      return false;
    }

    try {
      await db.customSelect('SELECT 1').getSingle();
    } catch (_) {
      return false;
    }

    const exactLegacyKeys = <String>[
      'caloai_meals_v1',
      'caloai_life_water_date',
      'caloai_life_water_amount',
      'caloai_life_steps_date',
      'caloai_life_steps_amount',
      'caloai_life_fast_start',
      'caloai_life_fast_history',
      'caloai_life_favorites',
      'caloai_life_shopping',
      'caloai_life_shopping_checked',
      'caloai_life_activities',
      'caloai_life_weights',
    ];
    for (final key in exactLegacyKeys) {
      await prefs.remove(key);
    }

    final prefixKeys = prefs
        .getKeys()
        .where(
          (key) =>
              key.startsWith('caloai_life_note_') ||
              key.startsWith('caloai_recipe_cache_') ||
              key.startsWith('yakurtlife_recipe_title_v2_') ||
              key.startsWith('yakurtlife_recipe_v2_'),
        )
        .toList();
    for (final key in prefixKeys) {
      await prefs.remove(key);
    }

    await prefs.setString(stateKey, stateCleaned);
    return true;
  }

  /// Idempotently re-homes any Drift rows stored under the legacy `'default'`
  /// scope (e.g. from Phase 3B-1 upgrade installs) to the signed-in user's
  /// account UID so no local data is lost when per-account scoping activates.
  static Future<void> adoptDefaultAccountRows({
    required AppDatabase db,
    required String targetUid,
  }) async {
    final normalized = targetUid.trim();
    if (normalized.isEmpty ||
        normalized == 'default' ||
        normalized == 'guest') {
      return;
    }
    await db.transaction(() async {
      await (db.update(db.mealRecords)
            ..where((t) => t.accountUid.equals('default')))
          .write(MealRecordsCompanion(accountUid: Value(normalized)));
      await (db.update(db.activityRecords)
            ..where((t) => t.accountUid.equals('default')))
          .write(ActivityRecordsCompanion(accountUid: Value(normalized)));
      await (db.update(db.fastRecords)
            ..where((t) => t.accountUid.equals('default')))
          .write(FastRecordsCompanion(accountUid: Value(normalized)));
      await (db.update(db.weightRecords)
            ..where((t) => t.accountUid.equals('default')))
          .write(WeightRecordsCompanion(accountUid: Value(normalized)));

      // Composite-PK tables: move non-colliding rows and drop duplicates.
      final defaultFavs = await (db.select(db.favoriteRecipeRecords)
            ..where((t) => t.accountUid.equals('default')))
          .get();
      for (final row in defaultFavs) {
        await db.into(db.favoriteRecipeRecords).insert(
              FavoriteRecipeRecordsCompanion(
                accountUid: Value(normalized),
                recipeId: Value(row.recipeId),
                createdAt: Value(row.createdAt),
              ),
              mode: InsertMode.insertOrIgnore,
            );
      }
      if (defaultFavs.isNotEmpty) {
        await (db.delete(db.favoriteRecipeRecords)
              ..where((t) => t.accountUid.equals('default')))
            .go();
      }

      final defaultShop = await (db.select(db.shoppingItemRecords)
            ..where((t) => t.accountUid.equals('default')))
          .get();
      for (final row in defaultShop) {
        await db.into(db.shoppingItemRecords).insert(
              ShoppingItemRecordsCompanion(
                accountUid: Value(normalized),
                item: Value(row.item),
                checked: Value(row.checked),
                createdAt: Value(row.createdAt),
              ),
              mode: InsertMode.insertOrIgnore,
            );
      }
      if (defaultShop.isNotEmpty) {
        await (db.delete(db.shoppingItemRecords)
              ..where((t) => t.accountUid.equals('default')))
            .go();
      }

      final defaultDaily = await (db.select(db.dailyLifestyleRecords)
            ..where((t) => t.accountUid.equals('default')))
          .get();
      for (final row in defaultDaily) {
        await db.into(db.dailyLifestyleRecords).insert(
              DailyLifestyleRecordsCompanion(
                accountUid: Value(normalized),
                dateKey: Value(row.dateKey),
                waterMl: Value(row.waterMl),
                steps: Value(row.steps),
                mood: Value(row.mood),
                note: Value(row.note),
                updatedAt: Value(row.updatedAt),
              ),
              mode: InsertMode.insertOrIgnore,
            );
      }
      if (defaultDaily.isNotEmpty) {
        await (db.delete(db.dailyLifestyleRecords)
              ..where((t) => t.accountUid.equals('default')))
            .go();
      }
    });
  }

  static _ParsedLegacyData _parseLegacyData(
    SharedPreferences prefs,
    String accountUid,
    DateTime now,
  ) {
    var corrupted = 0;

    // 1. Meals
    final mealsById = <String, MealRecordsCompanion>{};
    for (final raw in prefs.getStringList('caloai_meals_v1') ?? const []) {
      try {
        final json = jsonDecode(raw);
        if (json is! Map<String, dynamic>) {
          corrupted++;
          continue;
        }
        final id = (json['id'] as String?)?.trim() ?? '';
        final name = (json['name'] as String?)?.trim() ?? '';
        final tsRaw = json['timestamp'] as String?;
        final timestamp = tsRaw == null ? null : DateTime.tryParse(tsRaw);
        if (id.isEmpty || name.isEmpty || timestamp == null) {
          corrupted++;
          continue;
        }
        mealsById.putIfAbsent(
          id,
          () => MealRecordsCompanion(
            id: Value(id),
            accountUid: Value(accountUid),
            remoteMealId: Value(json['mealId'] as String?),
            remoteItemId: Value(json['itemId'] as String?),
            name: Value(name),
            calories: Value(_asNum(json['calories']).round()),
            protein: Value(_asNum(json['protein'])),
            carbs: Value(_asNum(json['carbs'])),
            fat: Value(_asNum(json['fat'])),
            serving: Value(
              (json['serving'] as String?)?.trim().isNotEmpty == true
                  ? json['serving'] as String
                  : '1 serving',
            ),
            servingGrams: Value(_asOptionalNum(json['servingGrams'])),
            mealType: Value(
              (json['mealType'] as String?)?.trim().isNotEmpty == true
                  ? json['mealType'] as String
                  : 'other',
            ),
            imagePath: Value(json['imagePath'] as String?),
            timestamp: Value(timestamp),
            syncStatus: Value(
              json['mealId'] != null ? 'synced' : 'local_only',
            ),
            updatedAt: Value(timestamp),
          ),
        );
      } catch (_) {
        corrupted++;
      }
    }

    // 2. Activities
    final activitiesById = <String, ActivityRecordsCompanion>{};
    for (final raw
        in prefs.getStringList('caloai_life_activities') ?? const []) {
      try {
        final json = jsonDecode(raw);
        if (json is! Map<String, dynamic>) {
          corrupted++;
          continue;
        }
        final id = (json['id'] as String?)?.trim() ?? '';
        final name = (json['name'] as String?)?.trim() ?? '';
        final createdAt = json['createdAt'] is String
            ? DateTime.tryParse(json['createdAt'] as String)
            : null;
        if (id.isEmpty || name.isEmpty || createdAt == null) {
          corrupted++;
          continue;
        }
        activitiesById.putIfAbsent(
          id,
          () => ActivityRecordsCompanion(
            id: Value(id),
            accountUid: Value(accountUid),
            name: Value(name),
            minutes: Value(_asNum(json['minutes']).round()),
            calories: Value(_asNum(json['calories']).round()),
            distanceKm: Value(_asOptionalNum(json['distanceKm'])),
            note: Value(json['note'] as String? ?? ''),
            createdAt: Value(createdAt),
          ),
        );
      } catch (_) {
        corrupted++;
      }
    }

    // 3. Fasts (history + optional active fast)
    final fastGoal = prefs.getInt('caloai_life_fast_goal') ?? 16;
    final fastsById = <String, FastRecordsCompanion>{};
    for (final raw
        in prefs.getStringList('caloai_life_fast_history') ?? const []) {
      try {
        final json = jsonDecode(raw);
        if (json is! Map<String, dynamic>) {
          corrupted++;
          continue;
        }
        final startedAt = json['startedAt'] is String
            ? DateTime.tryParse(json['startedAt'] as String)
            : null;
        final endedAt = json['endedAt'] is String
            ? DateTime.tryParse(json['endedAt'] as String)
            : null;
        if (startedAt == null || endedAt == null) {
          corrupted++;
          continue;
        }
        final id = 'fast_${startedAt.toUtc().millisecondsSinceEpoch}';
        fastsById.putIfAbsent(
          id,
          () => FastRecordsCompanion(
            id: Value(id),
            accountUid: Value(accountUid),
            startedAt: Value(startedAt),
            endedAt: Value(endedAt),
            goalHours: Value(fastGoal),
          ),
        );
      } catch (_) {
        corrupted++;
      }
    }
    final activeFastRaw = prefs.getString('caloai_life_fast_start');
    if (activeFastRaw != null) {
      final startedAt = DateTime.tryParse(activeFastRaw);
      if (startedAt != null) {
        final id = 'fast_active_${startedAt.toUtc().millisecondsSinceEpoch}';
        fastsById.putIfAbsent(
          id,
          () => FastRecordsCompanion(
            id: Value(id),
            accountUid: Value(accountUid),
            startedAt: Value(startedAt),
            endedAt: const Value(null),
            goalHours: Value(fastGoal),
          ),
        );
      } else {
        corrupted++;
      }
    }

    // 4. Legacy weights (no fabricated dates, marked isLegacy = true)
    final weights = <WeightRecordsCompanion>[];
    final rawWeights = prefs.getStringList('caloai_life_weights') ?? const [];
    for (var i = 0; i < rawWeights.length; i++) {
      final parsedWeight = double.tryParse(rawWeights[i].trim());
      if (parsedWeight == null || parsedWeight <= 0 || parsedWeight > 700) {
        corrupted++;
        continue;
      }
      weights.add(
        WeightRecordsCompanion(
          id: Value('legacy_weight_$i'),
          accountUid: Value(accountUid),
          remoteId: const Value(null),
          weightKg: Value(parsedWeight),
          recordedOn: const Value(null),
          isLegacy: const Value(true),
          note: const Value(null),
          syncStatus: const Value('local_only'),
          createdAt: Value(now.subtract(Duration(seconds: i))),
        ),
      );
    }

    // 5. Favorite recipes
    final favorites = <FavoriteRecipeRecordsCompanion>[];
    final seenFavs = <String>{};
    for (final id in prefs.getStringList('caloai_life_favorites') ?? const []) {
      final normalized = id.trim();
      if (normalized.isNotEmpty && seenFavs.add(normalized)) {
        favorites.add(
          FavoriteRecipeRecordsCompanion(
            accountUid: Value(accountUid),
            recipeId: Value(normalized),
            createdAt: Value(now),
          ),
        );
      }
    }

    // 6. Shopping list
    final checkedSet =
        (prefs.getStringList('caloai_life_shopping_checked') ?? const [])
            .toSet();
    final shopping = <ShoppingItemRecordsCompanion>[];
    final seenItems = <String>{};
    for (final item
        in prefs.getStringList('caloai_life_shopping') ?? const []) {
      if (item.trim().isNotEmpty && seenItems.add(item)) {
        shopping.add(
          ShoppingItemRecordsCompanion(
            accountUid: Value(accountUid),
            item: Value(item),
            checked: Value(checkedSet.contains(item)),
            createdAt: Value(now),
          ),
        );
      }
    }

    // 7. Daily lifestyle logs (water + steps + daily mood/notes)
    final dailyMap = <String, _DailyDraft>{};
    final waterDate = prefs.getString('caloai_life_water_date');
    final waterAmount = prefs.getInt('caloai_life_water_amount');
    if (waterDate != null && waterDate.isNotEmpty && waterAmount != null) {
      dailyMap.putIfAbsent(waterDate, _DailyDraft.new).waterMl = waterAmount;
    }
    final stepsDate = prefs.getString('caloai_life_steps_date');
    final stepsAmount = prefs.getInt('caloai_life_steps_amount');
    if (stepsDate != null && stepsDate.isNotEmpty && stepsAmount != null) {
      dailyMap.putIfAbsent(stepsDate, _DailyDraft.new).steps = stepsAmount;
    }
    for (final key in prefs.getKeys()) {
      if (!key.startsWith('caloai_life_note_')) {
        continue;
      }
      final dateKey = key.substring('caloai_life_note_'.length);
      if (dateKey.isEmpty) {
        continue;
      }
      final raw = prefs.getString(key);
      if (raw == null) {
        continue;
      }
      try {
        final decoded = jsonDecode(raw);
        if (decoded is! Map<String, dynamic>) {
          corrupted++;
          continue;
        }
        final draft = dailyMap.putIfAbsent(dateKey, _DailyDraft.new);
        draft.mood = _asNum(decoded['mood']).round();
        draft.note = decoded['note'] as String? ?? '';
      } catch (_) {
        corrupted++;
      }
    }
    final dailyLogs = [
      for (final entry in dailyMap.entries)
        DailyLifestyleRecordsCompanion(
          accountUid: Value(accountUid),
          dateKey: Value(entry.key),
          waterMl: Value(entry.value.waterMl),
          steps: Value(entry.value.steps),
          mood: Value(entry.value.mood),
          note: Value(entry.value.note),
          updatedAt: Value(now),
        ),
    ];

    return _ParsedLegacyData(
      meals: mealsById.values.toList(),
      activities: activitiesById.values.toList(),
      fasts: fastsById.values.toList(),
      weights: weights,
      favorites: favorites,
      shopping: shopping,
      dailyLogs: dailyLogs,
      corruptedSkipped: corrupted,
    );
  }

  static Future<void> _verifyExactCountsAndSamples(
    AppDatabase db,
    String accountUid,
    _ParsedLegacyData expected,
  ) async {
    final actualMeals = await (db.select(db.mealRecords)
          ..where((t) => t.accountUid.equals(accountUid)))
        .get();
    final actualActivities = await (db.select(db.activityRecords)
          ..where((t) => t.accountUid.equals(accountUid)))
        .get();
    final actualFasts = await (db.select(db.fastRecords)
          ..where((t) => t.accountUid.equals(accountUid)))
        .get();
    final actualWeights = await (db.select(db.weightRecords)
          ..where((t) => t.accountUid.equals(accountUid)))
        .get();
    final actualFavorites = await (db.select(db.favoriteRecipeRecords)
          ..where((t) => t.accountUid.equals(accountUid)))
        .get();
    final actualShopping = await (db.select(db.shoppingItemRecords)
          ..where((t) => t.accountUid.equals(accountUid)))
        .get();
    final actualDaily = await (db.select(db.dailyLifestyleRecords)
          ..where((t) => t.accountUid.equals(accountUid)))
        .get();

    void assertEqual(String label, int actual, int target) {
      if (actual != target) {
        throw StateError(
          'Migration count mismatch for $label: actual=$actual != expected=$target',
        );
      }
    }

    assertEqual('meals', actualMeals.length, expected.meals.length);
    assertEqual(
      'activities',
      actualActivities.length,
      expected.activities.length,
    );
    assertEqual('fasts', actualFasts.length, expected.fasts.length);
    assertEqual('weights', actualWeights.length, expected.weights.length);
    assertEqual(
      'favorites',
      actualFavorites.length,
      expected.favorites.length,
    );
    assertEqual('shopping', actualShopping.length, expected.shopping.length);
    assertEqual('dailyLogs', actualDaily.length, expected.dailyLogs.length);

    // Sample value checks (first and last item per populated table).
    if (expected.meals.isNotEmpty) {
      final map = {for (final m in actualMeals) m.id: m};
      for (final sample in [expected.meals.first, expected.meals.last]) {
        final actual = map[sample.id.value];
        if (actual == null ||
            actual.name != sample.name.value ||
            actual.calories != sample.calories.value) {
          throw StateError('Meal sample mismatch for id=${sample.id.value}');
        }
      }
    }

    if (expected.activities.isNotEmpty) {
      final map = {for (final a in actualActivities) a.id: a};
      final sample = expected.activities.first;
      final actual = map[sample.id.value];
      if (actual == null ||
          actual.name != sample.name.value ||
          actual.calories != sample.calories.value) {
        throw StateError('Activity sample mismatch for id=${sample.id.value}');
      }
    }

    if (expected.weights.isNotEmpty) {
      final map = {for (final w in actualWeights) w.id: w};
      for (final sample in [expected.weights.first, expected.weights.last]) {
        final actual = map[sample.id.value];
        if (actual == null ||
            (actual.weightKg - sample.weightKg.value).abs() > 0.001 ||
            actual.recordedOn != null ||
            !actual.isLegacy) {
          throw StateError('Weight sample mismatch for id=${sample.id.value}');
        }
      }
    }

    if (expected.dailyLogs.isNotEmpty) {
      final map = {for (final d in actualDaily) d.dateKey: d};
      final sample = expected.dailyLogs.first;
      final actual = map[sample.dateKey.value];
      if (actual == null ||
          actual.waterMl != sample.waterMl.value ||
          actual.steps != sample.steps.value ||
          actual.mood != sample.mood.value ||
          actual.note != sample.note.value) {
        throw StateError(
          'Daily log sample mismatch for date=${sample.dateKey.value}',
        );
      }
    }

    if (expected.shopping.isNotEmpty) {
      final map = {for (final s in actualShopping) s.item: s};
      final sample = expected.shopping.first;
      final actual = map[sample.item.value];
      if (actual == null || actual.checked != sample.checked.value) {
        throw StateError(
          'Shopping sample mismatch for item=${sample.item.value}',
        );
      }
    }
  }

  static double _asNum(Object? value) => _asOptionalNum(value) ?? 0;

  static double? _asOptionalNum(Object? value) {
    if (value is num) {
      return value.toDouble();
    }
    if (value is String) {
      return double.tryParse(value.trim().replaceAll(',', '.'));
    }
    return null;
  }
}

class _DailyDraft {
  int waterMl = 0;
  int steps = 0;
  int mood = 0;
  String note = '';
}

class _ParsedLegacyData {
  const _ParsedLegacyData({
    required this.meals,
    required this.activities,
    required this.fasts,
    required this.weights,
    required this.favorites,
    required this.shopping,
    required this.dailyLogs,
    required this.corruptedSkipped,
  });

  final List<MealRecordsCompanion> meals;
  final List<ActivityRecordsCompanion> activities;
  final List<FastRecordsCompanion> fasts;
  final List<WeightRecordsCompanion> weights;
  final List<FavoriteRecipeRecordsCompanion> favorites;
  final List<ShoppingItemRecordsCompanion> shopping;
  final List<DailyLifestyleRecordsCompanion> dailyLogs;
  final int corruptedSkipped;
}
