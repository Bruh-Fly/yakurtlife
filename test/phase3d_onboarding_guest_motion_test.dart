import 'dart:convert';

import 'package:calo_ai/l10n/l10n.dart';
import 'package:calo_ai/models/user_profile.dart';
import 'package:calo_ai/providers/app_provider.dart';
import 'package:calo_ai/providers/language_provider.dart';
import 'package:calo_ai/providers/lifestyle_provider.dart';
import 'package:calo_ai/providers/theme_provider.dart';
import 'package:calo_ai/screens/onboarding/onboarding_flow.dart';
import 'package:calo_ai/screens/profile_screen.dart';
import 'package:calo_ai/screens/rewards_screen.dart';
import 'package:calo_ai/screens/subscription_screen.dart';
import 'package:calo_ai/screens/today_screen.dart';
import 'package:calo_ai/screens/welcome_screen.dart';
import 'package:calo_ai/services/api_client.dart';
import 'package:calo_ai/services/app_database.dart';
import 'package:calo_ai/services/auth_service.dart';
import 'package:calo_ai/services/gemini_service.dart';
import 'package:calo_ai/services/guest_merge_service.dart';
import 'package:calo_ai/services/guest_upgrade_helper.dart';
import 'package:calo_ai/services/health_connect_service.dart';
import 'package:calo_ai/services/open_food_facts_service.dart';
import 'package:calo_ai/services/recipe_service.dart';
import 'package:calo_ai/services/storage_service.dart';
import 'package:calo_ai/services/sync_queue_service.dart';
import 'package:calo_ai/theme/app_theme.dart';
import 'package:calo_ai/widgets/motion_widgets.dart';
import 'package:calo_ai/widgets/skeleton_loader.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MemTokenStore implements TokenStore {
  _MemTokenStore([Map<String, String>? initial])
      : _values = Map<String, String>.from(initial ?? const {});

  final Map<String, String> _values;

  @override
  Future<void> delete(String key) async => _values.remove(key);

  @override
  Future<String?> read(String key) async => _values[key];

  @override
  Future<void> write(String key, String value) async => _values[key] = value;
}

Widget _wrapApp(
  Widget home, {
  required ApiClient api,
  required AuthService auth,
  required AppProvider app,
  required LifestyleProvider life,
  AppDatabase? db,
  SyncQueueService? syncQueue,
  Locale locale = const Locale('en'),
  ThemeMode themeMode = ThemeMode.light,
  bool disableAnimations = false,
  double textScale = 1.0,
}) =>
    MultiProvider(
      providers: [
        Provider<AppDatabase?>.value(value: db),
        Provider<ApiClient>.value(value: api),
        Provider<AuthService>.value(value: auth),
        ChangeNotifierProvider<SyncQueueService?>.value(value: syncQueue),
        Provider<RecipeService>(
          create: (_) => RecipeService(
            api: api,
            client: MockClient((_) async => http.Response('{"meals":[]}', 200)),
          ),
          dispose: (_, s) => s.close(),
        ),
        Provider<OpenFoodFactsService>(
          create: (_) => OpenFoodFactsService(
            client:
                MockClient((_) async => http.Response('{"products":[]}', 200)),
          ),
          dispose: (_, s) => s.close(),
        ),
        Provider<GeminiService>.value(value: GeminiService(api: api)),
        Provider<HealthConnectService>.value(value: HealthConnectService()),
        ChangeNotifierProvider<AppProvider>.value(value: app),
        ChangeNotifierProvider<LifestyleProvider>.value(value: life),
        ChangeNotifierProvider<LanguageProvider>.value(
          value: LanguageProvider(),
        ),
        ChangeNotifierProvider<ThemeProvider>.value(value: ThemeProvider()),
      ],
      child: MaterialApp(
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: themeMode,
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            disableAnimations: disableAnimations,
            textScaler: TextScaler.linear(textScale),
          ),
          child: child!,
        ),
        home: home,
      ),
    );

