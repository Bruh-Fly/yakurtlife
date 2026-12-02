import 'dart:convert';

import 'package:calo_ai/l10n/l10n.dart';
import 'package:calo_ai/models/meal_entry.dart';
import 'package:calo_ai/models/recipe.dart';
import 'package:calo_ai/providers/app_provider.dart';
import 'package:calo_ai/providers/language_provider.dart';
import 'package:calo_ai/providers/lifestyle_provider.dart';
import 'package:calo_ai/screens/main_screen.dart';
import 'package:calo_ai/screens/nutrition/serving_info.dart';
import 'package:calo_ai/services/api_client.dart';
import 'package:calo_ai/services/auth_service.dart';
import 'package:calo_ai/services/gemini_service.dart';
import 'package:calo_ai/services/health_connect_service.dart';
import 'package:calo_ai/services/open_food_facts_service.dart';
import 'package:calo_ai/services/recipe_filter.dart';
import 'package:calo_ai/services/recipe_service.dart';
import 'package:calo_ai/services/storage_service.dart';
import 'package:calo_ai/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MemTokenStore implements TokenStore {
  @override
  Future<void> delete(String key) async {}

  @override
  Future<String?> read(String key) async => null;

  @override
  Future<void> write(String key, String value) async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('OpenFoodFactsService', () {
    test('search parses valid products and filters unnamed items', () async {
      final service = OpenFoodFactsService(
        client: MockClient((request) async {
          expect(request.url.path, '/cgi/search.pl');
          expect(request.url.queryParameters['search_terms'], 'oats');
          return http.Response(
            jsonEncode({
              'products': [
                {
                  'product_name': 'Rolled Oats',
                  'nutriments': {
                    'energy-kcal_100g': 380,
                    'proteins_100g': 13.5,
                    'carbohydrates_100g': 67,
                    'fat_100g': 6.5,
                  },
                },
                {
                  'product_name': '',
                  'nutriments': {'energy-kcal_100g': 100},
                },
              ],
            }),
            200,
          );
        }),
      );
      addTearDown(service.close);

      final results = await service.search('oats', languageCode: 'en');
      expect(results, hasLength(1));
      expect(results.first.name, 'Rolled Oats');
      expect(results.first.kcal, 380);
      expect(results.first.protein, 13.5);
      expect(results.first.serving, '100 g');
    });

    test('lookupBarcode returns null when status is not 1', () async {
      final service = OpenFoodFactsService(
        client: MockClient((_) async => http.Response('{"status":0}', 200)),
      );
      addTearDown(service.close);

      final product = await service.lookupBarcode('000000', languageCode: 'en');
      expect(product, isNull);
    });

    test('lookupBarcode returns product when status is 1', () async {
      final service = OpenFoodFactsService(
        client: MockClient(
          (_) async => http.Response(
            jsonEncode({
              'status': 1,
              'product': {
                'product_name': 'Greek Yogurt',
                'nutriments': {
                  'energy-kcal_100g': 59,
                  'proteins_100g': 10,
                  'carbohydrates_100g': 3.6,
                  'fat_100g': 0.4,
                },
              },
            }),
            200,
          ),
        ),
      );
      addTearDown(service.close);

      final product = await service.lookupBarcode('123456', languageCode: 'en');
      expect(product, isNotNull);
      expect(product!.name, 'Greek Yogurt');
      expect(product.kcal, 59);
      expect(product.serving, '100 g');
    });
  });

  group('ServingInfo', () {
    test('parses amount, unit, and grams cleanly from MealEntry', () {
      final meal = MealEntry(
        id: 'm1',
        name: 'Boiled Eggs',
        calories: 140,
        protein: 12,
        carbs: 1,
        fat: 10,
        serving: '2 eggs (94 g)',
        mealType: 'Breakfast',
        timestamp: DateTime(2026, 1, 1),
      );
      final parsed = ServingInfo.parse(meal);
      expect(parsed.quantity, 2);
      expect(parsed.unit, 'egg');
      expect(parsed.baseGrams, 94);
      expect(parsed.massPerUnit, 47);
      expect(ServingInfo.formatQuantity(1.5), '1.5');
      expect(ServingInfo.formatQuantity(2.0), '2');
    });

    test('falls back to 1 serving on empty string', () {
      final meal = MealEntry(
        id: 'm2',
        name: 'Custom Bowl',
        calories: 350,
        protein: 20,
        carbs: 40,
        fat: 10,
        serving: '',
        mealType: 'Lunch',
        timestamp: DateTime(2026, 1, 1),
      );
      final parsed = ServingInfo.parse(meal);
      expect(parsed.quantity, 1);
      expect(parsed.unit, 'serving');
    });
  });

  group('RecipeFilter', () {
    const pho = Recipe(
      id: '1',
      name: 'Beef Pho',
      category: 'Beef',
      area: 'Vietnamese',
      thumbnail: '',
      instructions: 'Simmer broth',
      ingredients: [('Beef', '200g'), ('Rice noodle', '150g')],
    );
    const salad = Recipe(
      id: '2',
      name: 'Garden Salad',
      category: 'Vegetarian',
      area: 'French',
      thumbnail: '',
      instructions: 'Toss vegetables',
      ingredients: [('Lettuce', '100g'), ('Tomato', '1')],
    );

    test('filters vegetarian and meat recipes accurately', () {
      expect(
        RecipeFilter.matchesSelectedFilters(salad, {
          'Diets': {'Vegan'},
        }),
        isTrue,
      );
      expect(
        RecipeFilter.matchesSelectedFilters(pho, {
          'Diets': {'Vegetarian'},
        }),
        isFalse,
      );
      expect(
        RecipeFilter.matchesSelectedFilters(pho, {
          'Ingredients': {'Meat'},
        }),
        isTrue,
      );
    });
  });

  group('MainScreen NavigationBar', () {
    testWidgets('uses Material 3 NavigationBar with 4 destinations',
        (tester) async {
      final api = ApiClient.forTesting(
        client: MockClient((_) async => http.Response('{}', 200)),
        tokenStore: _MemTokenStore(),
      );
      final auth = AuthService();
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<ApiClient>.value(value: api),
            Provider<AuthService>.value(value: auth),
            Provider<RecipeService>(
              create: (_) => RecipeService(api: api),
              dispose: (_, s) => s.close(),
            ),
            Provider<OpenFoodFactsService>(
              create: (_) => OpenFoodFactsService(
                client: MockClient(
                  (_) async => http.Response('{"products":[]}', 200),
                ),
              ),
              dispose: (_, s) => s.close(),
            ),
            Provider<GeminiService>.value(value: GeminiService(api: api)),
            Provider<HealthConnectService>.value(value: HealthConnectService()),
            ChangeNotifierProvider<AppProvider>(
              create: (_) => AppProvider(
                storage: StorageService(),
                api: api,
                authService: auth,
              ),
            ),
            ChangeNotifierProvider<LifestyleProvider>(
              create: (_) => LifestyleProvider(),
            ),
            ChangeNotifierProvider<LanguageProvider>(
              create: (_) => LanguageProvider(),
            ),
          ],
          child: MaterialApp(
            theme: AppTheme.light,
            locale: const Locale('vi'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const MainScreen(),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationDestination), findsNWidgets(4));
      expect(tester.takeException(), isNull);
    });
  });
}
