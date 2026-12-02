import 'dart:convert';
import 'dart:io';

import 'package:calo_ai/l10n/l10n.dart';
import 'package:calo_ai/providers/app_provider.dart';
import 'package:calo_ai/providers/language_provider.dart';
import 'package:calo_ai/providers/lifestyle_provider.dart';
import 'package:calo_ai/screens/onboarding/onboarding_flow.dart';
import 'package:calo_ai/screens/rewards_screen.dart';
import 'package:calo_ai/screens/today_screen.dart';
import 'package:calo_ai/screens/welcome_screen.dart';
import 'package:calo_ai/services/api_client.dart';
import 'package:calo_ai/services/api_exception.dart';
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

Widget _localizedApp(Locale locale, Widget home) {
  final api = ApiClient.forTesting(
    client: MockClient((_) async => http.Response('{}', 200)),
    tokenStore: _MemStore(),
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
      darkTheme: AppTheme.dark,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: home,
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('ARB completeness across all 7 locales', () {
    const locales = ['en', 'vi', 'es', 'fr', 'zh', 'hi', 'ar'];

    test(
        'every locale has identical keys, non-empty values, and matching placeholders',
        () {
      final templateFile = File('lib/l10n/app_en.arb');
      expect(templateFile.existsSync(), isTrue);
      final templateMap =
          jsonDecode(templateFile.readAsStringSync()) as Map<String, dynamic>;
      final templateKeys =
          templateMap.keys.where((k) => !k.startsWith('@')).toSet();
      expect(templateKeys.length, greaterThan(300));

      final placeholderRe = RegExp(r'\{(\w+)\}');

      for (final loc in locales) {
        final file = File('lib/l10n/app_$loc.arb');
        expect(file.existsSync(), isTrue, reason: 'Missing app_$loc.arb');
        final map = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
        expect(map['@@locale'], loc);
        final keys = map.keys.where((k) => !k.startsWith('@')).toSet();

        final missing = templateKeys.difference(keys);
        final extra = keys.difference(templateKeys);
        expect(missing, isEmpty, reason: '$loc missing keys: $missing');
        expect(extra, isEmpty, reason: '$loc extra keys: $extra');

        for (final key in templateKeys) {
          final value = map[key];
          expect(value, isA<String>(), reason: '$loc.$key must be String');
          expect(
            (value as String).trim(),
            isNotEmpty,
            reason: '$loc.$key must not be empty',
          );
          final expectedPlaceholders = placeholderRe
              .allMatches(templateMap[key] as String)
              .map((m) => m.group(1)!)
              .toSet();
          final actualPlaceholders =
              placeholderRe.allMatches(value).map((m) => m.group(1)!).toSet();
          expect(
            actualPlaceholders,
            expectedPlaceholders,
            reason: '$loc.$key placeholders mismatch',
          );
        }
      }
    });
  });

  group('L10nHelpers.apiError localization', () {
    test('maps ApiException codes to localized strings for en, vi, ar',
        () async {
      for (final loc in const [Locale('en'), Locale('vi'), Locale('ar')]) {
        final l10n = await AppLocalizations.delegate.load(loc);
        expect(
          L10nHelpers.apiError(
            l10n,
            const ApiException(code: 'timeout', userMessage: 'raw'),
          ),
          l10n.errorTimeout,
        );
        expect(
          L10nHelpers.apiError(
            l10n,
            const ApiException(code: 'network', userMessage: 'raw'),
          ),
          l10n.errorNetwork,
        );
        expect(
          L10nHelpers.apiError(
            l10n,
            const ApiException(code: 'unauthorized', userMessage: 'raw'),
          ),
          l10n.errorUnauthorized,
        );
        expect(
          L10nHelpers.apiError(
            l10n,
            const ApiException(code: 'rate_limited', userMessage: 'raw'),
          ),
          l10n.errorRateLimited,
        );
      }
    });
  });

  group('Localized & RTL widget rendering', () {
    testWidgets('WelcomeScreen renders YakurtLife in vi, en, and RTL ar',
        (tester) async {
      for (final locale in const [Locale('vi'), Locale('en'), Locale('ar')]) {
        await tester.pumpWidget(_localizedApp(locale, const WelcomeScreen()));
        await tester.pumpAndSettle();

        expect(find.text('YakurtLife'), findsOneWidget);
        expect(find.text('CALOAI'), findsNothing);
        final ctx = tester.element(find.byType(WelcomeScreen));
        expect(
          Directionality.of(ctx),
          locale.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        );
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets(
        'TodayScreen, OnboardingFlow, RewardsScreen render cleanly in RTL ar',
        (tester) async {
      for (final screen in const [
        Scaffold(body: TodayScreen()),
        OnboardingFlow(),
        RewardsScreen(),
      ]) {
        await tester.pumpWidget(_localizedApp(const Locale('ar'), screen));
        await tester.pumpAndSettle();

        final ctx = tester.element(find.byType(Scaffold).first);
        expect(Directionality.of(ctx), TextDirection.rtl);
        expect(tester.takeException(), isNull);
      }
    });
  });
}
