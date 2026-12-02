import 'package:calo_ai/l10n/l10n.dart';
import 'package:calo_ai/models/meal_entry.dart';
import 'package:calo_ai/models/recipe.dart';
import 'package:calo_ai/providers/app_provider.dart';
import 'package:calo_ai/providers/language_provider.dart';
import 'package:calo_ai/providers/lifestyle_provider.dart';
import 'package:calo_ai/providers/theme_provider.dart';
import 'package:calo_ai/screens/main_screen.dart';
import 'package:calo_ai/screens/pro_screen.dart';
import 'package:calo_ai/screens/profile_screen.dart';
import 'package:calo_ai/screens/recipes/recipe_catalog_view.dart';
import 'package:calo_ai/screens/recipes_screen.dart';
import 'package:calo_ai/screens/settings/settings_detail_screen.dart';
import 'package:calo_ai/screens/today_screen.dart';
import 'package:calo_ai/services/api_client.dart';
import 'package:calo_ai/services/auth_service.dart';
import 'package:calo_ai/services/gemini_service.dart';
import 'package:calo_ai/services/health_connect_service.dart';
import 'package:calo_ai/services/open_food_facts_service.dart';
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

class _MemStore implements TokenStore {
  @override
  Future<void> delete(String key) async {}

  @override
  Future<String?> read(String key) async => null;

  @override
  Future<void> write(String key, String value) async {}
}

class _CountingRecipeService extends RecipeService {
  _CountingRecipeService({required super.api, required super.client});
  int areasCalls = 0;

  @override
  Future<List<String>> areas({bool forceRefresh = false}) async {
    areasCalls++;
    return const ['Vietnamese', 'Japanese'];
  }
}