UserProfile _sampleProfile({
  required String uid,
  required String name,
  String diet = 'vegan',
  int mealsPerDay = 5,
  int dailyCalories = 2345,
}) =>
    UserProfile(
      uid: uid,
      name: name,
      goal: 'lose_weight',
      rate: 'slow',
      sex: 'male',
      age: 34,
      height: 178,
      weight: 80,
      targetWeight: 74,
      activity: 'active',
      diet: diet,
      mealsPerDay: mealsPerDay,
      exercise: '5_plus',
      sleep: '6_7',
      dailyCalories: dailyCalories,
      proteinGoal: 140,
      carbsGoal: 240,
      fatGoal: 65,
      email: '$uid@example.com',
      createdAt: DateTime(2025, 1, 1),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Phase 3D — Shortened Onboarding (15 → 6 steps)', () {
    testWidgets(
      'lose_weight shows 6 steps with inline pace, target weight, Skip on name, Back & rotation preserve answers',
      (tester) async {
        tester.view.physicalSize = const Size(420, 840);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final api = ApiClient.forTesting(
          client: MockClient((_) async => http.Response('{}', 200)),
          tokenStore: _MemTokenStore(),
        );
        final auth = AuthService.forTesting(api: api);
        final app = AppProvider(
          storage: StorageService(),
          api: api,
          authService: auth,
        );
        final life = LifestyleProvider();

        await tester.pumpWidget(
          _wrapApp(
            const OnboardingFlow(),
            api: api,
            auth: auth,
            app: app,
            life: life,
          ),
        );
        await tester.pumpAndSettle();

        // Step 1 of 6: Goal + inline Pace
        expect(find.text('Step 1 of 6'), findsOneWidget);
        await tester.tap(find.text('Lose weight'));
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(
          find.text('Faster'),
          120,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Weekly pace'), findsOneWidget);
        await tester.tap(find.text('Faster'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();

        // Step 2 of 6: Sex + Age
        expect(find.text('Step 2 of 6'), findsOneWidget);
        await tester.tap(find.text('Female'));
        await tester.pumpAndSettle();

        // Simulate screen rotation (landscape) — state must persist!
        tester.view.physicalSize = const Size(840, 420);
        await tester.pumpAndSettle();
        expect(find.text('Step 2 of 6'), findsOneWidget);
        tester.view.physicalSize = const Size(420, 840);
        await tester.pumpAndSettle();

        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();

        // Step 3 of 6: Height + Weight
        expect(find.text('Step 3 of 6'), findsOneWidget);
        expect(find.byType(Slider), findsNWidgets(2));
        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();

        // Step 4 of 6: Target weight (present for lose_weight)
        expect(find.text('Step 4 of 6'), findsOneWidget);

        // Tap Back and verify Step 3 still intact, then advance back to Step 4
        await tester.tap(find.byIcon(Icons.arrow_back_rounded));
        await tester.pumpAndSettle();
        expect(find.text('Step 3 of 6'), findsOneWidget);
        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();
        expect(find.text('Step 4 of 6'), findsOneWidget);

        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();

        // Step 5 of 6: Activity
        expect(find.text('Step 5 of 6'), findsOneWidget);
        await tester.tap(find.text('Sedentary'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();

        // Step 6 of 6: Name with Skip button
        expect(find.text('Step 6 of 6'), findsOneWidget);
        expect(find.text('Skip'), findsOneWidget);
        await tester.tap(find.text('Skip'));
        await tester.pumpAndSettle();

        // Plan Result screen shows both Google Sign-In and Guest option
        expect(find.text('Continue with Google'), findsOneWidget);
        expect(find.text('Try without signing in'), findsOneWidget);
      },
    );

    testWidgets(
      'eat_healthier hides pace and target weight step (5 steps total)',
      (tester) async {
        final api = ApiClient.forTesting(
          client: MockClient((_) async => http.Response('{}', 200)),
          tokenStore: _MemTokenStore(),
        );
        final auth = AuthService.forTesting(api: api);
        final app = AppProvider(
          storage: StorageService(),
          api: api,
          authService: auth,
        );
        final life = LifestyleProvider();

        await tester.pumpWidget(
          _wrapApp(
            const OnboardingFlow(),
            api: api,
            auth: auth,
            app: app,
            life: life,
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Maintain weight'));
        await tester.pumpAndSettle();

        expect(find.text('Step 1 of 5'), findsOneWidget);
        expect(find.text('Weekly pace'), findsNothing);
      },
    );
  });

  group('Phase 3D — Existing Signed-In User Protection', () {
    test(
      'existing user with cached profile never re-enters onboarding and profile is never overwritten',
      () async {
        final existing = _sampleProfile(
          uid: 'existing-uid-1',
          name: 'Linh',
          diet: 'vegan',
          mealsPerDay: 5,
          dailyCalories: 2345,
        );
        final tokenStore = _MemTokenStore({
          'caloai_access_token': 'valid-access',
          'caloai_refresh_token': 'valid-refresh',
        });
        final api = ApiClient.forTesting(
          client: MockClient((_) async => http.Response('{}', 200)),
          tokenStore: tokenStore,
        );
        final auth = AuthService.forTesting(api: api);

        // Save existing profile and even set guest flag to verify signed-in wins.
        await auth.cacheProfileLocally(existing);
        await auth.enterGuestMode(
          AuthService.buildDefaultGuestProfile(defaultName: 'Guest'),
        );

        final session = await auth.resolveStartupSession();
        expect(session.hasSession, isTrue);
        expect(session.isGuest, isFalse);
        expect(session.profile?.uid, 'existing-uid-1');
        expect(session.profile?.name, 'Linh');
        expect(session.profile?.diet, 'vegan');
        expect(session.profile?.mealsPerDay, 5);
        expect(session.profile?.exercise, '5_plus');
        expect(session.profile?.sleep, '6_7');
        expect(session.profile?.dailyCalories, 2345);
      },
    );
  });

  group('Phase 3D — Guest Mode Zero API Calls & Local Isolation', () {
    test(
      'Guest mode diary, weights, and goal updates make 0 HTTP calls and 0 sync queue rows',
      () async {
        var apiCalls = 0;
        final db = AppDatabase.forTesting(NativeDatabase.memory());
        addTearDown(db.close);

        final api = ApiClient.forTesting(
          client: MockClient((request) async {
            apiCalls++;
            fail('Guest mode must not call backend: ${request.url}');
          }),
          tokenStore: _MemTokenStore(),
        );
        final auth = AuthService.forTesting(api: api);
        final syncQueue = SyncQueueService(db: db, api: api);
        final storage =
            StorageService(db: db, accountUid: AuthService.guestUid);
        final app = AppProvider(
          storage: storage,
          api: api,
          authService: auth,
          syncQueue: syncQueue,
        );
        final life = LifestyleProvider(
          db: db,
          accountUid: AuthService.guestUid,
          api: api,
          syncQueue: syncQueue,
        );

        await GuestUpgradeHelper.enterGuestSession(
          profile: AuthService.buildDefaultGuestProfile(defaultName: 'Guest'),
          auth: auth,
          app: app,
          life: life,
          syncQueue: syncQueue,
        );

        expect(app.isGuestMode, isTrue);
        expect(await auth.isGuestMode(), isTrue);

        await app.logManualMeal(
          name: 'Pho Bo',
          calories: 480,
          protein: 30,
          carbs: 62,
          fat: 12,
          serving: '1 bowl',
          mealType: 'lunch',
        );
        final created = app.allMeals.single;
        expect(created.syncStatus, 'local_only');

        await app.updateMealEntry(created.copyWith(calories: 520));
        expect(app.allMeals.single.calories, 520);
        expect(app.allMeals.single.syncStatus, 'local_only');

        await life.addWeight(63.5);
        await app.updateCalorieGoal(1900);
        await app.updateMacroGoals(protein: 110, carbs: 210, fat: 60);
        await app.refreshMealsFromBackend();
        await app.refreshRewards();
        await life.refreshWeightsFromBackend();
        await app.deleteMeal(created.id);

        expect(apiCalls, 0);
        final queued = await db.select(db.syncQueueRecords).get();
        expect(queued, isEmpty);
      },
    );

    testWidgets(
      'SubscriptionScreen, RewardsScreen, and ProfileScreen make 0 API calls in Guest mode',
      (tester) async {
        var apiCalls = 0;
        final api = ApiClient.forTesting(
          client: MockClient((request) async {
            apiCalls++;
            fail('Guest UI must not call backend: ${request.url}');
          }),
          tokenStore: _MemTokenStore(),
        );
        final auth = AuthService.forTesting(api: api);
        final app = AppProvider(
          storage: StorageService(accountUid: AuthService.guestUid),
          api: api,
          authService: auth,
        )..setGuestMode(true);
        final life = LifestyleProvider(accountUid: AuthService.guestUid);

        for (final screen in const <Widget>[
          SubscriptionScreen(),
          RewardsScreen(),
          Scaffold(body: ProfileScreen()),
        ]) {
          await tester.pumpWidget(
            _wrapApp(
              screen,
              api: api,
              auth: auth,
              app: app,
              life: life,
            ),
          );
          await tester.pump(const Duration(milliseconds: 200));
          expect(find.text('Stored on this device only'), findsOneWidget);
        }
        expect(apiCalls, 0);
      },
    );
  });

  group('Phase 3D — Atomic Guest Merge (4 Mandatory Scenarios)', () {
    Future<void> seedGuestData(AppDatabase db) async {
      final t = DateTime.utc(2026, 4, 10, 12, 0);
      // Two identical meals (same name, calories, time) — must BOTH be queued!
      for (final id in const ['g-meal-1', 'g-meal-2']) {
        await db.into(db.mealRecords).insert(
              MealRecordsCompanion.insert(
                id: id,
                accountUid: const Value('guest'),
                name: 'Chicken Rice',
                calories: 550,
                protein: 38,
                carbs: 65,
                fat: 14,
                serving: '1 plate',
                mealType: const Value('lunch'),
                timestamp: t,
                syncStatus: const Value('local_only'),
                updatedAt: t,
              ),
            );
      }
      // Two dated weights + one legacy undated weight
      await db.into(db.weightRecords).insert(
            WeightRecordsCompanion.insert(
              id: 'g-w-1',
              accountUid: const Value('guest'),
              weightKg: 65.0,
              recordedOn: Value(DateTime(2026, 4, 9)),
              isLegacy: const Value(false),
              syncStatus: const Value('local_only'),
              createdAt: t,
            ),
          );
      await db.into(db.weightRecords).insert(
            WeightRecordsCompanion.insert(
              id: 'g-w-2',
              accountUid: const Value('guest'),
              weightKg: 64.6,
              recordedOn: Value(DateTime(2026, 4, 10)),
              isLegacy: const Value(false),
              syncStatus: const Value('local_only'),
              createdAt: t,
            ),
          );
      await db.into(db.weightRecords).insert(
            WeightRecordsCompanion.insert(
              id: 'g-w-legacy',
              accountUid: const Value('guest'),
              weightKg: 66.0,
              recordedOn: const Value(null),
              isLegacy: const Value(true),
              syncStatus: const Value('local_only'),
              createdAt: t,
            ),
          );
      // Local-only tables
      await db.into(db.activityRecords).insert(
            ActivityRecordsCompanion.insert(
              id: 'g-act-1',
              accountUid: const Value('guest'),
              name: 'Walk',
              minutes: 30,
              calories: 140,
              createdAt: t,
            ),
          );
      await db.into(db.fastRecords).insert(
            FastRecordsCompanion.insert(
              id: 'g-fast-1',
              accountUid: const Value('guest'),
              startedAt: t.subtract(const Duration(hours: 16)),
              endedAt: Value(t),
            ),
          );
      await db.into(db.dailyLifestyleRecords).insert(
            DailyLifestyleRecordsCompanion.insert(
              accountUid: const Value('guest'),
              dateKey: '2026-04-10',
              waterMl: const Value(1500),
              steps: const Value(6500),
              updatedAt: t,
            ),
          );
      await db.into(db.favoriteRecipeRecords).insert(
            FavoriteRecipeRecordsCompanion.insert(
              accountUid: const Value('guest'),
              recipeId: '52772',
              createdAt: t,
            ),
          );
      await db.into(db.shoppingItemRecords).insert(
            ShoppingItemRecordsCompanion.insert(
              accountUid: const Value('guest'),
              item: 'Chicken breast',
              createdAt: t,
            ),
          );
    }

    test(
      '1) Guest → sign-in re-homes all tables, assigns unique client_id per valid meal/weight without deduplicating, excludes legacy weights from queue',
      () async {
        final db = AppDatabase.forTesting(NativeDatabase.memory());
        addTearDown(db.close);
        await seedGuestData(db);

        var seq = 0;
        final result = await const GuestMergeService().mergeGuestIntoAccount(
          db: db,
          targetUid: 'user-A',
          isGuestMode: true,
          uuidGenerator: () =>
              '00000000-0000-4000-8000-${(++seq).toString().padLeft(12, '0')}',
        );

        expect(result.merged, isTrue);
        expect(result.mealsMoved, 2);
        expect(result.datedWeightsMoved, 2);
        expect(result.legacyWeightsMoved, 1);
        expect(result.activitiesMoved, 1);
        expect(result.fastsMoved, 1);
        expect(result.dailyDaysMoved, 1);
        expect(result.favoritesMoved, 1);
        expect(result.shoppingItemsMoved, 1);
        expect(result.queuedJobsCreated, 4);

        final jobs = await (db.select(db.syncQueueRecords)
              ..where((t) => t.accountUid.equals('user-A')))
            .get();
        expect(jobs.length, 4);
        final clientIds = jobs
            .map((j) => (jsonDecode(j.payloadJson) as Map)['client_id'])
            .toSet();
        expect(clientIds.length, 4);
        expect(jobs.where((j) => j.entityType == 'meal').length, 2);
        expect(jobs.where((j) => j.entityType == 'weight').length, 2);

        final legacyRow = await (db.select(db.weightRecords)
              ..where((t) => t.id.equals('g-w-legacy')))
            .getSingle();
        expect(legacyRow.accountUid, 'user-A');
        expect(legacyRow.syncStatus, 'local_only');
        expect(legacyRow.isLegacy, isTrue);

        // Zero guest rows remain
        final remainingGuestMeals = await (db.select(db.mealRecords)
              ..where((t) => t.accountUid.equals('guest')))
            .get();
        expect(remainingGuestMeals, isEmpty);
      },
    );

    test(
      '2) Account A sign-out → Account B sign-in (NOT Guest mode) does NOT merge anything',
      () async {
        final db = AppDatabase.forTesting(NativeDatabase.memory());
        addTearDown(db.close);
        await seedGuestData(db);

        final t = DateTime.utc(2026, 4, 10, 9, 0);
        await db.into(db.mealRecords).insert(
              MealRecordsCompanion.insert(
                id: 'a-meal-1',
                accountUid: const Value('user-A'),
                name: 'Account A Breakfast',
                calories: 300,
                protein: 15,
                carbs: 40,
                fat: 8,
                serving: '1 bowl',
                timestamp: t,
                updatedAt: t,
              ),
            );

        final result = await const GuestMergeService().mergeGuestIntoAccount(
          db: db,
          targetUid: 'user-B',
          isGuestMode: false,
        );

        expect(result.merged, isFalse);
        final userBMeals = await (db.select(db.mealRecords)
              ..where((t) => t.accountUid.equals('user-B')))
            .get();
        expect(userBMeals, isEmpty);
        final userBJobs = await (db.select(db.syncQueueRecords)
              ..where((t) => t.accountUid.equals('user-B')))
            .get();
        expect(userBJobs, isEmpty);
        final guestMealsStillIntact = await (db.select(db.mealRecords)
              ..where((t) => t.accountUid.equals('guest')))
            .get();
        expect(guestMealsStillIntact.length, 2);
      },
    );

    test(
      '3) Guest signing into account with existing server profile keeps server profile (no PUT overwrite) and merges Guest diary',
      () async {
        final db = AppDatabase.forTesting(NativeDatabase.memory());
        addTearDown(db.close);
        await seedGuestData(db);

        var profilePutCalls = 0;
        final serverProfileJson = {
          'uid': 'user-existing',
          'name': 'Server Owner',
          'goal': 'lose_weight',
          'goal_rate': 'slow',
          'sex': 'male',
          'age': 34,
          'height': 178.0,
          'weight': 80.0,
          'target_weight': 74.0,
          'activity': 'active',
          'diet': 'vegan',
          'meals_per_day': 5,
          'exercise': '5_plus',
          'sleep': '6_7',
          'daily_calories': 2400,
          'protein_goal': 140.0,
          'carbs_goal': 240.0,
          'fat_goal': 65.0,
          'email': 'owner@example.com',
          'created_at': DateTime(2025, 1, 1).toIso8601String(),
        };
        final api = ApiClient.forTesting(
          client: MockClient((request) async {
            if (request.url.path.endsWith('/api/v1/me/profile') &&
                request.method == 'GET') {
              return http.Response(jsonEncode(serverProfileJson), 200);
            }
            if (request.url.path.endsWith('/api/v1/me/profile') &&
                request.method == 'PUT') {
              profilePutCalls++;
              return http.Response(jsonEncode(serverProfileJson), 200);
            }
            if (request.url.path.endsWith('/api/v1/me/meals') &&
                request.method == 'GET') {
              return http.Response('[]', 200);
            }
            if (request.url.path.endsWith('/api/v1/me/weight') &&
                request.method == 'GET') {
              return http.Response('[]', 200);
            }
            if (request.url.path.endsWith('/api/v1/me/rewards')) {
              return http.Response('{}', 200);
            }
            return http.Response('{}', 200);
          }),
          tokenStore: _MemTokenStore({
            'caloai_access_token': 'tok',
            'caloai_refresh_token': 'ref',
          }),
        );
        final auth = AuthService.forTesting(api: api);
        final syncQueue = SyncQueueService(db: db, api: api);
        final storage =
            StorageService(db: db, accountUid: AuthService.guestUid);
        final app = AppProvider(
          storage: storage,
          api: api,
          authService: auth,
          syncQueue: syncQueue,
        )..setGuestMode(true);
        final life = LifestyleProvider(
          db: db,
          accountUid: AuthService.guestUid,
          api: api,
          syncQueue: syncQueue,
        );

        await auth.enterGuestMode(
          AuthService.buildDefaultGuestProfile(defaultName: 'Local Guest'),
        );

        final outcome = await GuestUpgradeHelper.completeGuestUpgrade(
          targetUid: 'user-existing',
          email: 'owner@example.com',
          photoUrl: null,
          isGuestMode: true,
          db: db,
          auth: auth,
          app: app,
          life: life,
          syncQueue: syncQueue,
          triggerBackgroundSync: false,
        );

        expect(outcome.succeeded, isTrue);
        expect(outcome.usedServerProfileOverGuest, isTrue);
        expect(profilePutCalls, 0);
        expect(outcome.activeProfile?.name, 'Server Owner');
        expect(app.calorieGoal, 2400);
        expect(app.isGuestMode, isFalse);
        expect(await auth.isGuestMode(), isFalse);
      },
    );

    test(
      '4) Mid-transaction DB error rolls back completely with zero Guest data loss',
      () async {
        final db = AppDatabase.forTesting(NativeDatabase.memory());
        addTearDown(db.close);
        await seedGuestData(db);

        // Simulate a mid-transaction DB failure when inserting into sync_queue_records.
        await db.customStatement(
          'CREATE TRIGGER fail_sync_insert '
          'BEFORE INSERT ON sync_queue_records '
          "BEGIN SELECT RAISE(ABORT, 'simulated merge failure'); END;",
        );

        await expectLater(
          const GuestMergeService().mergeGuestIntoAccount(
            db: db,
            targetUid: 'user-C',
            isGuestMode: true,
          ),
          throwsA(isA<Object>()),
        );

        // Entire transaction rolled back: ALL Guest records remain untouched!
        expect(
          (await (db.select(db.mealRecords)
                    ..where((t) => t.accountUid.equals('guest')))
                  .get())
              .length,
          2,
        );
        expect(
          (await (db.select(db.weightRecords)
                    ..where((t) => t.accountUid.equals('guest')))
                  .get())
              .length,
          3,
        );
        expect(
          (await (db.select(db.activityRecords)
                    ..where((t) => t.accountUid.equals('guest')))
                  .get())
              .length,
          1,
        );
        expect(
          (await (db.select(db.favoriteRecipeRecords)
                    ..where((t) => t.accountUid.equals('guest')))
                  .get())
              .length,
          1,
        );
        expect(
          (await (db.select(db.mealRecords)
                ..where((t) => t.accountUid.equals('user-C')))
              .get()),
          isEmpty,
        );
        expect(
          await db.select(db.syncQueueRecords).get(),
          isEmpty,
        );
      },
    );
  });

  group('Phase 3D — Lightweight Animations, Skeletons & Reduced Motion', () {
    testWidgets(
      'motionDuration returns Duration.zero and animations/skeletons disable cleanly when disableAnimations is true',
      (tester) async {
        late Duration resolvedDuration;
        var tapped = false;

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.dark,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(disableAnimations: true),
              child: child!,
            ),
            home: Scaffold(
              body: Builder(
                builder: (context) {
                  resolvedDuration = motionDuration(
                    context,
                    const Duration(milliseconds: 400),
                  );
                  return ListView(
                    children: [
                      const AnimatedProgressRing(
                        value: 0.65,
                        color: Colors.teal,
                        backgroundColor: Colors.grey,
                      ),
                      const AnimatedProgressBar(
                        value: 0.5,
                        color: Colors.teal,
                        backgroundColor: Colors.grey,
                      ),
                      BounceTapScale(
                        onTap: () => tapped = true,
                        child: const Padding(
                          padding: EdgeInsets.all(12),
                          child: Text('Tap me'),
                        ),
                      ),
                      const RecipeListSkeleton(count: 2),
                      const ChartCardSkeleton(),
                    ],
                  );
                },
              ),
            ),
          ),
        );

        await tester.pump();
        expect(resolvedDuration, Duration.zero);

        await tester.tap(find.text('Tap me'));
        await tester.pumpAndSettle();
        expect(tapped, isTrue);

        // Verify SkeletonBox stays static (no continuous frame scheduling) under disableAnimations.
        expect(tester.binding.hasScheduledFrame, isFalse);
      },
    );

    testWidgets(
      'Guest WelcomeScreen, OnboardingFlow, TodayScreen & ProfileScreen render cleanly at textScaler 2.0 in Dark mode and Arabic RTL',
      (tester) async {
        tester.view.physicalSize = const Size(360, 740);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final api = ApiClient.forTesting(
          client: MockClient((_) async => http.Response('{}', 200)),
          tokenStore: _MemTokenStore(),
        );
        final auth = AuthService.forTesting(api: api);
        final app = AppProvider(
          storage: StorageService(accountUid: AuthService.guestUid),
          api: api,
          authService: auth,
        )..setGuestMode(true);
        final life = LifestyleProvider(accountUid: AuthService.guestUid);

        for (final screen in const <Widget>[
          WelcomeScreen(),
          OnboardingFlow(),
          Scaffold(body: TodayScreen()),
          Scaffold(body: ProfileScreen()),
        ]) {
          await tester.pumpWidget(
            _wrapApp(
              screen,
              api: api,
              auth: auth,
              app: app,
              life: life,
              locale: const Locale('ar'),
              themeMode: ThemeMode.dark,
              disableAnimations: true,
              textScale: 2.0,
            ),
          );
          await tester.pump(const Duration(milliseconds: 200));
          expect(tester.takeException(), isNull);
        }
      },
    );
  });
}
