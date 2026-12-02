import 'dart:convert';

import 'package:drift/drift.dart';

import '../models/meal_entry.dart';
import '../models/user_profile.dart';
import 'api_client.dart';
import 'app_database.dart';
import 'meal_image_service.dart';

class SyncQueueExecutor {
  SyncQueueExecutor({
    required AppDatabase db,
    required ApiClient api,
    required MealImageService imageService,
  })  : _db = db,
        _api = api,
        _imageService = imageService;

  final AppDatabase _db;
  final ApiClient _api;
  final MealImageService _imageService;

  Future<void> execute(SyncQueueRecord job) async {
    final payload = jsonDecode(job.payloadJson) as Map<String, dynamic>;
    switch ((job.entityType, job.operation)) {
      case ('meal', 'create'):
        await _executeMealCreate(job, payload);
      case ('meal', 'update'):
        await _executeMealUpdate(job, payload);
      case ('meal', 'delete'):
        await _executeMealDelete(job, payload);
      case ('weight', 'create'):
        await _executeWeightCreate(job, payload);
      case ('nutrition_goals', 'update'):
        await _api.updateNutritionGoals(
          calories: (payload['daily_calories'] as num).toInt(),
          protein: (payload['protein_goal'] as num).toDouble(),
          carbs: (payload['carbs_goal'] as num).toDouble(),
          fat: (payload['fat_goal'] as num).toDouble(),
        );
      case ('profile', 'update'):
        await _api.saveProfile(UserProfile.fromJson(payload));
      default:
        throw StateError(
          'Unsupported sync job: ${job.entityType}/${job.operation}',
        );
    }
  }

  Future<void> _executeMealCreate(
    SyncQueueRecord job,
    Map<String, dynamic> payload,
  ) async {
    final name = payload['name'] as String;
    final calories = (payload['calories'] as num).toInt();
    final protein = (payload['protein'] as num).toDouble();
    final carbs = (payload['carbs'] as num).toDouble();
    final fat = (payload['fat'] as num).toDouble();
    final serving = payload['serving'] as String;
    final servingGrams = (payload['serving_grams'] as num?)?.toDouble();
    final mealType = payload['meal_type'] as String? ?? 'other';
    final consumedAt = DateTime.parse(payload['consumed_at'] as String);
    final clientId = (payload['client_id'] as String?) ?? job.entityId;

    // On retry after an ambiguous failure (timeout/network drop), reconcile
    // against server meals first so we do not create a duplicate if the first
    // request actually committed before the connection dropped.
    if (job.attempts > 0) {
      final serverMeals = await _api.loadMeals();
      final matched = _findMatchingServerMeal(
        serverMeals,
        name: name,
        calories: calories,
        mealType: mealType,
        consumedAt: consumedAt,
      );
      if (matched != null && matched.mealId != null && matched.itemId != null) {
        await _bindSyncedMeal(
          accountUid: job.accountUid,
          localId: job.entityId,
          remoteMealId: matched.mealId!,
          remoteItemId: matched.itemId!,
        );
        return;
      }
    }

    final remote = await _api.logManualMeal(
      name: name,
      calories: calories,
      protein: protein,
      carbs: carbs,
      fat: fat,
      serving: serving,
      servingGrams: servingGrams,
      consumedAt: consumedAt,
      mealType: mealType,
      clientId: clientId,
    );
    await _bindSyncedMeal(
      accountUid: job.accountUid,
      localId: job.entityId,
      remoteMealId: remote.mealId,
      remoteItemId: remote.itemId,
    );
  }

