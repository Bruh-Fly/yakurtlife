import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import 'app_database.dart';

class GuestMergeResult {
  const GuestMergeResult({
    required this.merged,
    this.mealsMoved = 0,
    this.datedWeightsMoved = 0,
    this.legacyWeightsMoved = 0,
    this.activitiesMoved = 0,
    this.fastsMoved = 0,
    this.dailyDaysMoved = 0,
    this.favoritesMoved = 0,
    this.shoppingItemsMoved = 0,
    this.queuedJobsCreated = 0,
  });

  const GuestMergeResult.skipped()
      : merged = false,
        mealsMoved = 0,
        datedWeightsMoved = 0,
        legacyWeightsMoved = 0,
        activitiesMoved = 0,
        fastsMoved = 0,
        dailyDaysMoved = 0,
        favoritesMoved = 0,
        shoppingItemsMoved = 0,
        queuedJobsCreated = 0;

  final bool merged;
  final int mealsMoved;
  final int datedWeightsMoved;
  final int legacyWeightsMoved;
  final int activitiesMoved;
  final int fastsMoved;
  final int dailyDaysMoved;
  final int favoritesMoved;
  final int shoppingItemsMoved;
  final int queuedJobsCreated;

  int get totalLocalRecordsMoved =>
      mealsMoved +
      datedWeightsMoved +
      legacyWeightsMoved +
      activitiesMoved +
      fastsMoved +
      dailyDaysMoved +
      favoritesMoved +
      shoppingItemsMoved;
}

/// Atomically re-homes local Guest records (`accountUid == 'guest'`) to a newly
/// signed-in account inside a single Drift transaction.
///
/// Rules:
/// - Runs ONLY when [isGuestMode] is true (never on normal Account A → B switch).
/// - Each valid meal and dated non-legacy weight receives its own unique UUID
///   `client_id` in `sync_queue_records` (no deduplication by name/calories/time).
/// - Legacy weights (`isLegacy == true` or `recordedOn == null`) are moved to
///   [targetUid] with `syncStatus = 'local_only'` and NEVER queued for sync.
/// - Any exception inside the transaction rolls back all changes cleanly so
///   Guest data remains intact.
class GuestMergeService {
  const GuestMergeService();

  static const String guestUid = 'guest';
  static const _uuid = Uuid();

