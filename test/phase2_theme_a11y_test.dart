import 'dart:math' as math;

import 'package:calo_ai/l10n/l10n.dart';
import 'package:calo_ai/main.dart';
import 'package:calo_ai/providers/app_provider.dart';
import 'package:calo_ai/providers/language_provider.dart';
import 'package:calo_ai/providers/lifestyle_provider.dart';
import 'package:calo_ai/providers/theme_provider.dart';
import 'package:calo_ai/screens/day_summary_screen.dart';
import 'package:calo_ai/screens/fasting_screen.dart';
import 'package:calo_ai/screens/history_screen.dart';
import 'package:calo_ai/screens/main_screen.dart';
import 'package:calo_ai/screens/onboarding/onboarding_flow.dart';
import 'package:calo_ai/screens/rewards_screen.dart';
import 'package:calo_ai/screens/settings/settings_preferences_section.dart';
import 'package:calo_ai/screens/settings_screen.dart';
import 'package:calo_ai/screens/today_screen.dart';
import 'package:calo_ai/screens/track_food_screen.dart';
import 'package:calo_ai/screens/welcome_screen.dart';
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

double _contrastRatio(Color foreground, Color background) {
  final l1 = foreground.computeLuminance();
  final l2 = background.computeLuminance();
  final lighter = math.max(l1, l2);
  final darker = math.min(l1, l2);
  return (lighter + 0.05) / (darker + 0.05);
}

ApiClient _mockApi() => ApiClient.forTesting(
      client: MockClient((_) async => http.Response('{}', 200)),
      tokenStore: _MemStore(),
    );

