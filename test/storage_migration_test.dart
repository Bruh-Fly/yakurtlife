import 'dart:convert';

import 'package:calo_ai/models/meal_entry.dart';
import 'package:calo_ai/providers/lifestyle_provider.dart';
import 'package:calo_ai/services/api_client.dart';
import 'package:calo_ai/services/app_database.dart';
import 'package:calo_ai/services/recipe_service.dart';
import 'package:calo_ai/services/storage_migration_service.dart';
import 'package:calo_ai/services/storage_service.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MemStore implements TokenStore {
  @override
  Future<void> delete(String key) async {}

  @override
  Future<String?> read(String key) async => null;

  @override
  Future<void> write(String key, String value) async {}
}

AppDatabase _memoryDb() => AppDatabase.forTesting(NativeDatabase.memory());

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('StorageMigrationService (SharedPreferences -> Drift)', () {
    test(
        'migrates full legacy dataset, verifies exact counts & samples, keeps legacy weights dateless, and retains old keys for 14 days',
        () async {
      final t0 = DateTime.utc(2026, 6, 1, 8, 30);
      final t1 = DateTime.utc(2026, 6, 1, 12, 15);
      final fastStart = DateTime.utc(2026, 5, 31, 20, 0);
      final fastEnd = DateTime.utc(2026, 6, 1, 12, 0);
      final activeFastStart = DateTime.utc(2026, 6, 1, 20, 0);

      SharedPreferences.setMockInitialValues({
        'caloai_calorie_goal': 1850,
        'caloai_life_water_goal': 2250,
        'caloai_meals_v1': [
          jsonEncode({
            'id': 'meal-1',
            'name': 'Pho Bo',
            'calories': 480,
            'protein': 30.0,
            'carbs': 56.0,
            'fat': 12.0,
            'serving': '1 bowl',
            'timestamp': t0.toIso8601String(),
            'mealType': 'breakfast',
            'mealId': 'rm-1',
            'itemId': 'ri-1',
          }),
          jsonEncode({
            'id': 'meal-2',
            'name': 'Com Ga',
            'calories': 620,
            'protein': 42.0,
            'carbs': 68.0,
            'fat': 18.0,
            'serving': '1 plate',
            'timestamp': t1.toIso8601String(),
            'mealType': 'lunch',
          }),
        ],
        'caloai_life_activities': [
          jsonEncode({
            'id': 'act-1',
            'name': 'Running',
            'minutes': 30,
            'calories': 290,
            'createdAt': t0.toIso8601String(),
            'distanceKm': 5.0,
            'note': 'Morning run',
          }),
        ],
        'caloai_life_fast_goal': 16,
        'caloai_life_fast_history': [
          jsonEncode({
            'startedAt': fastStart.toIso8601String(),
            'endedAt': fastEnd.toIso8601String(),
          }),
        ],
        'caloai_life_fast_start': activeFastStart.toIso8601String(),
        'caloai_life_weights': ['68.5', '69.2'],
        'caloai_life_favorites': ['52772', '52804'],
        'caloai_life_shopping': ['Chicken', 'Rice'],
        'caloai_life_shopping_checked': ['Rice'],
        'caloai_life_water_date': '2026-06-01',
        'caloai_life_water_amount': 1250,
        'caloai_life_steps_date': '2026-06-01',
        'caloai_life_steps_amount': 7400,
        'caloai_life_note_2026-06-01': jsonEncode({
          'mood': 4,
          'note': 'Felt great',
        }),
        'caloai_recipe_cache_test': '{"meals":[]}',
        'yakurtlife_recipe_title_v2_vi_52772': '{"id":"52772","name":"Ga"}',
      });

      final db = _memoryDb();
      addTearDown(db.close);
      final prefs = await SharedPreferences.getInstance();

      final result = await StorageMigrationService.migrateIfNeeded(
        db: db,
        prefs: prefs,
        now: t1,
      );

      expect(result.succeeded, isTrue);
      expect(result.fallbackToLegacy, isFalse);
      expect(result.state, StorageMigrationService.stateVerified);
      expect(result.counts.meals, 2);
      expect(result.counts.activities, 1);
      expect(result.counts.fasts, 2);
      expect(result.counts.weights, 2);
      expect(result.counts.favorites, 2);
      expect(result.counts.shoppingItems, 2);
      expect(result.counts.dailyLogs, 1);
      expect(result.counts.corruptedSkipped, 0);

      // Legacy keys MUST NOT be deleted immediately after verification.
      expect(prefs.getStringList('caloai_meals_v1'), isNotNull);
      expect(prefs.getStringList('caloai_life_weights'), isNotNull);
      expect(prefs.getString('caloai_recipe_cache_test'), isNotNull);

      // Legacy weights MUST keep recordedOn == null and isLegacy == true.
      final weights = await db.select(db.weightRecords).get();
      expect(weights.length, 2);
      for (final w in weights) {
        expect(w.recordedOn, isNull);
        expect(w.isLegacy, isTrue);
        expect(w.syncStatus, 'local_only');
      }

      // Day 13: still retained.
      final day13 = await StorageMigrationService.migrateIfNeeded(
        db: db,
        prefs: prefs,
        now: t1.add(const Duration(days: 13)),
      );
      expect(day13.cleanedLegacyKeys, isFalse);
      expect(day13.state, StorageMigrationService.stateVerified);
      expect(prefs.getStringList('caloai_meals_v1'), isNotNull);

      // Day 14: eligible for cleanup, while config keys remain untouched.
      final day14 = await StorageMigrationService.migrateIfNeeded(
        db: db,
        prefs: prefs,
        now: t1.add(const Duration(days: 14)),
      );
      expect(day14.cleanedLegacyKeys, isTrue);
      expect(day14.state, StorageMigrationService.stateCleaned);
      expect(prefs.getStringList('caloai_meals_v1'), isNull);
      expect(prefs.getStringList('caloai_life_weights'), isNull);
      expect(prefs.getString('caloai_recipe_cache_test'), isNull);
      expect(prefs.getString('yakurtlife_recipe_title_v2_vi_52772'), isNull);
      expect(prefs.getInt('caloai_calorie_goal'), 1850);
      expect(prefs.getInt('caloai_life_water_goal'), 2250);
    });

    test('handles empty SharedPreferences (fresh install) cleanly', () async {
      final db = _memoryDb();
      addTearDown(db.close);
      final prefs = await SharedPreferences.getInstance();

      final result = await StorageMigrationService.migrateIfNeeded(
        db: db,
        prefs: prefs,
      );

      expect(result.succeeded, isTrue);
      expect(result.state, StorageMigrationService.stateVerified);
      expect(result.counts.meals, 0);
      expect(result.counts.weights, 0);
    });

    test('fills defaults for missing optional fields and skips corrupted JSON',
        () async {
      final ts = DateTime.utc(2026, 6, 2, 9, 0);
      SharedPreferences.setMockInitialValues({
        'caloai_meals_v1': [
          // Valid with missing optional fields (mealType, serving, servingGrams, imagePath).
          jsonEncode({
            'id': 'meal-minimal',
            'name': 'Oatmeal',
            'calories': 320,
            'protein': 10,
            'carbs': 55,
            'fat': 6,
            'timestamp': ts.toIso8601String(),
          }),
          // Corrupted JSON.
          '{not valid json',
          // Missing required timestamp.
          jsonEncode({'id': 'bad-meal', 'name': 'Broken'}),
        ],
        'caloai_life_activities': [
          jsonEncode({
            'id': 'act-minimal',
            'name': 'Walk',
            'minutes': 20,
            'calories': 90,
            'createdAt': ts.toIso8601String(),
          }),
          'corrupted',
        ],
        'caloai_life_weights': ['65.4', 'not-a-number', '-10', '9000'],
        'caloai_life_note_2026-06-02': 'corrupted-note',
      });

      final db = _memoryDb();
      addTearDown(db.close);
      final prefs = await SharedPreferences.getInstance();

      final result = await StorageMigrationService.migrateIfNeeded(
        db: db,
        prefs: prefs,
      );

      expect(result.succeeded, isTrue);
      expect(result.counts.meals, 1);
      expect(result.counts.activities, 1);
      expect(result.counts.weights, 1);
      expect(result.counts.corruptedSkipped, 7);

      final meals = await db.select(db.mealRecords).get();
      expect(meals.single.mealType, 'other');
      expect(meals.single.serving, '1 serving');
      expect(meals.single.servingGrams, isNull);
    });

    test('migration is idempotent when re-executed without duplicating rows',
        () async {
      final ts = DateTime.utc(2026, 6, 3, 12, 0);
      SharedPreferences.setMockInitialValues({
        'caloai_meals_v1': [
          jsonEncode({
            'id': 'meal-idem',
            'name': 'Bun Cha',
            'calories': 550,
            'protein': 28,
            'carbs': 62,
            'fat': 20,
            'serving': '1 bowl',
            'timestamp': ts.toIso8601String(),
          }),
        ],
        'caloai_life_weights': ['70.5'],
      });

      final db = _memoryDb();
      addTearDown(db.close);
      final prefs = await SharedPreferences.getInstance();

      final first = await StorageMigrationService.migrateIfNeeded(
        db: db,
        prefs: prefs,
      );
      expect(first.succeeded, isTrue);

      // Force state back to 'none' to verify idempotency on interrupted retry.
      await prefs.setString(
        StorageMigrationService.stateKey,
        StorageMigrationService.stateNone,
      );
      final second = await StorageMigrationService.migrateIfNeeded(
        db: db,
        prefs: prefs,
      );
      expect(second.succeeded, isTrue);

      expect((await db.select(db.mealRecords).get()).length, 1);
      expect((await db.select(db.weightRecords).get()).length, 1);
    });

    test(
        'rolls back transaction and preserves all legacy SharedPreferences keys if DB fails mid-migration',
        () async {
      final ts = DateTime.utc(2026, 6, 4, 10, 0);
      SharedPreferences.setMockInitialValues({
        'caloai_meals_v1': [
          jsonEncode({
            'id': 'meal-keep',
            'name': 'Banh Mi',
            'calories': 420,
            'protein': 18,
            'carbs': 48,
            'fat': 16,
            'serving': '1 loaf',
            'timestamp': ts.toIso8601String(),
          }),
        ],
        'caloai_life_weights': ['64.0'],
      });

      final db = _memoryDb();
      addTearDown(db.close);
      // Force schema creation, then inject a trigger that aborts mid-transaction
      // after meals have already been inserted.
      await db.customSelect('SELECT 1').getSingle();
      await db.customStatement(
        'CREATE TRIGGER fail_weights BEFORE INSERT ON weight_records '
        'BEGIN SELECT RAISE(ABORT, \'simulated disk full\'); END;',
      );
      final prefs = await SharedPreferences.getInstance();

      final result = await StorageMigrationService.migrateIfNeeded(
        db: db,
        prefs: prefs,
      );

      expect(result.succeeded, isFalse);
      expect(result.fallbackToLegacy, isTrue);
      expect(result.state, StorageMigrationService.stateNone);
      // Transaction rolled back: meals inserted earlier in the transaction must be gone.
      expect(await db.select(db.mealRecords).get(), isEmpty);
      // Legacy SharedPreferences keys remain 100% untouched.
      expect(prefs.getStringList('caloai_meals_v1')?.length, 1);
      expect(prefs.getStringList('caloai_life_weights'), ['64.0']);
    });
  });

  group('Drift read/write integration & account isolation', () {
    test('StorageService and LifestyleProvider persist cleanly via Drift',
        () async {
      final db = _memoryDb();
      addTearDown(db.close);

      // Seed a legacy weight via migration, then add a new dated weight.
      SharedPreferences.setMockInitialValues({
        'caloai_life_weights': ['71.0'],
      });
      final prefs = await SharedPreferences.getInstance();
      await StorageMigrationService.migrateIfNeeded(db: db, prefs: prefs);

      final storage = StorageService(db: db);
      final meal = MealEntry(
        id: 'drift-meal-1',
        name: 'Com Tam',
        calories: 640,
        protein: 35,
        carbs: 72,
        fat: 22,
        serving: '1 plate',
        timestamp: DateTime(2026, 6, 5, 12, 0),
        mealType: 'lunch',
      );
      await storage.saveMeal(meal);
      final loadedMeals = await storage.loadMeals();
      expect(loadedMeals.length, 1);
      expect(loadedMeals.first.name, 'Com Tam');

      final life = LifestyleProvider(db: db);
      await life.init();
      expect(life.usesDrift, isTrue);
      expect(life.weightEntries.length, 1);
      expect(life.weightEntries.first.isLegacy, isTrue);
      expect(life.weightEntries.first.recordedOn, isNull);
      expect(life.datedWeightEntries, isEmpty);

      await life.addWater(500);
      await life.addSteps(2500);
      await life.saveNote(mood: 5, note: 'Energetic');
      await life.addWeight(69.8);
      await life.toggleFavorite('52772');
      await life.addShoppingItems(['Avocado']);

      final reloaded = LifestyleProvider(db: db);
      await reloaded.init();
      expect(reloaded.waterMl, 500);
      expect(reloaded.steps, 2500);
      expect(reloaded.mood, 5);
      expect(reloaded.note, 'Energetic');
      expect(reloaded.weightEntries.length, 2);
      expect(reloaded.datedWeightEntries.length, 1);
      expect(reloaded.datedWeightEntries.first.weightKg, 69.8);
      expect(reloaded.datedWeightEntries.first.isLegacy, isFalse);
      expect(reloaded.datedWeightEntries.first.recordedOn, isNotNull);
      expect(reloaded.favoriteRecipes, contains('52772'));
      expect(reloaded.shoppingList, contains('Avocado'));
    });

    test(
        'RecipeService stores cache in Drift with LRU/TTL instead of SharedPreferences',
        () async {
      final db = _memoryDb();
      addTearDown(db.close);
      final api = ApiClient.forTesting(
        client: MockClient((_) async => http.Response('{}', 200)),
        tokenStore: _MemStore(),
      );
      var networkCalls = 0;
      final service = RecipeService(
        api: api,
        db: db,
        client: MockClient((_) async {
          networkCalls++;
          return http.Response(
            '{"meals":[{"strArea":"Vietnamese"},{"strArea":"Japanese"}]}',
            200,
          );
        }),
      );
      addTearDown(service.close);

      final first = await service.areas();
      final second = await service.areas();
      expect(first, ['Japanese', 'Vietnamese']);
      expect(second, ['Japanese', 'Vietnamese']);
      expect(networkCalls, 1);

      final prefs = await SharedPreferences.getInstance();
      expect(
        prefs.getKeys().where((k) => k.startsWith('caloai_recipe_cache_')),
        isEmpty,
      );
      expect((await db.select(db.recipeCacheRecords).get()).length, 1);
    });

    test('Account A sign-out does not delete Account B data in Drift',
        () async {
      final db = _memoryDb();
      addTearDown(db.close);

      final storageA = StorageService(db: db, accountUid: 'user-a');
      final storageB = StorageService(db: db, accountUid: 'user-b');
      await storageA.saveMeal(
        MealEntry(
          id: 'a-meal',
          name: 'Meal A',
          calories: 300,
          protein: 20,
          carbs: 30,
          fat: 10,
          serving: '1',
          timestamp: DateTime(2026, 6, 5, 8, 0),
        ),
      );
      await storageB.saveMeal(
        MealEntry(
          id: 'b-meal',
          name: 'Meal B',
          calories: 500,
          protein: 30,
          carbs: 50,
          fat: 15,
          serving: '1',
          timestamp: DateTime(2026, 6, 5, 9, 0),
        ),
      );

      final lifeA = LifestyleProvider(db: db, accountUid: 'user-a');
      final lifeB = LifestyleProvider(db: db, accountUid: 'user-b');
      await lifeA.addWater(500);
      await lifeB.addWater(750);

      // User A signs out and clears only user-a data.
      await storageA.replaceMeals(const []);
      await lifeA.clearForSignOut();

      expect(await storageA.loadMeals(), isEmpty);
      expect((await storageB.loadMeals()).single.id, 'b-meal');

      final reloadedB = LifestyleProvider(db: db, accountUid: 'user-b');
      await reloadedB.init();
      expect(reloadedB.waterMl, 750);
    });
  });
}
