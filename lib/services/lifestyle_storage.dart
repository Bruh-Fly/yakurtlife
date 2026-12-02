import 'package:drift/drift.dart';

import 'app_database.dart';

class WeightRecordEntry {
  const WeightRecordEntry({
    required this.id,
    required this.weightKg,
    required this.recordedOn,
    required this.isLegacy,
    this.remoteId,
    this.note,
  });

  final String id;
  final double weightKg;

  /// Null for legacy SharedPreferences weights without a known date.
  final DateTime? recordedOn;
  final bool isLegacy;
  final String? remoteId;
  final String? note;
}

class LifestyleDriftSnapshot {
  const LifestyleDriftSnapshot({
    required this.waterMl,
    required this.steps,
    required this.mood,
    required this.note,
    required this.fastStartedAt,
    required this.activeFastId,
    required this.fastHistory,
    required this.activities,
    required this.weightEntries,
    required this.favoriteRecipes,
    required this.shoppingList,
    required this.checkedShoppingItems,
  });

  final int waterMl;
  final int steps;
  final int mood;
  final String note;
  final DateTime? fastStartedAt;
  final String? activeFastId;
  final List<FastRecord> fastHistory;
  final List<ActivityRecord> activities;
  final List<WeightRecordEntry> weightEntries;
  final Set<String> favoriteRecipes;
  final List<String> shoppingList;
  final Set<String> checkedShoppingItems;
}

class LifestyleDriftStore {
  LifestyleDriftStore(this._db, {String accountUid = 'default'})
      : _accountUid = accountUid;

  final AppDatabase _db;
  String _accountUid;

  String get accountUid => _accountUid;

  void setAccountUid(String uid) {
    _accountUid = uid.isEmpty ? 'default' : uid;
  }

