import 'dart:convert';

import 'package:drift/drift.dart';

import '../models/meal_entry.dart';
import 'api_exception.dart';
import 'app_database.dart';
import 'lifestyle_storage.dart';
import 'meal_image_service.dart';

class SyncQueueStore {
  SyncQueueStore({
    required AppDatabase db,
    required MealImageService imageService,
    required DateTime Function() now,
  })  : _db = db,
        _imageService = imageService,
        _now = now;

  final AppDatabase _db;
  final MealImageService _imageService;
  final DateTime Function() _now;

  Future<List<SyncQueueRecord>> listForAccount(String uid) =>
      (_db.select(_db.syncQueueRecords)
            ..where((t) => t.accountUid.equals(uid))
            ..orderBy([(t) => OrderingTerm.asc(t.id)]))
          .get();

  Future<List<SyncQueueRecord>> listPendingForAccount(String uid) =>
      (_db.select(_db.syncQueueRecords)
            ..where(
              (t) => t.accountUid.equals(uid) & t.status.equals('pending'),
            )
            ..orderBy([(t) => OrderingTerm.asc(t.id)]))
          .get();

  Future<void> deleteJob(int jobId) =>
      (_db.delete(_db.syncQueueRecords)..where((t) => t.id.equals(jobId))).go();

  Future<void> deleteJobsForAccount(String uid) =>
      (_db.delete(_db.syncQueueRecords)..where((t) => t.accountUid.equals(uid)))
          .go();

  Future<void> insertMealCreate({
    required String uid,
    required MealEntry meal,
    required String clientId,
  }) async {
    final payload = <String, dynamic>{
      'client_id': clientId,
      'name': meal.name,
      'calories': meal.calories,
      'protein': meal.protein,
      'carbs': meal.carbs,
      'fat': meal.fat,
      'serving': meal.serving,
      'serving_grams': meal.servingGrams,
      'meal_type': meal.mealType,
      'consumed_at': meal.timestamp.toUtc().toIso8601String(),
    };
    await _db.into(_db.syncQueueRecords).insert(
          SyncQueueRecordsCompanion(
            accountUid: Value(uid),
            entityType: const Value('meal'),
            entityId: Value(meal.id),
            operation: const Value('create'),
            payloadJson: Value(jsonEncode(payload)),
            status: const Value('pending'),
            createdAt: Value(_now()),
          ),
        );
  }

  Future<void> upsertMealUpdate({
    required String uid,
    required MealEntry meal,
  }) async {
    await _db.transaction(() async {
      final existing = await (_db.select(_db.syncQueueRecords)
            ..where(
              (t) =>
                  t.accountUid.equals(uid) &
                  t.entityType.equals('meal') &
                  t.entityId.equals(meal.id),
            ))
          .get();

      final pendingCreate =
          existing.where((j) => j.operation == 'create').firstOrNull;
      if (pendingCreate != null) {
        final prev =
            jsonDecode(pendingCreate.payloadJson) as Map<String, dynamic>;
        final merged = <String, dynamic>{
          'client_id': prev['client_id'] ?? meal.id,
          'name': meal.name,
          'calories': meal.calories,
          'protein': meal.protein,
          'carbs': meal.carbs,
          'fat': meal.fat,
          'serving': meal.serving,
          'serving_grams': meal.servingGrams,
          'meal_type': meal.mealType,
          'consumed_at': meal.timestamp.toUtc().toIso8601String(),
        };
        await (_db.update(_db.syncQueueRecords)
              ..where((t) => t.id.equals(pendingCreate.id)))
            .write(
          SyncQueueRecordsCompanion(
            payloadJson: Value(jsonEncode(merged)),
            status: const Value('pending'),
            attempts: const Value(0),
            nextRetryAt: const Value(null),
            lastError: const Value(null),
          ),
        );
        return;
      }

      final payload = <String, dynamic>{
        'meal_id': meal.mealId,
        'item_id': meal.itemId,
        'name': meal.name,
        'calories': meal.calories,
        'protein': meal.protein,
        'carbs': meal.carbs,
        'fat': meal.fat,
        'serving': meal.serving,
        'serving_grams': meal.servingGrams,
        'meal_type': meal.mealType,
        'timestamp': meal.timestamp.toUtc().toIso8601String(),
      };
      final pendingUpdate =
          existing.where((j) => j.operation == 'update').firstOrNull;
      if (pendingUpdate != null) {
        await (_db.update(_db.syncQueueRecords)
              ..where((t) => t.id.equals(pendingUpdate.id)))
            .write(
          SyncQueueRecordsCompanion(
            payloadJson: Value(jsonEncode(payload)),
            status: const Value('pending'),
            attempts: const Value(0),
            nextRetryAt: const Value(null),
            lastError: const Value(null),
          ),
        );
      } else {
        await _db.into(_db.syncQueueRecords).insert(
              SyncQueueRecordsCompanion(
                accountUid: Value(uid),
                entityType: const Value('meal'),
                entityId: Value(meal.id),
                operation: const Value('update'),
                payloadJson: Value(jsonEncode(payload)),
                status: const Value('pending'),
                createdAt: Value(_now()),
              ),
            );
      }
    });
  }