  Future<void> _bindSyncedMeal({
    required String accountUid,
    required String localId,
    required String remoteMealId,
    required String remoteItemId,
  }) async {
    await (_db.update(_db.mealRecords)
          ..where(
            (t) => t.id.equals(localId) & t.accountUid.equals(accountUid),
          ))
        .write(
      MealRecordsCompanion(
        remoteMealId: Value(remoteMealId),
        remoteItemId: Value(remoteItemId),
        syncStatus: const Value('synced'),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  MealEntry? _findMatchingServerMeal(
    List<MealEntry> serverMeals, {
    required String name,
    required int calories,
    required String mealType,
    required DateTime consumedAt,
  }) {
    final targetUtc = consumedAt.toUtc();
    for (final meal in serverMeals) {
      final diffSeconds =
          meal.timestamp.toUtc().difference(targetUtc).inSeconds.abs();
      if (meal.name == name &&
          meal.calories == calories &&
          meal.mealType == mealType &&
          diffSeconds <= 2) {
        return meal;
      }
    }
    return null;
  }

  Future<void> _executeMealUpdate(
    SyncQueueRecord job,
    Map<String, dynamic> payload,
  ) async {
    final row = await (_db.select(_db.mealRecords)
          ..where(
            (t) =>
                t.id.equals(job.entityId) & t.accountUid.equals(job.accountUid),
          ))
        .getSingleOrNull();
    final remoteMealId = row?.remoteMealId ?? (payload['meal_id'] as String?);
    final remoteItemId = row?.remoteItemId ?? (payload['item_id'] as String?);
    if (remoteMealId == null || remoteItemId == null) {
      return;
    }
    final entry = MealEntry(
      id: job.entityId,
      mealId: remoteMealId,
      itemId: remoteItemId,
      name: payload['name'] as String,
      calories: (payload['calories'] as num).toInt(),
      protein: (payload['protein'] as num).toDouble(),
      carbs: (payload['carbs'] as num).toDouble(),
      fat: (payload['fat'] as num).toDouble(),
      serving: payload['serving'] as String,
      servingGrams: (payload['serving_grams'] as num?)?.toDouble(),
      timestamp: DateTime.parse(payload['timestamp'] as String),
      mealType: payload['meal_type'] as String? ?? 'other',
    );
    await _api.updateMealItem(entry);
    await (_db.update(_db.mealRecords)
          ..where(
            (t) =>
                t.id.equals(job.entityId) & t.accountUid.equals(job.accountUid),
          ))
        .write(
      MealRecordsCompanion(
        syncStatus: const Value('synced'),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> _executeMealDelete(
    SyncQueueRecord job,
    Map<String, dynamic> payload,
  ) async {
    final row = await (_db.select(_db.mealRecords)
          ..where(
            (t) =>
                t.id.equals(job.entityId) & t.accountUid.equals(job.accountUid),
          ))
        .getSingleOrNull();
    final remoteMealId = row?.remoteMealId ?? (payload['meal_id'] as String?);
    final remoteItemId = row?.remoteItemId ?? (payload['item_id'] as String?);
    final imagePath = row?.imagePath ?? (payload['image_path'] as String?);

    if (remoteMealId != null || remoteItemId != null) {
      await _api.deleteMeal(
        job.entityId,
        mealId: remoteMealId,
        itemId: remoteItemId,
      );
    }

    await (_db.delete(_db.mealRecords)
          ..where(
            (t) =>
                t.id.equals(job.entityId) & t.accountUid.equals(job.accountUid),
          ))
        .go();
    // Only delete local managed image AFTER server confirms deletion.
    await _imageService.deleteManagedImage(imagePath);
  }

  Future<void> _executeWeightCreate(
    SyncQueueRecord job,
    Map<String, dynamic> payload,
  ) async {
    final recordedOnRaw = payload['recorded_on'] as String?;
    final isLegacy = payload['is_legacy'] as bool? ?? false;
    if (isLegacy || recordedOnRaw == null || recordedOnRaw.isEmpty) {
      return;
    }
    final recordedOn = DateTime.parse(recordedOnRaw);
    final weightKg = (payload['weight_kg'] as num).toDouble();
    final note = payload['note'] as String?;
    final clientId = (payload['client_id'] as String?) ?? job.entityId;

    if (job.attempts > 0) {
      final serverWeights = await _api.listWeightEntries();
      for (final item in serverWeights) {
        final sameDay = item.recordedOn.year == recordedOn.year &&
            item.recordedOn.month == recordedOn.month &&
            item.recordedOn.day == recordedOn.day;
        if (sameDay &&
            (item.weightKg - weightKg).abs() < 0.001 &&
            (item.note ?? '') == (note ?? '')) {
          await _bindSyncedWeight(
            accountUid: job.accountUid,
            localId: job.entityId,
            remoteId: item.id,
          );
          return;
        }
      }
    }

    final created = await _api.addWeightEntry(
      recordedOn: recordedOn,
      weightKg: weightKg,
      note: note,
      clientId: clientId,
    );
    await _bindSyncedWeight(
      accountUid: job.accountUid,
      localId: job.entityId,
      remoteId: created.id,
    );
  }

  Future<void> _bindSyncedWeight({
    required String accountUid,
    required String localId,
    required String remoteId,
  }) async {
    await (_db.update(_db.weightRecords)
          ..where(
            (t) => t.id.equals(localId) & t.accountUid.equals(accountUid),
          ))
        .write(
      WeightRecordsCompanion(
        remoteId: Value(remoteId),
        syncStatus: const Value('synced'),
      ),
    );
  }
}
