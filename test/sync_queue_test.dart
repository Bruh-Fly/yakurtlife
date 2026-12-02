import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:calo_ai/l10n/l10n.dart';
import 'package:calo_ai/models/meal_entry.dart';
import 'package:calo_ai/models/user_profile.dart';
import 'package:calo_ai/providers/app_provider.dart';
import 'package:calo_ai/providers/lifestyle_provider.dart';
import 'package:calo_ai/screens/today/today_sync_banner.dart';
import 'package:calo_ai/services/api_client.dart';
import 'package:calo_ai/services/app_database.dart';
import 'package:calo_ai/services/lifestyle_storage.dart';
import 'package:calo_ai/services/meal_image_service.dart';
import 'package:calo_ai/services/storage_migration_service.dart';
import 'package:calo_ai/services/storage_service.dart';
import 'package:calo_ai/services/sync_queue_service.dart';
import 'package:calo_ai/theme/app_theme.dart';
import 'package:calo_ai/widgets/meal_card.dart';
import 'package:drift/drift.dart' hide Column, isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MemoryTokenStore implements TokenStore {
  _MemoryTokenStore([Map<String, String>? initial])
      : _values = Map<String, String>.from(initial ?? {});

  factory _MemoryTokenStore.signedIn(String accessToken) => _MemoryTokenStore({
        'caloai_access_token': accessToken,
        'caloai_refresh_token': 'refresh-$accessToken',
      });

  final Map<String, String> _values;

  @override
  Future<void> delete(String key) async => _values.remove(key);

  @override
  Future<String?> read(String key) async => _values[key];

  @override
  Future<void> write(String key, String value) async => _values[key] = value;
}