Widget _harness({
  required Widget child,
  required AppProvider app,
  required LifestyleProvider life,
  required LanguageProvider lang,
  required ThemeProvider theme,
  required ApiClient api,
  ThemeMode mode = ThemeMode.light,
  Locale locale = const Locale('vi'),
  double textScale = 1.0,
}) =>
    MultiProvider(
      providers: [
        Provider<ApiClient>.value(value: api),
        Provider<AuthService>(create: (_) => AuthService()),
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
        Provider<HealthConnectService>(create: (_) => HealthConnectService()),
        ChangeNotifierProvider.value(value: app),
        ChangeNotifierProvider.value(value: life),
        ChangeNotifierProvider.value(value: lang),
        ChangeNotifierProvider.value(value: theme),
      ],
      child: MaterialApp(
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: mode,
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        builder: (context, widget) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(textScale),
          ),
          child: widget!,
        ),
        home: child,
      ),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('ThemeProvider persistence & defaults', () {
    test('defaults to ThemeMode.system and persists light/dark changes',
        () async {
      final provider = ThemeProvider();
      await provider.init();
      expect(provider.mode, ThemeMode.system);

      await provider.setMode(ThemeMode.dark);
      expect(provider.mode, ThemeMode.dark);

      final reloaded = ThemeProvider();
      await reloaded.init();
      expect(reloaded.mode, ThemeMode.dark);

      await reloaded.setMode(ThemeMode.light);
      final reloadedLight = ThemeProvider();
      await reloadedLight.init();
      expect(reloadedLight.mode, ThemeMode.light);
    });
  });

  group('AppTheme Inter font, brand, touch targets & contrast', () {
    test('uses Inter font family and YakurtLife #00A987 light brand', () {
      expect(AppTheme.light.textTheme.bodyMedium?.fontFamily, 'Inter');
      expect(AppTheme.dark.textTheme.bodyMedium?.fontFamily, 'Inter');
      expect(AppTheme.lightPalette.brand, const Color(0xFF00A987));

      final minSize = AppTheme.light.iconButtonTheme.style?.minimumSize
          ?.resolve(<WidgetState>{});
      expect(minSize, isNotNull);
      expect(minSize!.width, greaterThanOrEqualTo(48));
      expect(minSize.height, greaterThanOrEqualTo(48));
    });

    test('Light and Dark palettes meet WCAG AA contrast ratios', () {
      for (final palette in [AppTheme.lightPalette, AppTheme.darkPalette]) {
        expect(
          _contrastRatio(palette.textPrimary, palette.surface),
          greaterThanOrEqualTo(7.0),
        );
        expect(
          _contrastRatio(palette.textPrimary, palette.background),
          greaterThanOrEqualTo(7.0),
        );
        expect(
          _contrastRatio(palette.textSecondary, palette.surface),
          greaterThanOrEqualTo(4.5),
        );
        expect(
          _contrastRatio(palette.streakInk, palette.streakSurfaceStart),
          greaterThanOrEqualTo(4.5),
        );
      }
      expect(
        _contrastRatio(
          AppTheme.darkPalette.onBrand,
          AppTheme.darkPalette.brand,
        ),
        greaterThanOrEqualTo(4.5),
      );
    });
  });

  group('Settings Appearance & YakurtLifeApp textScaler', () {
    testWidgets('SettingsAppearanceSection switches ThemeMode', (tester) async {
      final api = _mockApi();
      final app = AppProvider(storage: StorageService(), api: api);
      final life = LifestyleProvider();
      final lang = LanguageProvider();
      final theme = ThemeProvider();

      await tester.pumpWidget(
        _harness(
          api: api,
          app: app,
          life: life,
          lang: lang,
          theme: theme,
          locale: const Locale('en'),
          child: const Scaffold(body: SettingsAppearanceSection()),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();
      expect(theme.mode, ThemeMode.dark);

      await tester.tap(find.text('Light'));
      await tester.pumpAndSettle();
      expect(theme.mode, ThemeMode.light);
    });

    testWidgets('YakurtLifeApp allows text scale up to 2.0 without 1.25 clamp',
        (tester) async {
      final api = _mockApi();
      final app = AppProvider(storage: StorageService(), api: api);
      final life = LifestyleProvider();
      final lang = LanguageProvider();
      final theme = ThemeProvider();

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(1.8)),
          child: MultiProvider(
            providers: [
              Provider<ApiClient>.value(value: api),
              Provider<AuthService>(create: (_) => AuthService()),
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
              Provider<HealthConnectService>(
                create: (_) => HealthConnectService(),
              ),
              ChangeNotifierProvider.value(value: app),
              ChangeNotifierProvider.value(value: life),
              ChangeNotifierProvider.value(value: lang),
              ChangeNotifierProvider.value(value: theme),
            ],
            child: const YakurtLifeApp(skipOnboarding: false),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 200));
      final welcomeContext = tester.element(find.byType(WelcomeScreen));
      final observedScale = MediaQuery.textScalerOf(welcomeContext).scale(1.0);
      expect(observedScale, closeTo(1.8, 0.01));
    });
  });

  group('Font scale 1.0 / 1.5 / 2.0 & Dark mode overflow checks', () {
    Future<void> pumpAndVerifyScreen(
      WidgetTester tester,
      Widget screen, {
      required ThemeMode mode,
      required Locale locale,
      required double scale,
      Size size = const Size(360, 740),
    }) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final api = _mockApi();
      final storage = StorageService();
      final app = AppProvider(storage: storage, api: api);
      final life = LifestyleProvider();
      final lang = LanguageProvider();
      final theme = ThemeProvider();

      final errors = <FlutterErrorDetails>[];
      final oldHandler = FlutterError.onError;
      FlutterError.onError = errors.add;
      try {
        await tester.pumpWidget(
          _harness(
            api: api,
            app: app,
            life: life,
            lang: lang,
            theme: theme,
            mode: mode,
            locale: locale,
            textScale: scale,
            child: screen,
          ),
        );
        await tester.pump(const Duration(milliseconds: 250));
        await tester.pump(const Duration(milliseconds: 250));
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump();
      } finally {
        FlutterError.onError = oldHandler;
      }

      expect(
        errors,
        isEmpty,
        reason:
            'Unexpected layout/runtime error for ${screen.runtimeType} ($mode, $locale, scale=$scale): '
            '${errors.map((e) => e.exceptionAsString()).join('\n')}',
      );
    }

    for (final scale in [1.0, 1.5, 2.0]) {
      testWidgets('TodayScreen clean at scale $scale in Dark mode',
          (tester) async {
        await pumpAndVerifyScreen(
          tester,
          const Scaffold(body: TodayScreen()),
          mode: ThemeMode.dark,
          locale: const Locale('vi'),
          scale: scale,
        );
      });

      testWidgets('MainScreen NavigationBar clean at scale $scale (ar RTL)',
          (tester) async {
        await pumpAndVerifyScreen(
          tester,
          const MainScreen(),
          mode: ThemeMode.dark,
          locale: const Locale('ar'),
          scale: scale,
        );
      });

      testWidgets('WelcomeScreen clean at scale $scale in Dark mode',
          (tester) async {
        await pumpAndVerifyScreen(
          tester,
          const WelcomeScreen(),
          mode: ThemeMode.dark,
          locale: const Locale('en'),
          scale: scale,
        );
      });

      testWidgets('OnboardingFlow clean at scale $scale in Dark mode',
          (tester) async {
        await pumpAndVerifyScreen(
          tester,
          const OnboardingFlow(),
          mode: ThemeMode.dark,
          locale: const Locale('vi'),
          scale: scale,
        );
      });

      testWidgets('RewardsScreen clean at scale $scale in Dark mode',
          (tester) async {
        await pumpAndVerifyScreen(
          tester,
          const RewardsScreen(),
          mode: ThemeMode.dark,
          locale: const Locale('vi'),
          scale: scale,
        );
      });

      testWidgets('SettingsScreen clean at scale $scale in Dark mode',
          (tester) async {
        await pumpAndVerifyScreen(
          tester,
          const SettingsScreen(),
          mode: ThemeMode.dark,
          locale: const Locale('en'),
          scale: scale,
        );
      });

      testWidgets('FastingScreen clean at scale $scale in Dark mode',
          (tester) async {
        await pumpAndVerifyScreen(
          tester,
          const Scaffold(body: FastingScreen()),
          mode: ThemeMode.dark,
          locale: const Locale('vi'),
          scale: scale,
        );
      });

      testWidgets('HistoryScreen clean at scale $scale in Dark mode',
          (tester) async {
        await pumpAndVerifyScreen(
          tester,
          const HistoryScreen(),
          mode: ThemeMode.dark,
          locale: const Locale('ar'),
          scale: scale,
        );
      });

      testWidgets('DaySummaryScreen clean at scale $scale in Dark mode',
          (tester) async {
        await pumpAndVerifyScreen(
          tester,
          DaySummaryScreen(date: DateTime.now()),
          mode: ThemeMode.dark,
          locale: const Locale('vi'),
          scale: scale,
        );
      });

      testWidgets('TrackFoodScreen clean at scale $scale in Dark mode',
          (tester) async {
        await pumpAndVerifyScreen(
          tester,
          const TrackFoodScreen(mealType: 'Breakfast'),
          mode: ThemeMode.dark,
          locale: const Locale('en'),
          scale: scale,
        );
      });
    }
  });

  group('Accessibility Semantics & touch targets', () {
    testWidgets('TodayScreen exposes Semantics for calorie ring and macros',
        (tester) async {
      final handle = tester.ensureSemantics();

      final api = _mockApi();
      final app = AppProvider(storage: StorageService(), api: api);
      final life = LifestyleProvider();
      final lang = LanguageProvider();
      final theme = ThemeProvider();

      await tester.pumpWidget(
        _harness(
          api: api,
          app: app,
          life: life,
          lang: lang,
          theme: theme,
          locale: const Locale('en'),
          child: const Scaffold(body: TodayScreen()),
        ),
      );
      await tester.pump(const Duration(milliseconds: 250));

      expect(
        find.bySemanticsLabel(RegExp('Remaining:.*kcal')),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(RegExp('Carbs:.*g')),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(RegExp('Protein:.*g')),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(RegExp('Fat:.*g')),
        findsOneWidget,
      );
      handle.dispose();
    });
  });
}