  Future<void> upsertMealDelete({
    required String uid,
    required MealEntry meal,
  }) async {
    var cancelledLocalOnly = false;
    await _db.transaction(() async {
      final existing = await (_db.select(_db.syncQueueRecords)
            ..where(
              (t) =>
                  t.accountUid.equals(uid) &
                  t.entityType.equals('meal') &
                  t.entityId.equals(meal.id),
            ))
          .get();

      final hadCreate = existing.any((j) => j.operation == 'create');
      if (hadCreate && meal.mealId == null) {
        cancelledLocalOnly = true;
        await (_db.delete(_db.syncQueueRecords)
              ..where(
                (t) =>
                    t.accountUid.equals(uid) &
                    t.entityType.equals('meal') &
                    t.entityId.equals(meal.id),
              ))
            .go();
        await (_db.delete(_db.mealRecords)
              ..where(
                (t) => t.id.equals(meal.id) & t.accountUid.equals(uid),
              ))
            .go();
        return;
      }

      await (_db.delete(_db.syncQueueRecords)
            ..where(
              (t) =>
                  t.accountUid.equals(uid) &
                  t.entityType.equals('meal') &
                  t.entityId.equals(meal.id) &
                  t.operation.equals('update'),
            ))
          .go();

      await (_db.update(_db.mealRecords)
            ..where((t) => t.id.equals(meal.id) & t.accountUid.equals(uid)))
          .write(
        MealRecordsCompanion(
          syncStatus: const Value('pending_delete'),
          updatedAt: Value(_now()),
        ),
      );

      final alreadyQueuedDelete = existing.any((j) => j.operation == 'delete');
      if (!alreadyQueuedDelete) {
        await _db.into(_db.syncQueueRecords).insert(
              SyncQueueRecordsCompanion(
                accountUid: Value(uid),
                entityType: const Value('meal'),
                entityId: Value(meal.id),
                operation: const Value('delete'),
                payloadJson: Value(
                  jsonEncode({
                    'name': meal.name,
                    'meal_id': meal.mealId,
                    'item_id': meal.itemId,
                    'image_path': meal.imagePath,
                  }),
                ),
                status: const Value('pending'),
                createdAt: Value(_now()),
              ),
            );
      }
    });

    if (cancelledLocalOnly) {
      await _imageService.deleteManagedImage(meal.imagePath);
    }
  }

  Future<void> insertWeightCreate({
    required String uid,
    required WeightRecordEntry entry,
  }) async {
    await _db.into(_db.syncQueueRecords).insert(
          SyncQueueRecordsCompanion(
            accountUid: Value(uid),
            entityType: const Value('weight'),
            entityId: Value(entry.id),
            operation: const Value('create'),
            payloadJson: Value(
              jsonEncode({
                'client_id': entry.id,
                'recorded_on': entry.recordedOn!.toIso8601String(),
                'weight_kg': entry.weightKg,
                'note': entry.note,
                'is_legacy': false,
              }),
            ),
            status: const Value('pending'),
            createdAt: Value(_now()),
          ),
        );
  }

  Future<void> upsertSingleton({
    required String uid,
    required String entityType,
    required String entityId,
    required Map<String, dynamic> payload,
  }) async {
    await _db.transaction(() async {
      final existing = await (_db.select(_db.syncQueueRecords)
            ..where(
              (t) =>
                  t.accountUid.equals(uid) &
                  t.entityType.equals(entityType) &
                  t.entityId.equals(entityId),
            ))
          .getSingleOrNull();
      if (existing != null) {
        await (_db.update(_db.syncQueueRecords)
              ..where((t) => t.id.equals(existing.id)))
            .write(
          SyncQueueRecordsCompanion(
            payloadJson: Value(jsonEncode(payload)),
            status: const Value('pending'),
            attempts: const Value(0),
            nextRetryAt: const Value(null),
            lastError: const Value(null),
          ),
        );
      } else {
        await _db.into(_db.syncQueueRecords).insert(
              SyncQueueRecordsCompanion(
                accountUid: Value(uid),
                entityType: Value(entityType),
                entityId: Value(entityId),
                operation: const Value('update'),
                payloadJson: Value(jsonEncode(payload)),
                status: const Value('pending'),
                createdAt: Value(_now()),
              ),
            );
      }
    });
  }