  Future<LifestyleDriftSnapshot> loadToday(String todayKey) async {
    final daily = await (_db.select(_db.dailyLifestyleRecords)
          ..where(
            (t) =>
                t.accountUid.equals(_accountUid) & t.dateKey.equals(todayKey),
          ))
        .getSingleOrNull();

    final activities = await (_db.select(_db.activityRecords)
          ..where((t) => t.accountUid.equals(_accountUid))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();

    final allFasts = await (_db.select(_db.fastRecords)
          ..where((t) => t.accountUid.equals(_accountUid))
          ..orderBy([(t) => OrderingTerm.desc(t.startedAt)]))
        .get();
    FastRecord? activeFast;
    final completedFasts = <FastRecord>[];
    for (final fast in allFasts) {
      if (fast.endedAt == null && activeFast == null) {
        activeFast = fast;
      } else if (fast.endedAt != null) {
        completedFasts.add(fast);
      }
    }

    final weights = await (_db.select(_db.weightRecords)
          ..where((t) => t.accountUid.equals(_accountUid))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();

    final favorites = await (_db.select(_db.favoriteRecipeRecords)
          ..where((t) => t.accountUid.equals(_accountUid)))
        .get();

    final shopping = await (_db.select(_db.shoppingItemRecords)
          ..where((t) => t.accountUid.equals(_accountUid))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();

    return LifestyleDriftSnapshot(
      waterMl: daily?.waterMl ?? 0,
      steps: daily?.steps ?? 0,
      mood: daily?.mood ?? 0,
      note: daily?.note ?? '',
      fastStartedAt: activeFast?.startedAt,
      activeFastId: activeFast?.id,
      fastHistory: completedFasts,
      activities: activities,
      weightEntries: [
        for (final w in weights)
          WeightRecordEntry(
            id: w.id,
            weightKg: w.weightKg,
            recordedOn: w.recordedOn,
            isLegacy: w.isLegacy,
            remoteId: w.remoteId,
            note: w.note,
          ),
      ],
      favoriteRecipes: {for (final f in favorites) f.recipeId},
      shoppingList: [for (final s in shopping) s.item],
      checkedShoppingItems: {
        for (final s in shopping)
          if (s.checked) s.item,
      },
    );
  }

  Future<void> upsertDaily({
    required String dateKey,
    required int waterMl,
    required int steps,
    required int mood,
    required String note,
  }) async {
    await _db.into(_db.dailyLifestyleRecords).insertOnConflictUpdate(
          DailyLifestyleRecordsCompanion(
            accountUid: Value(_accountUid),
            dateKey: Value(dateKey),
            waterMl: Value(waterMl),
            steps: Value(steps),
            mood: Value(mood),
            note: Value(note),
            updatedAt: Value(DateTime.now()),
          ),
        );
  }

  Future<void> insertActivity({
    required String id,
    required String name,
    required int minutes,
    required int calories,
    required DateTime createdAt,
    double? distanceKm,
    String note = '',
  }) async {
    await _db.into(_db.activityRecords).insertOnConflictUpdate(
          ActivityRecordsCompanion(
            id: Value(id),
            accountUid: Value(_accountUid),
            name: Value(name),
            minutes: Value(minutes),
            calories: Value(calories),
            distanceKm: Value(distanceKm),
            note: Value(note),
            createdAt: Value(createdAt),
          ),
        );
  }

  Future<void> startFast({
    required String id,
    required DateTime startedAt,
    required int goalHours,
  }) async {
    await _db.transaction(() async {
      await (_db.delete(_db.fastRecords)
            ..where(
              (t) => t.accountUid.equals(_accountUid) & t.endedAt.isNull(),
            ))
          .go();
      await _db.into(_db.fastRecords).insertOnConflictUpdate(
            FastRecordsCompanion(
              id: Value(id),
              accountUid: Value(_accountUid),
              startedAt: Value(startedAt),
              endedAt: const Value(null),
              goalHours: Value(goalHours),
            ),
          );
    });
  }

  Future<void> endFast({
    required String id,
    required DateTime startedAt,
    required DateTime endedAt,
    required int goalHours,
  }) async {
    await _db.into(_db.fastRecords).insertOnConflictUpdate(
          FastRecordsCompanion(
            id: Value(id),
            accountUid: Value(_accountUid),
            startedAt: Value(startedAt),
            endedAt: Value(endedAt),
            goalHours: Value(goalHours),
          ),
        );
  }

  Future<void> setFavorite(String recipeId, bool isFavorite) async {
    if (isFavorite) {
      await _db.into(_db.favoriteRecipeRecords).insertOnConflictUpdate(
            FavoriteRecipeRecordsCompanion(
              accountUid: Value(_accountUid),
              recipeId: Value(recipeId),
              createdAt: Value(DateTime.now()),
            ),
          );
    } else {
      await (_db.delete(_db.favoriteRecipeRecords)
            ..where(
              (t) =>
                  t.accountUid.equals(_accountUid) &
                  t.recipeId.equals(recipeId),
            ))
          .go();
    }
  }

  Future<void> addShoppingItems(Iterable<String> items) async {
    final now = DateTime.now();
    await _db.transaction(() async {
      var index = 0;
      for (final item in items) {
        await _db.into(_db.shoppingItemRecords).insert(
              ShoppingItemRecordsCompanion(
                accountUid: Value(_accountUid),
                item: Value(item),
                checked: const Value(false),
                createdAt: Value(now.add(Duration(milliseconds: index++))),
              ),
              mode: InsertMode.insertOrIgnore,
            );
      }
    });
  }

  Future<void> setShoppingChecked(String item, bool checked) async {
    await (_db.update(_db.shoppingItemRecords)
          ..where(
            (t) => t.accountUid.equals(_accountUid) & t.item.equals(item),
          ))
        .write(ShoppingItemRecordsCompanion(checked: Value(checked)));
  }

  Future<void> removeCheckedShoppingItems() async {
    await (_db.delete(_db.shoppingItemRecords)
          ..where(
            (t) => t.accountUid.equals(_accountUid) & t.checked.equals(true),
          ))
        .go();
  }

  Future<void> removeShoppingItem(String item) async {
    await (_db.delete(_db.shoppingItemRecords)
          ..where(
            (t) => t.accountUid.equals(_accountUid) & t.item.equals(item),
          ))
        .go();
  }

  Future<void> clearShoppingList() async {
    await (_db.delete(_db.shoppingItemRecords)
          ..where((t) => t.accountUid.equals(_accountUid)))
        .go();
  }

  Future<void> insertWeight(
    WeightRecordEntry entry, {
    String? syncStatus,
  }) async {
    await _db.into(_db.weightRecords).insertOnConflictUpdate(
          WeightRecordsCompanion(
            id: Value(entry.id),
            accountUid: Value(_accountUid),
            remoteId: Value(entry.remoteId),
            weightKg: Value(entry.weightKg),
            recordedOn: Value(entry.recordedOn),
            isLegacy: Value(entry.isLegacy),
            note: Value(entry.note),
            syncStatus: Value(
              syncStatus ??
                  (entry.isLegacy
                      ? 'local_only'
                      : (entry.remoteId != null ? 'synced' : 'local_only')),
            ),
            createdAt: Value(DateTime.now()),
          ),
        );
  }

  Future<void> mergeRemoteWeights(
    List<({String id, DateTime recordedOn, double weightKg, String? note})>
        remoteEntries,
  ) async {
    await _db.transaction(() async {
      final existing = await (_db.select(_db.weightRecords)
            ..where((t) => t.accountUid.equals(_accountUid)))
          .get();
      final byRemoteId = {
        for (final row in existing)
          if (row.remoteId != null) row.remoteId!: row,
      };
      for (var i = 0; i < remoteEntries.length; i++) {
        final remote = remoteEntries[i];
        final existingRow = byRemoteId[remote.id];
        await _db.into(_db.weightRecords).insertOnConflictUpdate(
              WeightRecordsCompanion(
                id: Value(existingRow?.id ?? remote.id),
                accountUid: Value(_accountUid),
                remoteId: Value(remote.id),
                weightKg: Value(remote.weightKg),
                recordedOn: Value(remote.recordedOn),
                isLegacy: const Value(false),
                note: Value(remote.note),
                syncStatus: const Value('synced'),
                createdAt: Value(
                  existingRow?.createdAt ??
                      remote.recordedOn.subtract(Duration(seconds: i)),
                ),
              ),
            );
      }
    });
  }

  Future<void> clearAccountData({bool preservePendingWeights = false}) async {
    await _db.transaction(() async {
      await (_db.delete(_db.dailyLifestyleRecords)
            ..where((t) => t.accountUid.equals(_accountUid)))
          .go();
      await (_db.delete(_db.activityRecords)
            ..where((t) => t.accountUid.equals(_accountUid)))
          .go();
      await (_db.delete(_db.fastRecords)
            ..where((t) => t.accountUid.equals(_accountUid)))
          .go();
      await (_db.delete(_db.weightRecords)
            ..where((t) {
              final byAccount = t.accountUid.equals(_accountUid);
              return preservePendingWeights
                  ? byAccount &
                      t.syncStatus.isNotIn(const [
                        'pending_create',
                        'failed_permanent',
                      ])
                  : byAccount;
            }))
          .go();
      await (_db.delete(_db.favoriteRecipeRecords)
            ..where((t) => t.accountUid.equals(_accountUid)))
          .go();
      await (_db.delete(_db.shoppingItemRecords)
            ..where((t) => t.accountUid.equals(_accountUid)))
          .go();
    });
  }
}