Widget _wrap({
  required Widget child,
  RecipeService? recipeService,
  AppProvider? appProvider,
}) {
  final api = ApiClient.forTesting(
    client: MockClient((_) async => http.Response('{}', 200)),
    tokenStore: _MemStore(),
  );
  final recipes = recipeService ??
      RecipeService(
        api: api,
        client: MockClient((_) async => http.Response('{"meals":[]}', 200)),
      );
  return MultiProvider(
    providers: [
      Provider<ApiClient>.value(value: api),
      Provider<AuthService>(create: (_) => AuthService()),
      Provider<RecipeService>.value(value: recipes),
      Provider<OpenFoodFactsService>(
        create: (_) => OpenFoodFactsService(
          client:
              MockClient((_) async => http.Response('{"products":[]}', 200)),
        ),
        dispose: (_, s) => s.close(),
      ),
      Provider<GeminiService>.value(value: GeminiService(api: api)),
      Provider<HealthConnectService>(create: (_) => HealthConnectService()),
      ChangeNotifierProvider<AppProvider>(
        create: (_) =>
            appProvider ?? AppProvider(storage: StorageService(), api: api),
      ),
      ChangeNotifierProvider<LifestyleProvider>(
        create: (_) => LifestyleProvider(),
      ),
      ChangeNotifierProvider<LanguageProvider>(
        create: (_) => LanguageProvider(),
      ),
      ChangeNotifierProvider<ThemeProvider>(
        create: (_) => ThemeProvider(),
      ),
    ],
    child: MaterialApp(
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      locale: const Locale('en'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: child,
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('MainScreen lazily instantiates secondary tabs on first tap',
      (tester) async {
    await tester.pumpWidget(_wrap(child: const MainScreen()));
    await tester.pump(const Duration(milliseconds: 100));

    // Only Today tab is mounted initially; secondary tabs remain unmounted.
    expect(find.byType(TodayScreen), findsOneWidget);
    expect(find.byType(RecipesScreen), findsNothing);
    expect(find.byType(ProfileScreen), findsNothing);
    expect(find.byType(ProScreen), findsNothing);

    // Tapping Recipes mounts RecipesScreen lazily while keeping Profile/Pro unmounted.
    await tester.tap(find.text('Recipes'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(RecipesScreen), findsOneWidget);
    expect(find.byType(ProfileScreen), findsNothing);
    expect(find.byType(ProScreen), findsNothing);
  });

  testWidgets('TodayScreen supports pull-to-refresh via RefreshIndicator',
      (tester) async {
    await tester.pumpWidget(_wrap(child: const Scaffold(body: TodayScreen())));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(RefreshIndicator), findsOneWidget);
  });

  testWidgets('RecipeCatalogView uses SliverList.builder for recipe tiles',
      (tester) async {
    final search = TextEditingController();
    addTearDown(search.dispose);
    final life = LifestyleProvider();
    final recipes = [
      for (var i = 0; i < 20; i++)
        Recipe(
          id: 'r-$i',
          name: 'Recipe $i',
          category: 'Chicken',
          area: 'Vietnamese',
          instructions: '',
          thumbnail: '',
          ingredients: const [],
          tags: const [],
        ),
    ];

    await tester.pumpWidget(
      _wrap(
        child: Scaffold(
          body: RecipeCatalogView(
            searchController: search,
            area: 'Vietnamese',
            error: '',
            loading: false,
            favorites: false,
            hasActiveFilters: false,
            generatingFromPhoto: false,
            shown: recipes,
            life: life,
            onRefresh: () async {},
            onOpenFilters: () {},
            onOpenShopping: () {},
            onSearchChanged: (_) {},
            onGenerateFromPhoto: () {},
            onSelectDiscover: () {},
            onSelectFavorites: () {},
            onSelectCategory: (_) {},
            onRetry: () {},
            onOpenRecipe: (_) {},
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    final sliverLists = tester.widgetList<SliverList>(find.byType(SliverList));
    expect(
      sliverLists.any(
        (sliver) => sliver.delegate is SliverChildBuilderDelegate,
      ),
      isTrue,
    );
  });

  testWidgets(
      'SettingsDetailScreen skips recipe areas fetch for non-country sections',
      (tester) async {
    final api = ApiClient.forTesting(
      client: MockClient((_) async => http.Response('{}', 200)),
      tokenStore: _MemStore(),
    );
    final recipes = _CountingRecipeService(
      api: api,
      client: MockClient((_) async => http.Response('{"meals":[]}', 200)),
    );
    addTearDown(recipes.close);

    await tester.pumpWidget(
      _wrap(
        recipeService: recipes,
        child: const SettingsDetailScreen(section: 'Appearance'),
      ),
    );
    await tester.pumpAndSettle();

    expect(recipes.areasCalls, 0);
    expect(find.text('System default'), findsOneWidget);
  });

  test('AppProvider memoizes todayMeals and invalidates on mutation', () async {
    final api = ApiClient.forTesting(
      client: MockClient(
        (_) async => http.Response('{"id":"m1","item_ids":["i1"]}', 201),
      ),
      tokenStore: _MemStore(),
    );
    final storage = StorageService();
    final now = DateTime.now();
    await storage.replaceMeals([
      MealEntry(
        id: 'local-1',
        name: 'Pho',
        calories: 450,
        protein: 28,
        carbs: 55,
        fat: 12,
        serving: '1 bowl',
        timestamp: now,
        mealType: 'breakfast',
      ),
    ]);
    final provider = AppProvider(storage: storage, api: api);
    await provider.init();

    final firstList = provider.todayMeals;
    final secondList = provider.todayMeals;
    expect(identical(firstList, secondList), isTrue);
    expect(provider.todayCalories, 450);

    await provider.logManualMeal(
      name: 'Egg',
      calories: 150,
      protein: 12,
      carbs: 1,
      fat: 10,
      serving: '2 eggs',
      mealType: 'breakfast',
    );
    final updatedList = provider.todayMeals;
    expect(identical(firstList, updatedList), isFalse);
    expect(provider.todayCalories, 600);
    expect(provider.todayProtein, closeTo(40, 0.01));
  });
}
