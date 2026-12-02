import 'package:calo_ai/l10n/l10n.dart';
import 'package:calo_ai/providers/app_provider.dart';
import 'package:calo_ai/providers/language_provider.dart';
import 'package:calo_ai/providers/lifestyle_provider.dart';
import 'package:calo_ai/screens/fasting_screen.dart';
import 'package:calo_ai/screens/history_screen.dart';
import 'package:calo_ai/screens/onboarding/onboarding_flow.dart';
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

class _TestTokenStore implements TokenStore {
  @override
  Future<void> delete(String key) async {}

  @override
  Future<String?> read(String key) async => null;

  @override
  Future<void> write(String key, String value) async {}
}

Widget _wrapWithProviders(
  Widget child, {
  AppProvider? appProvider,
  LifestyleProvider? lifestyleProvider,
}) {
  final api = ApiClient.forTesting(
    client: MockClient((_) async => http.Response('{}', 200)),
    tokenStore: _TestTokenStore(),
  );
  final auth = AuthService();
  return MultiProvider(
    providers: [
      Provider<ApiClient>.value(value: api),
      Provider<AuthService>.value(value: auth),
      Provider<RecipeService>(
        create: (_) => RecipeService(api: api),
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
      ChangeNotifierProvider<AppProvider>.value(
        value: appProvider ??
            AppProvider(
              storage: StorageService(),
              api: api,
              authService: auth,
            ),
      ),
      ChangeNotifierProvider<LifestyleProvider>.value(
        value: lifestyleProvider ?? LifestyleProvider(),
      ),
      ChangeNotifierProvider<LanguageProvider>.value(
        value: LanguageProvider(),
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
      home: child,
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Phase 1 Widget Tests', () {
    testWidgets(
        'TodayScreen renders without ParentDataWidget error, has SafeArea, and opens HistoryScreen',
        (tester) async {
      await tester.pumpWidget(_wrapWithProviders(const Scaffold(
        body: TodayScreen(),
      )));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byType(SafeArea), findsWidgets);

      final calendarIcon = find.byIcon(Icons.calendar_month_outlined);
      expect(calendarIcon, findsOneWidget);
      await tester.tap(calendarIcon);
      await tester.pumpAndSettle();

      expect(find.byType(HistoryScreen), findsOneWidget);
    });

    testWidgets(
        'FastingScreen has Scaffold/AppBar and selecting schedule does not start timer',
        (tester) async {
      final life = LifestyleProvider();
      await life.init();

      await tester.pumpWidget(_wrapWithProviders(
        const FastingScreen(),
        lifestyleProvider: life,
      ));
      await tester.pumpAndSettle();

      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.byType(AppBar), findsOneWidget);
      expect(life.fastStartedAt, isNull);

      await tester.ensureVisible(find.text('18:6'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('18:6'));
      await tester.pumpAndSettle();

      expect(life.fastGoalHours, 18);
      expect(life.fastStartedAt, isNull);
    });

    testWidgets(
        'OnboardingFlow slider step does not overflow on small screen (320x568)',
        (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(_wrapWithProviders(const OnboardingFlow()));
      await tester.pumpAndSettle();

      // Step 1: Goal + inline Pace (scroll on 320x568 small screen)
      final listScroll = find.descendant(
        of: find.byType(ListView),
        matching: find.byType(Scrollable),
      );
      await tester.scrollUntilVisible(
        find.text('Giảm cân'),
        120,
        scrollable: listScroll,
      );
      await tester.tap(find.text('Giảm cân'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Từ từ'),
        120,
        scrollable: listScroll,
      );
      await tester.tap(find.text('Từ từ'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Tiếp tục'));
      await tester.pumpAndSettle();

      // Step 2: Sex + Age slider (formerly had Spacer() overflow on small screens)
      await tester.scrollUntilVisible(
        find.text('Nam'),
        120,
        scrollable: listScroll,
      );
      await tester.tap(find.text('Nam'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.byType(Slider),
        120,
        scrollable: listScroll,
      );
      expect(find.byType(Slider), findsOneWidget);
      await tester.tap(find.text('Tiếp tục'));
      await tester.pumpAndSettle();

      // Step 3: Height + Weight sliders on small screen (320x568)
      expect(find.byType(Slider), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  });
}