  Future<void> scheduleRetry({
    required SyncQueueRecord job,
    required Duration delay,
    required String error,
  }) async {
    await (_db.update(_db.syncQueueRecords)..where((t) => t.id.equals(job.id)))
        .write(
      SyncQueueRecordsCompanion(
        attempts: Value(job.attempts + 1),
        nextRetryAt: Value(_now().add(delay)),
        lastError: Value(error),
      ),
    );
  }

  Future<void> markPermanentFailure(
    SyncQueueRecord job,
    ApiException error,
  ) async {
    await (_db.update(_db.syncQueueRecords)..where((t) => t.id.equals(job.id)))
        .write(
      SyncQueueRecordsCompanion(
        status: const Value('failed_permanent'),
        lastError: Value(error.debugMessage ?? error.code),
      ),
    );
    if (job.entityType == 'meal') {
      await (_db.update(_db.mealRecords)
            ..where(
              (t) =>
                  t.id.equals(job.entityId) &
                  t.accountUid.equals(job.accountUid),
            ))
          .write(
        MealRecordsCompanion(
          syncStatus: const Value('failed_permanent'),
          updatedAt: Value(_now()),
        ),
      );
    } else if (job.entityType == 'weight') {
      await (_db.update(_db.weightRecords)
            ..where(
              (t) =>
                  t.id.equals(job.entityId) &
                  t.accountUid.equals(job.accountUid),
            ))
          .write(
        const WeightRecordsCompanion(syncStatus: Value('failed_permanent')),
      );
    }
  }

  Future<bool> resetJobForRetry({
    required String uid,
    required int jobId,
  }) async {
    final job = await (_db.select(_db.syncQueueRecords)
          ..where((t) => t.id.equals(jobId) & t.accountUid.equals(uid)))
        .getSingleOrNull();
    if (job == null) {
      return false;
    }
    await (_db.update(_db.syncQueueRecords)..where((t) => t.id.equals(jobId)))
        .write(
      const SyncQueueRecordsCompanion(
        status: Value('pending'),
        attempts: Value(0),
        nextRetryAt: Value(null),
        lastError: Value(null),
      ),
    );
    if (job.entityType == 'meal') {
      final restoredStatus = switch (job.operation) {
        'create' => 'pending_create',
        'update' => 'pending_update',
        'delete' => 'pending_delete',
        _ => 'pending_update',
      };
      await (_db.update(_db.mealRecords)
            ..where(
              (t) =>
                  t.id.equals(job.entityId) &
                  t.accountUid.equals(job.accountUid),
            ))
          .write(MealRecordsCompanion(syncStatus: Value(restoredStatus)));
    } else if (job.entityType == 'weight') {
      await (_db.update(_db.weightRecords)
            ..where(
              (t) =>
                  t.id.equals(job.entityId) &
                  t.accountUid.equals(job.accountUid),
            ))
          .write(const WeightRecordsCompanion(
        syncStatus: Value('pending_create'),
      ));
    }
    return true;
  }

  Future<bool> discardJob({
    required String uid,
    required int jobId,
  }) async {
    final job = await (_db.select(_db.syncQueueRecords)
          ..where((t) => t.id.equals(jobId) & t.accountUid.equals(uid)))
        .getSingleOrNull();
    if (job == null) {
      return false;
    }
    String? imageToDelete;
    await _db.transaction(() async {
      await (_db.delete(_db.syncQueueRecords)..where((t) => t.id.equals(jobId)))
          .go();
      if (job.entityType == 'meal') {
        if (job.operation == 'create') {
          final row = await (_db.select(_db.mealRecords)
                ..where(
                  (t) => t.id.equals(job.entityId) & t.accountUid.equals(uid),
                ))
              .getSingleOrNull();
          imageToDelete = row?.imagePath;
          await (_db.delete(_db.mealRecords)
                ..where(
                  (t) => t.id.equals(job.entityId) & t.accountUid.equals(uid),
                ))
              .go();
        } else {
          await (_db.update(_db.mealRecords)
                ..where(
                  (t) => t.id.equals(job.entityId) & t.accountUid.equals(uid),
                ))
              .write(
            MealRecordsCompanion(
              syncStatus: const Value('synced'),
              updatedAt: Value(_now()),
            ),
          );
        }
      } else if (job.entityType == 'weight' && job.operation == 'create') {
        await (_db.update(_db.weightRecords)
              ..where(
                (t) => t.id.equals(job.entityId) & t.accountUid.equals(uid),
              ))
            .write(
          const WeightRecordsCompanion(syncStatus: Value('local_only')),
        );
      }
    });
    if (imageToDelete != null) {
      await _imageService.deleteManagedImage(imageToDelete);
    }
    return true;
  }
}