MealEntry _sampleMeal({
  required String id,
  String name = 'Pho Bo',
  int calories = 520,
  String? mealId,
  String? itemId,
  String? imagePath,
  String syncStatus = 'pending_create',
  DateTime? timestamp,
}) =>
    MealEntry(
      id: id,
      name: name,
      calories: calories,
      protein: 32,
      carbs: 58,
      fat: 14,
      serving: '1 bowl',
      servingGrams: 450,
      timestamp: timestamp ?? DateTime.utc(2026, 6, 1, 7, 30),
      imagePath: imagePath,
      mealType: 'breakfast',
      mealId: mealId,
      itemId: itemId,
      syncStatus: syncStatus,
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;
  late Directory tempDir;
  late MealImageService imageService;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tempDir = await Directory.systemTemp.createTemp('yakurtlife_sync_test_');
    imageService = MealImageService(documentsDirProvider: () async => tempDir);
  });

  tearDown(() async {
    await db.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('SyncQueue coalescing & image lifecycle', () {
    test('create + update coalesces into single create keeping client_id',
        () async {
      final api = ApiClient.forTesting(
        client: MockClient((_) async => http.Response('{}', 200)),
        tokenStore: _MemoryTokenStore.signedIn('tok-a'),
      );
      final queue = SyncQueueService(
        db: db,
        api: api,
        imageService: imageService,
      );
      await queue.setActiveAccount('user-a');

      final meal = _sampleMeal(id: 'local-meal-1', calories: 400);
      await queue.enqueueMealCreate(meal, clientId: 'cid-123');
      await queue.enqueueMealUpdate(
        meal.copyWith(name: 'Pho Bo Dac Biet', calories: 650),
      );

      final jobs = await db.select(db.syncQueueRecords).get();
      expect(jobs.length, 1);
      expect(jobs.first.operation, 'create');
      final payload =
          jsonDecode(jobs.first.payloadJson) as Map<String, dynamic>;
      expect(payload['client_id'], 'cid-123');
      expect(payload['name'], 'Pho Bo Dac Biet');
      expect(payload['calories'], 650);
    });

    test(
        'create + delete on unsynced meal cancels queue and deletes local row & managed image',
        () async {
      final mealsDir = Directory('${tempDir.path}/meals');
      await mealsDir.create(recursive: true);
      final imgFile = File('${mealsDir.path}/m1.jpg');
      await imgFile.writeAsBytes([1, 2, 3, 4]);

      final storage = StorageService(db: db, accountUid: 'user-a');
      final api = ApiClient.forTesting(
        client: MockClient((_) async => http.Response('{}', 200)),
        tokenStore: _MemoryTokenStore.signedIn('tok-a'),
      );
      final queue = SyncQueueService(
        db: db,
        api: api,
        imageService: imageService,
      );
      await queue.setActiveAccount('user-a');

      final meal = _sampleMeal(id: 'local-m1', imagePath: imgFile.path);
      await storage.saveMeal(meal);
      await queue.enqueueMealCreate(meal, clientId: 'cid-m1');
      await queue.enqueueMealDelete(meal);

      expect(await db.select(db.syncQueueRecords).get(), isEmpty);
      expect(await db.select(db.mealRecords).get(), isEmpty);
      expect(imgFile.existsSync(), isFalse);
    });

    test(
        'synced meal update + offline delete hides meal immediately and deletes image only after server confirms',
        () async {
      final mealsDir = Directory('${tempDir.path}/meals');
      await mealsDir.create(recursive: true);
      final imgFile = File('${mealsDir.path}/synced.jpg');
      await imgFile.writeAsBytes([9, 8, 7]);

      final deletedPaths = <String>[];
      final api = ApiClient.forTesting(
        client: MockClient((request) async {
          if (request.method == 'DELETE') {
            deletedPaths.add(request.url.path);
            return http.Response(jsonEncode({'status': 'deleted'}), 200);
          }
          return http.Response('{}', 200);
        }),
        tokenStore: _MemoryTokenStore.signedIn('tok-a'),
      );
      final storage = StorageService(db: db, accountUid: 'user-a');
      final queue = SyncQueueService(
        db: db,
        api: api,
        imageService: imageService,
        activeAccountResolver: () async => 'user-a',
      );
      await queue.setActiveAccount('user-a');

      final meal = _sampleMeal(
        id: 'item-55',
        mealId: 'meal-55',
        itemId: 'item-55',
        imagePath: imgFile.path,
        syncStatus: 'synced',
      );
      await storage.saveMeal(meal);
      await queue.enqueueMealUpdate(meal.copyWith(calories: 600));
      await queue.enqueueMealDelete(meal);

      // Update dropped, delete queued, UI list hides pending_delete, image STILL exists!
      final jobs = await db.select(db.syncQueueRecords).get();
      expect(jobs.length, 1);
      expect(jobs.first.operation, 'delete');
      expect(await storage.loadMeals(), isEmpty);
      expect(imgFile.existsSync(), isTrue);

      // Flush succeeds -> server DELETE called, DB row deleted, image now deleted!
      await queue.flush(forceDue: true);
      expect(deletedPaths, ['/api/v1/me/meals/meal-55/items/item-55']);
      expect(await db.select(db.syncQueueRecords).get(), isEmpty);
      expect(await db.select(db.mealRecords).get(), isEmpty);
      expect(imgFile.existsSync(), isFalse);
    });

    test('nutrition_goals and profile coalesce into a single latest job',
        () async {
      final api = ApiClient.forTesting(
        client: MockClient((_) async => http.Response('{}', 200)),
        tokenStore: _MemoryTokenStore.signedIn('tok-a'),
      );
      final queue = SyncQueueService(db: db, api: api);
      await queue.setActiveAccount('user-a');

      await queue.enqueueNutritionGoalsUpdate(
        calories: 1800,
        protein: 110,
        carbs: 180,
        fat: 60,
      );
      await queue.enqueueNutritionGoalsUpdate(
        calories: 2100,
        protein: 140,
        carbs: 210,
        fat: 70,
      );

      final profile1 = UserProfile(
        uid: 'user-a',
        name: 'An',
        goal: 'maintain',
        rate: 'moderate',
        sex: 'female',
        age: 26,
        height: 162,
        weight: 54,
        targetWeight: 54,
        activity: 'light',
        diet: 'none',
        mealsPerDay: 3,
        exercise: '3-5',
        sleep: '7-8',
        dailyCalories: 1800,
        proteinGoal: 110,
        carbsGoal: 180,
        fatGoal: 60,
        email: 'an@example.com',
        createdAt: DateTime.utc(2026, 1, 1),
      );
      await queue.enqueueProfileUpdate(profile1);
      await queue.enqueueProfileUpdate(
        UserProfile.fromJson({...profile1.toJson(), 'name': 'An Nguyen'}),
      );

      final jobs = await db.select(db.syncQueueRecords).get();
      expect(jobs.length, 2);
      final goalsJob =
          jobs.firstWhere((j) => j.entityType == 'nutrition_goals');
      final profileJob = jobs.firstWhere((j) => j.entityType == 'profile');
      expect(
        (jsonDecode(goalsJob.payloadJson) as Map)['daily_calories'],
        2100,
      );
      expect(
        (jsonDecode(profileJob.payloadJson) as Map)['name'],
        'An Nguyen',
      );
    });
  });

  group('Backoff, single-flight, and ambiguous retry reconciliation', () {
    test('exponential backoff schedules nextRetryAt and skips until due',
        () async {
      var now = DateTime.utc(2026, 6, 1, 10, 0, 0);
      var shouldFail = true;
      var postCount = 0;

      final api = ApiClient.forTesting(
        client: MockClient((request) async {
          if (request.method == 'POST' &&
              request.url.path == '/api/v1/me/meals') {
            postCount++;
            if (shouldFail) {
              return http.Response('Server Error', 500);
            }
            return http.Response(
              jsonEncode({
                'id': 'srv-meal-1',
                'item_ids': ['srv-item-1'],
              }),
              200,
            );
          }
          if (request.method == 'GET' &&
              request.url.path == '/api/v1/me/meals') {
            return http.Response(jsonEncode(<dynamic>[]), 200);
          }
          return http.Response('{}', 200);
        }),
        tokenStore: _MemoryTokenStore.signedIn('tok-a'),
      );
      final storage = StorageService(db: db, accountUid: 'user-a');
      final queue = SyncQueueService(
        db: db,
        api: api,
        nowProvider: () => now,
        activeAccountResolver: () async => 'user-a',
      );
      await queue.setActiveAccount('user-a');
      final meal = _sampleMeal(id: 'backoff-1');
      await storage.saveMeal(meal);
      await queue.enqueueMealCreate(meal, clientId: 'cid-b1');

      expect(SyncQueueService.defaultBackoff(1), const Duration(seconds: 5));
      expect(SyncQueueService.defaultBackoff(2), const Duration(seconds: 10));
      expect(SyncQueueService.defaultBackoff(3), const Duration(seconds: 20));
      expect(SyncQueueService.defaultBackoff(12), const Duration(minutes: 30));

      // Attempt 1 fails -> nextRetryAt = now + 5s.
      await queue.flush();
      expect(postCount, 1);
      var jobs = await db.select(db.syncQueueRecords).get();
      expect(jobs.single.attempts, 1);
      expect(
        jobs.single.nextRetryAt?.toUtc(),
        now.add(const Duration(seconds: 5)),
      );

      // Flushing 2 seconds later skips the job!
      now = now.add(const Duration(seconds: 2));
      await queue.flush();
      expect(postCount, 1);

      // Advance past backoff -> succeeds!
      shouldFail = false;
      now = now.add(const Duration(seconds: 4));
      await queue.flush();
      expect(postCount, 2);
      expect(await db.select(db.syncQueueRecords).get(), isEmpty);
    });

    test('concurrent flush() calls are single-flight and send each job once',
        () async {
      var postCount = 0;
      String? capturedClientId;
      String? capturedIdempotencyHeader;

      final api = ApiClient.forTesting(
        client: MockClient((request) async {
          if (request.method == 'POST' &&
              request.url.path == '/api/v1/me/meals') {
            postCount++;
            capturedIdempotencyHeader = request.headers['Idempotency-Key'];
            final body = jsonDecode(request.body) as Map<String, dynamic>;
            capturedClientId = body['client_id'] as String?;
            await Future<void>.delayed(const Duration(milliseconds: 30));
            return http.Response(
              jsonEncode({
                'id': 'srv-m1',
                'item_ids': ['srv-i1'],
              }),
              200,
            );
          }
          return http.Response('{}', 200);
        }),
        tokenStore: _MemoryTokenStore.signedIn('tok-a'),
      );
      final storage = StorageService(db: db, accountUid: 'user-a');
      final queue = SyncQueueService(
        db: db,
        api: api,
        activeAccountResolver: () async => 'user-a',
      );
      await queue.setActiveAccount('user-a');

      final meal = _sampleMeal(id: 'sf-meal-1');
      await storage.saveMeal(meal);
      await queue.enqueueMealCreate(meal, clientId: 'uuid-sf-1');

      await Future.wait([
        queue.flush(forceDue: true),
        queue.flush(forceDue: true),
        queue.flush(forceDue: true),
      ]);

      expect(postCount, 1);
      expect(capturedClientId, 'uuid-sf-1');
      expect(capturedIdempotencyHeader, 'uuid-sf-1');
      expect(queue.pendingCount, 0);
    });

    test(
        'network drop mid-flush reconciles committed meal & weight from server without duplicate POST',
        () async {
      final mealTimestamp = DateTime.utc(2026, 6, 1, 8, 15, 0);
      final weightDate = DateTime.utc(2026, 6, 1);
      var mealPosts = 0;
      var weightPosts = 0;
      var mealGets = 0;
      var weightGets = 0;

      final api = ApiClient.forTesting(
        client: MockClient((request) async {
          if (request.url.path == '/api/v1/me/meals') {
            if (request.method == 'POST') {
              mealPosts++;
              // Server commits but response drops with TimeoutException.
              throw TimeoutException('drop after commit');
            }
            if (request.method == 'GET') {
              mealGets++;
              return http.Response(
                jsonEncode([
                  {
                    'id': 'remote-meal-99',
                    'meal_type': 'breakfast',
                    'timestamp': mealTimestamp.toIso8601String(),
                    'items': [
                      {
                        'id': 'remote-item-99',
                        'name': 'Bun Cha',
                        'calories': 560,
                        'protein': 32,
                        'carbs': 58,
                        'fat': 14,
                        'serving': '1 bowl',
                        'serving_grams': 450,
                      },
                    ],
                  },
                ]),
                200,
              );
            }
          }
          if (request.url.path == '/api/v1/me/weight') {
            if (request.method == 'POST') {
              weightPosts++;
              throw const SocketException('drop after commit');
            }
            if (request.method == 'GET') {
              weightGets++;
              return http.Response(
                jsonEncode([
                  {
                    'id': 'remote-weight-77',
                    'recorded_on': '2026-06-01',
                    'weight_kg': 64.5,
                    'note': 'morning',
                  },
                ]),
                200,
              );
            }
          }
          return http.Response('{}', 200);
        }),
        tokenStore: _MemoryTokenStore.signedIn('tok-a'),
      );

      final storage = StorageService(db: db, accountUid: 'user-a');
      final lifeStore = LifestyleDriftStore(db, accountUid: 'user-a');
      final queue = SyncQueueService(
        db: db,
        api: api,
        activeAccountResolver: () async => 'user-a',
      );
      await queue.setActiveAccount('user-a');

      final meal = _sampleMeal(
        id: 'ambig-meal',
        name: 'Bun Cha',
        calories: 560,
        timestamp: mealTimestamp,
      );
      await storage.saveMeal(meal);
      await queue.enqueueMealCreate(meal, clientId: 'cid-ambig-meal');

      final weight = WeightRecordEntry(
        id: 'ambig-weight',
        weightKg: 64.5,
        recordedOn: weightDate,
        isLegacy: false,
        note: 'morning',
      );
      await lifeStore.insertWeight(weight, syncStatus: 'pending_create');
      await queue.enqueueWeightCreate(weight);

      // Flush 1: meal POST drops -> loop breaks on timeout.
      await queue.flush(forceDue: true);
      expect(mealPosts, 1);
      expect(weightPosts, 0);

      // Flush 2: meal reconciles via GET (NO second POST!), then weight POST drops.
      await queue.flush(forceDue: true);
      expect(mealGets, 1);
      expect(mealPosts, 1);
      expect(weightPosts, 1);

      // Flush 3: weight reconciles via GET (NO second POST!).
      await queue.flush(forceDue: true);
      expect(weightGets, 1);
      expect(weightPosts, 1);
      expect(await db.select(db.syncQueueRecords).get(), isEmpty);

      final savedMeals = await storage.loadMeals();
      expect(savedMeals.single.mealId, 'remote-meal-99');
      expect(savedMeals.single.itemId, 'remote-item-99');
      expect(savedMeals.single.syncStatus, 'synced');

      final savedWeights = await db.select(db.weightRecords).get();
      expect(savedWeights.single.remoteId, 'remote-weight-77');
      expect(savedWeights.single.syncStatus, 'synced');
    });
  });

  group('Auth 401 pause, 4xx permanent failure, and account isolation', () {
    test(
        'unrecoverable 401 pauses queue, keeps pending jobs intact, fires sign-out once, no loop',
        () async {
      var sessionExpiredCount = 0;
      var mealRequests = 0;
      var refreshRequests = 0;

      late SyncQueueService queue;
      final tokens = _MemoryTokenStore({
        'caloai_access_token': 'expired-a',
        'caloai_refresh_token': 'revoked-a',
      });
      final api = ApiClient.forTesting(
        client: MockClient((request) async {
          if (request.url.path == '/api/v1/auth/refresh') {
            refreshRequests++;
            return http.Response(jsonEncode({'detail': 'revoked'}), 401);
          }
          mealRequests++;
          return http.Response('Unauthorized', 401);
        }),
        tokenStore: tokens,
        onSessionExpired: () {
          sessionExpiredCount++;
          queue.pauseForAuthExpired();
        },
      );

      final storage = StorageService(db: db, accountUid: 'user-a');
      queue = SyncQueueService(
        db: db,
        api: api,
        activeAccountResolver: () async => 'user-a',
      );
      await queue.setActiveAccount('user-a');

      final meal = _sampleMeal(id: 'auth-meal-1');
      await storage.saveMeal(meal);
      await queue.enqueueMealCreate(meal, clientId: 'cid-auth-1');

      await queue.flush(forceDue: true);
      expect(queue.isPausedForAuth, isTrue);
      expect(refreshRequests, 1);
      expect(sessionExpiredCount, 1);
      expect(queue.pendingCount, 1);
      expect(queue.failedCount, 0);

      // Pending job & meal remain preserved; repeated flushes do NOT loop!
      final beforeRequests = mealRequests;
      await queue.flush(forceDue: true);
      await queue.flush(forceDue: true);
      expect(mealRequests, beforeRequests);
      expect((await db.select(db.syncQueueRecords).get()).length, 1);
      expect((await storage.loadMeals()).length, 1);
    });

    test('400/422 marks failed_permanent and supports user retry & discard',
        () async {
      var rejectWith422 = true;
      final api = ApiClient.forTesting(
        client: MockClient((request) async {
          if (request.method == 'POST' &&
              request.url.path == '/api/v1/me/meals') {
            if (rejectWith422) {
              return http.Response(
                jsonEncode({'detail': 'Invalid calorie value'}),
                422,
              );
            }
            return http.Response(
              jsonEncode({
                'id': 'srv-m-ok',
                'item_ids': ['srv-i-ok'],
              }),
              200,
            );
          }
          return http.Response('{}', 200);
        }),
        tokenStore: _MemoryTokenStore.signedIn('tok-a'),
      );

      final storage = StorageService(db: db, accountUid: 'user-a');
      final queue = SyncQueueService(
        db: db,
        api: api,
        activeAccountResolver: () async => 'user-a',
      );
      await queue.setActiveAccount('user-a');

      final m1 = _sampleMeal(id: 'fail-retry-1');
      final m2 = _sampleMeal(id: 'fail-discard-2');
      await storage.saveMeal(m1);
      await storage.saveMeal(m2);
      await queue.enqueueMealCreate(m1, clientId: 'cid-f1');
      await queue.enqueueMealCreate(m2, clientId: 'cid-f2');

      await queue.flush(forceDue: true);
      expect(queue.failedCount, 2);
      expect(queue.pendingCount, 0);
      final loaded = await storage.loadMeals();
      expect(loaded.every((m) => m.isSyncFailed), isTrue);

      // Retry job 1 succeeds once backend accepts it.
      rejectWith422 = false;
      final job1 =
          queue.failedJobs.firstWhere((j) => j.entityId == 'fail-retry-1');
      await queue.retryJob(job1.id);
      expect(queue.failedCount, 1);

      // Discard job 2 cleans up queue job & local meal row.
      final job2 =
          queue.failedJobs.firstWhere((j) => j.entityId == 'fail-discard-2');
      await queue.discardJob(job2.id);
      expect(queue.failedCount, 0);
      final remainingMeals = await storage.loadMeals();
      expect(remainingMeals.map((m) => m.id).toList(), ['fail-retry-1']);
      expect(remainingMeals.single.syncStatus, 'synced');
    });

    test(
        'sign-out with pending jobs & Account A -> Account B switch never sends A jobs with B token',
        () async {
      String? currentLoggedInUid = 'user-a';
      final tokens = _MemoryTokenStore.signedIn('token-a');
      final sentAuthHeaders = <String?>[];
      final sentMealNames = <String>[];

      final api = ApiClient.forTesting(
        client: MockClient((request) async {
          if (request.method == 'POST' &&
              request.url.path == '/api/v1/me/meals') {
            sentAuthHeaders.add(request.headers['Authorization']);
            final body = jsonDecode(request.body) as Map<String, dynamic>;
            final items = body['items'] as List<dynamic>;
            sentMealNames.add((items.first as Map)['name'] as String);
            return http.Response(
              jsonEncode({
                'id': 'srv-m-a',
                'item_ids': ['srv-i-a'],
              }),
              200,
            );
          }
          if (request.method == 'POST' &&
              request.url.path == '/api/v1/me/weight') {
            sentAuthHeaders.add(request.headers['Authorization']);
            return http.Response(
              jsonEncode({
                'id': 'srv-w-a',
                'recorded_on': '2026-06-01',
                'weight_kg': 68.0,
              }),
              200,
            );
          }
          return http.Response('{}', 200);
        }),
        tokenStore: tokens,
      );

      final storage = StorageService(db: db, accountUid: 'user-a');
      final queue = SyncQueueService(
        db: db,
        api: api,
        activeAccountResolver: () async => currentLoggedInUid,
      );
      final app = AppProvider(storage: storage, api: api, syncQueue: queue);
      final life = LifestyleProvider(
        db: db,
        accountUid: 'user-a',
        api: api,
        syncQueue: queue,
      );
      await queue.setActiveAccount('user-a');

      // Account A queues offline meal & weight (without flushing yet).
      final mealA = _sampleMeal(id: 'meal-of-a', name: 'Account A Secret Pho');
      await storage.saveMeal(mealA);
      await queue.enqueueMealCreate(mealA, clientId: 'cid-a1');
      final weightA = WeightRecordEntry(
        id: 'weight-of-a',
        weightKg: 68.0,
        recordedOn: DateTime.utc(2026, 6, 1),
        isLegacy: false,
      );
      await LifestyleDriftStore(db, accountUid: 'user-a')
          .insertWeight(weightA, syncStatus: 'pending_create');
      await queue.enqueueWeightCreate(weightA);
      expect(queue.pendingCount, 2);

      // Account A signs out (preserving pending Drift rows scoped to user-a).
      await queue.onSignOut();
      await app.clearForSignOut(preservePendingInStorage: true);
      await life.clearForSignOut(preservePendingInStorage: true);
      currentLoggedInUid = null;
      await tokens.delete('caloai_access_token');
      await tokens.delete('caloai_refresh_token');

      // Account B signs in with token-b.
      currentLoggedInUid = 'user-b';
      await tokens.write('caloai_access_token', 'token-b');
      await tokens.write('caloai_refresh_token', 'refresh-token-b');
      await app.setAccountUid('user-b');
      await life.setAccountUid('user-b');
      await queue.setActiveAccount('user-b');

      // Account B sees ZERO of Account A's data and flush sends ZERO requests!
      expect(app.allMeals, isEmpty);
      expect(life.weightEntries, isEmpty);
      expect(queue.pendingCount, 0);
      await queue.flush(forceDue: true);
      expect(sentAuthHeaders, isEmpty);
      expect(sentMealNames, isEmpty);

      // Account B signs out and Account A signs back in -> A's jobs flush ONLY with token-a!
      await queue.onSignOut();
      currentLoggedInUid = 'user-a';
      await tokens.write('caloai_access_token', 'token-a');
      await tokens.write('caloai_refresh_token', 'refresh-token-a');
      await app.setAccountUid('user-a');
      await life.setAccountUid('user-a');
      await queue.setActiveAccount('user-a');

      expect(app.allMeals.length, 1);
      expect(queue.pendingCount, 2);
      await queue.flush(forceDue: true);
      expect(sentAuthHeaders, ['Bearer token-a', 'Bearer token-a']);
      expect(sentMealNames, ['Account A Secret Pho']);
      expect(queue.pendingCount, 0);
    });

    test('legacy weights and guest account never enter sync queue', () async {
      final api = ApiClient.forTesting(
        client: MockClient((_) async => http.Response('{}', 200)),
        tokenStore: _MemoryTokenStore.signedIn('tok-a'),
      );
      final queue = SyncQueueService(db: db, api: api);

      // Guest account -> rejected.
      await queue.setActiveAccount('guest');
      expect(await queue.enqueueMealCreate(_sampleMeal(id: 'g1')), isFalse);
      expect(
        await queue.enqueueWeightCreate(
          WeightRecordEntry(
            id: 'gw1',
            weightKg: 60,
            recordedOn: DateTime.utc(2026, 6, 1),
            isLegacy: false,
          ),
        ),
        isFalse,
      );

      // Signed-in account, legacy weights (isLegacy or recordedOn == null) -> rejected.
      await queue.setActiveAccount('user-a');
      expect(
        await queue.enqueueWeightCreate(
          const WeightRecordEntry(
            id: 'leg-1',
            weightKg: 70,
            recordedOn: null,
            isLegacy: true,
          ),
        ),
        isFalse,
      );
      expect(
        await queue.enqueueWeightCreate(
          WeightRecordEntry(
            id: 'leg-2',
            weightKg: 70,
            recordedOn: DateTime.utc(2026, 6, 1),
            isLegacy: true,
          ),
        ),
        isFalse,
      );
      expect(await db.select(db.syncQueueRecords).get(), isEmpty);
    });

    test('adoptDefaultAccountRows re-homes 3B-1 default rows idempotently',
        () async {
      await db.into(db.weightRecords).insert(
            WeightRecordsCompanion(
              id: const Value('legacy_weight_0'),
              accountUid: const Value('default'),
              weightKg: const Value(65.0),
              recordedOn: const Value(null),
              isLegacy: const Value(true),
              syncStatus: const Value('local_only'),
              createdAt: Value(DateTime.utc(2026, 5, 1)),
            ),
          );
      await StorageMigrationService.adoptDefaultAccountRows(
        db: db,
        targetUid: 'user-a',
      );
      await StorageMigrationService.adoptDefaultAccountRows(
        db: db,
        targetUid: 'user-a',
      );
      final rows = await db.select(db.weightRecords).get();
      expect(rows.length, 1);
      expect(rows.single.accountUid, 'user-a');
    });
  });

  group('Sync UI widgets (TodaySyncBanner & MealCard)', () {
    Widget wrapApp(Widget child, SyncQueueService queue, Locale locale) =>
        ChangeNotifierProvider<SyncQueueService?>.value(
          value: queue,
          child: MaterialApp(
            theme: AppTheme.light,
            locale: locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: Scaffold(body: child),
          ),
        );

    testWidgets(
        'renders localized TodaySyncBanner and MealCard badges in vi, en, and ar RTL without overflow',
        (tester) async {
      final api = ApiClient.forTesting(
        client: MockClient((_) async => http.Response('err', 422)),
        tokenStore: _MemoryTokenStore.signedIn('tok-a'),
      );
      final queue = SyncQueueService(
        db: db,
        api: api,
        activeAccountResolver: () async => 'user-a',
      );
      await queue.setActiveAccount('user-a');
      final pendingMeal = _sampleMeal(
          id: 'ui-m1', name: 'Com Tam', syncStatus: 'pending_create');
      await queue.enqueueMealCreate(pendingMeal, clientId: 'cid-ui-1');

      for (final locale in const [Locale('en'), Locale('vi'), Locale('ar')]) {
        await tester.pumpWidget(
          wrapApp(
            Column(
              children: [
                const TodaySyncBanner(),
                MealCard(meal: pendingMeal, onDelete: () async => true),
              ],
            ),
            queue,
            locale,
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }

      // Trigger 422 -> banner switches to Failed and Review sheet shows Retry / Discard.
      await queue.flush(forceDue: true);
      await tester.pumpWidget(
        wrapApp(
          Column(
            children: [
              const TodaySyncBanner(),
              MealCard(
                meal: pendingMeal.copyWith(syncStatus: 'failed_permanent'),
                onDelete: () async => true,
              ),
            ],
          ),
          queue,
          const Locale('en'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Review'), findsOneWidget);
      await tester.tap(find.text('Review'));
      await tester.pumpAndSettle();
      expect(find.text('Retry'), findsOneWidget);
      expect(find.text('Discard'), findsOneWidget);
    });
  });
}