  Future<GuestMergeResult> mergeGuestIntoAccount({
    required AppDatabase db,
    required String targetUid,
    required bool isGuestMode,
    String Function()? uuidGenerator,
    DateTime Function()? nowProvider,
  }) async {
    final normalizedTarget = targetUid.trim();
    if (!isGuestMode ||
        normalizedTarget.isEmpty ||
        normalizedTarget == guestUid) {
      return const GuestMergeResult.skipped();
    }

    final nextUuid = uuidGenerator ?? _uuid.v4;
    final now = (nowProvider ?? DateTime.now)();

    var mealsMoved = 0;
    var datedWeightsMoved = 0;
    var legacyWeightsMoved = 0;
    var activitiesMoved = 0;
    var fastsMoved = 0;
    var dailyDaysMoved = 0;
    var favoritesMoved = 0;
    var shoppingItemsMoved = 0;
    var queuedJobsCreated = 0;

    await db.transaction(() async {
      // 1. Meals: move all non-deleted guest rows and enqueue each with its own client_id.
      final guestMeals = await (db.select(db.mealRecords)
            ..where((t) => t.accountUid.equals(guestUid)))
          .get();
      for (final row in guestMeals) {
        if (row.syncStatus == 'pending_delete') {
          await (db.delete(db.mealRecords)
                ..where(
                  (t) => t.id.equals(row.id) & t.accountUid.equals(guestUid),
                ))
              .go();
          continue;
        }
        final clientId = nextUuid();
        await (db.update(db.mealRecords)
              ..where(
                (t) => t.id.equals(row.id) & t.accountUid.equals(guestUid),
              ))
            .write(
          MealRecordsCompanion(
            accountUid: Value(normalizedTarget),
            remoteMealId: const Value(null),
            remoteItemId: const Value(null),
            syncStatus: const Value('pending_create'),
            updatedAt: Value(now),
          ),
        );
        await db.into(db.syncQueueRecords).insert(
              SyncQueueRecordsCompanion(
                accountUid: Value(normalizedTarget),
                entityType: const Value('meal'),
                entityId: Value(row.id),
                operation: const Value('create'),
                payloadJson: Value(
                  jsonEncode({
                    'client_id': clientId,
                    'name': row.name,
                    'calories': row.calories,
                    'protein': row.protein,
                    'carbs': row.carbs,
                    'fat': row.fat,
                    'serving': row.serving,
                    'serving_grams': row.servingGrams,
                    'meal_type': row.mealType,
                    'consumed_at': row.timestamp.toUtc().toIso8601String(),
                  }),
                ),
                status: const Value('pending'),
                createdAt: Value(now),
              ),
            );
        mealsMoved++;
        queuedJobsCreated++;
      }

      // 2. Weights: dated non-legacy rows enter sync queue with unique client_id;
      //    legacy / undated rows remain local_only and never enter sync queue.
      final guestWeights = await (db.select(db.weightRecords)
            ..where((t) => t.accountUid.equals(guestUid)))
          .get();
      for (final row in guestWeights) {
        final isSyncEligible = !row.isLegacy && row.recordedOn != null;
        await (db.update(db.weightRecords)
              ..where(
                (t) => t.id.equals(row.id) & t.accountUid.equals(guestUid),
              ))
            .write(
          WeightRecordsCompanion(
            accountUid: Value(normalizedTarget),
            remoteId: const Value(null),
            syncStatus: Value(isSyncEligible ? 'pending_create' : 'local_only'),
          ),
        );
        if (isSyncEligible) {
          final clientId = nextUuid();
          await db.into(db.syncQueueRecords).insert(
                SyncQueueRecordsCompanion(
                  accountUid: Value(normalizedTarget),
                  entityType: const Value('weight'),
                  entityId: Value(row.id),
                  operation: const Value('create'),
                  payloadJson: Value(
                    jsonEncode({
                      'client_id': clientId,
                      'recorded_on': row.recordedOn!.toIso8601String(),
                      'weight_kg': row.weightKg,
                      'note': row.note,
                      'is_legacy': false,
                    }),
                  ),
                  status: const Value('pending'),
                  createdAt: Value(now),
                ),
              );
          datedWeightsMoved++;
          queuedJobsCreated++;
        } else {
          legacyWeightsMoved++;
        }
      }

      // 3. Activities (local-only Drift)
      activitiesMoved = await (db.update(db.activityRecords)
            ..where((t) => t.accountUid.equals(guestUid)))
          .write(ActivityRecordsCompanion(accountUid: Value(normalizedTarget)));

      // 4. Fasts (local-only Drift)
      fastsMoved = await (db.update(db.fastRecords)
            ..where((t) => t.accountUid.equals(guestUid)))
          .write(FastRecordsCompanion(accountUid: Value(normalizedTarget)));

      // 5. Daily lifestyle (composite PK {accountUid, dateKey})
      final guestDays = await (db.select(db.dailyLifestyleRecords)
            ..where((t) => t.accountUid.equals(guestUid)))
          .get();
      for (final day in guestDays) {
        final existing = await (db.select(db.dailyLifestyleRecords)
              ..where(
                (t) =>
                    t.accountUid.equals(normalizedTarget) &
                    t.dateKey.equals(day.dateKey),
              ))
            .getSingleOrNull();
        if (existing == null) {
          await db.into(db.dailyLifestyleRecords).insert(
                DailyLifestyleRecordsCompanion(
                  accountUid: Value(normalizedTarget),
                  dateKey: Value(day.dateKey),
                  waterMl: Value(day.waterMl),
                  steps: Value(day.steps),
                  mood: Value(day.mood),
                  note: Value(day.note),
                  updatedAt: Value(day.updatedAt),
                ),
              );
        } else {
          await (db.update(db.dailyLifestyleRecords)
                ..where(
                  (t) =>
                      t.accountUid.equals(normalizedTarget) &
                      t.dateKey.equals(day.dateKey),
                ))
              .write(
            DailyLifestyleRecordsCompanion(
              waterMl: Value(
                day.waterMl > existing.waterMl ? day.waterMl : existing.waterMl,
              ),
              steps: Value(
                day.steps > existing.steps ? day.steps : existing.steps,
              ),
              mood: Value(existing.mood != 0 ? existing.mood : day.mood),
              note: Value(
                existing.note.trim().isNotEmpty ? existing.note : day.note,
              ),
              updatedAt: Value(now),
            ),
          );
        }
        dailyDaysMoved++;
      }
      if (guestDays.isNotEmpty) {
        await (db.delete(db.dailyLifestyleRecords)
              ..where((t) => t.accountUid.equals(guestUid)))
            .go();
      }

      // 6. Favorite recipes (composite PK {accountUid, recipeId})
      final guestFavs = await (db.select(db.favoriteRecipeRecords)
            ..where((t) => t.accountUid.equals(guestUid)))
          .get();
      for (final fav in guestFavs) {
        await db.into(db.favoriteRecipeRecords).insert(
              FavoriteRecipeRecordsCompanion(
                accountUid: Value(normalizedTarget),
                recipeId: Value(fav.recipeId),
                createdAt: Value(fav.createdAt),
              ),
              mode: InsertMode.insertOrIgnore,
            );
        favoritesMoved++;
      }
      if (guestFavs.isNotEmpty) {
        await (db.delete(db.favoriteRecipeRecords)
              ..where((t) => t.accountUid.equals(guestUid)))
            .go();
      }

      // 7. Shopping list items (composite PK {accountUid, item})
      final guestShopping = await (db.select(db.shoppingItemRecords)
            ..where((t) => t.accountUid.equals(guestUid)))
          .get();
      for (final item in guestShopping) {
        await db.into(db.shoppingItemRecords).insert(
              ShoppingItemRecordsCompanion(
                accountUid: Value(normalizedTarget),
                item: Value(item.item),
                checked: Value(item.checked),
                createdAt: Value(item.createdAt),
              ),
              mode: InsertMode.insertOrIgnore,
            );
        shoppingItemsMoved++;
      }
      if (guestShopping.isNotEmpty) {
        await (db.delete(db.shoppingItemRecords)
              ..where((t) => t.accountUid.equals(guestUid)))
            .go();
      }

      // Clean up any stray guest sync queue rows if ever present.
      await (db.delete(db.syncQueueRecords)
            ..where((t) => t.accountUid.equals(guestUid)))
          .go();
    });

    return GuestMergeResult(
      merged: true,
      mealsMoved: mealsMoved,
      datedWeightsMoved: datedWeightsMoved,
      legacyWeightsMoved: legacyWeightsMoved,
      activitiesMoved: activitiesMoved,
      fastsMoved: fastsMoved,
      dailyDaysMoved: dailyDaysMoved,
      favoritesMoved: favoritesMoved,
      shoppingItemsMoved: shoppingItemsMoved,
      queuedJobsCreated: queuedJobsCreated,
    );
  }
}
