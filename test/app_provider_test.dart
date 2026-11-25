import 'dart:convert';

import 'package:calo_ai/models/meal_entry.dart';
import 'package:calo_ai/providers/app_provider.dart';
import 'package:calo_ai/services/api_client.dart';
import 'package:calo_ai/services/auth_service.dart';
import 'package:calo_ai/services/storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _InMemoryTokenStore implements TokenStore {
  final Map<String, String> _store = {
    'caloai_access_token': 'token',
    'caloai_refresh_token': 'refresh',
  };

  @override
  Future<void> delete(String key) async => _store.remove(key);

  @override
  Future<String?> read(String key) async => _store[key];

  @override
  Future<void> write(String key, String value) async => _store[key] = value;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('AppProvider', () {
    test('handles zero nutrition goals without division-by-zero errors',
        () async {
      final api = ApiClient.forTesting(
        client: MockClient((_) async => http.Response('{}', 200)),
        tokenStore: _InMemoryTokenStore(),
      );
      final provider = AppProvider(
        storage: StorageService(),
        api: api,
        authService: AuthService(),
      );

      await provider.updateCalorieGoal(0);
      await provider.updateMacroGoals(protein: 0, carbs: 0, fat: 0);

      expect(provider.calorieProgress, 0.0);
      expect(provider.proteinProgress, 0.0);
      expect(provider.carbsProgress, 0.0);
      expect(provider.fatProgress, 0.0);
    });

    test('deleteMeal ignores missing ids and keeps meal if API delete fails',
        () async {
      var failDelete = true;
      final api = ApiClient.forTesting(
        client: MockClient((request) async {
          if (request.method == 'POST' &&
              request.url.path == '/api/v1/me/meals') {
            return http.Response(
              jsonEncode({
                'id': 'meal-1',
                'item_ids': ['item-1'],
              }),
              201,
            );
          }
          if (request.method == 'DELETE') {
            if (failDelete) {
              return http.Response('Server Error', 500);
            }
            return http.Response('', 204);
          }
          if (request.url.path == '/api/v1/me/rewards') {
            return http.Response('{}', 200);
          }
          return http.Response('{}', 200);
        }),
        tokenStore: _InMemoryTokenStore(),
      );

      final storage = StorageService();
      final meal = MealEntry(
        id: 'item-1',
        mealId: 'meal-1',
        itemId: 'item-1',
        name: 'Phở bò',
        calories: 450,
        protein: 25,
        carbs: 55,
        fat: 12,
        serving: '1 tô',
        timestamp: DateTime.now(),
        mealType: 'breakfast',
      );
      await storage.saveMeal(meal);

      final provider = AppProvider(
        storage: storage,
        api: api,
        authService: AuthService(),
      );
      await provider.init();
      expect(provider.allMeals, hasLength(1));

      // Missing id must be a safe no-op.
      await provider.deleteMeal('non-existent');
      expect(provider.allMeals, hasLength(1));

      // API failure must throw and preserve local meal.
      await expectLater(
        () => provider.deleteMeal('item-1'),
        throwsException,
      );
      expect(provider.allMeals, hasLength(1));

      // Succeeding API delete removes the meal.
      failDelete = false;
      await provider.deleteMeal('item-1');
      expect(provider.allMeals, isEmpty);
    });
  });
}
