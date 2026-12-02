import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'l10n/l10n.dart';
import 'providers/app_provider.dart';
import 'providers/language_provider.dart';
import 'providers/lifestyle_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/main_screen.dart';
import 'screens/welcome_screen.dart';
import 'services/api_client.dart';
import 'services/app_database.dart';
import 'services/auth_service.dart';
import 'services/gemini_service.dart';
import 'services/health_connect_service.dart';
import 'services/open_food_facts_service.dart';
import 'services/recipe_service.dart';
import 'services/reminder_service.dart';
import 'services/storage_migration_service.dart';
import 'services/storage_service.dart';
import 'services/sync_queue_service.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  final apiClient = ApiClient();
  final authService = AuthService();
  final startupSession = await authService.resolveStartupSession();
  final profile = startupSession.profile;
  final isGuest = startupSession.isGuest;
  final initialUid =
      isGuest ? AuthService.guestUid : (profile?.uid ?? 'default');

  AppDatabase? activeDb;
  if (!kIsWeb) {
    try {
      final db = AppDatabase();
      final prefs = await SharedPreferences.getInstance();
      final migration = await StorageMigrationService.migrateIfNeeded(
        db: db,
        prefs: prefs,
        accountUid: initialUid,
      );
      if (migration.succeeded && !migration.fallbackToLegacy) {
        activeDb = db;
        if (profile != null && !isGuest) {
          await StorageMigrationService.adoptDefaultAccountRows(
            db: db,
            targetUid: profile.uid,
          );
        }
      } else {
        await db.close();
      }
    } catch (error) {
      if (kDebugMode) {
        debugPrint(
          '[YakurtLife] Drift unavailable, falling back to legacy storage: $error',
        );
      }
      activeDb = null;
    }
  }

  final SyncQueueService? syncQueue = activeDb == null
      ? null
      : SyncQueueService(
          db: activeDb,
          api: apiClient,
          activeAccountResolver: () async =>
              (await authService.loadCachedProfileForSession())?.uid,
        );

  final storageService = StorageService(db: activeDb, accountUid: initialUid);
  final appProvider = AppProvider(
    storage: storageService,
    api: apiClient,
    authService: authService,
    syncQueue: syncQueue,
  );
  appProvider.setGuestMode(isGuest);
  final lifestyleProvider = LifestyleProvider(
    db: activeDb,
    accountUid: initialUid,
    api: apiClient,
    syncQueue: syncQueue,
  );
  syncQueue?.onDataChanged = () async {
    await appProvider.reloadFromLocal();
    await lifestyleProvider.init();
  };

  if (profile != null && !isGuest) {
    await syncQueue?.setActiveAccount(profile.uid);
  }

  await appProvider.init();
  await lifestyleProvider.init();
  final languageProvider = LanguageProvider();
  await languageProvider.init();
  final themeProvider = ThemeProvider();
  await themeProvider.init();
  final reminderService = ReminderService();
  try {
    await reminderService.init();
    unawaited(
      reminderService.rescheduleIfNeeded(languageCode: languageProvider.code),
    );
  } catch (error) {
    if (kDebugMode) {
      debugPrint('[YakurtLife] Reminder init skipped: $error');
    }
  }

  apiClient.onSessionExpired = () {
    syncQueue?.pauseForAuthExpired();
    appProvider.clearForSignOut(preservePendingInStorage: true);
    lifestyleProvider.clearForSignOut(preservePendingInStorage: true);
    authService.clearCachedProfile();
  };

  if (profile != null) {
    await lifestyleProvider.configureMeasurements(
      weight: profile.weight,
      targetWeight: profile.targetWeight,
      height: profile.height,
      age: profile.age,
      sex: profile.sex,
      activity: profile.activity,
      goal: profile.goal,
      rate: profile.rate,
    );
    await lifestyleProvider.setStepGoal(profile.stepsGoal);
    await appProvider.updateCalorieGoal(
      profile.dailyCalories,
      syncToBackend: false,
    );
    await appProvider.updateMacroGoals(
      protein: profile.proteinGoal,
      carbs: profile.carbsGoal,
      fat: profile.fatGoal,
      syncToBackend: false,
    );
    if (!isGuest) {
      unawaited(lifestyleProvider.refreshWeightsFromBackend());
    }
  }

  final onboarded = startupSession.hasSession;

  runApp(
    MultiProvider(
      providers: [
        Provider<AppDatabase?>.value(value: activeDb),
        Provider<ApiClient>.value(value: apiClient),
        Provider<AuthService>.value(value: authService),
        ChangeNotifierProvider<SyncQueueService?>.value(value: syncQueue),
        Provider<RecipeService>(
          create: (context) => RecipeService(
            api: context.read<ApiClient>(),
            db: activeDb,
          ),
          dispose: (_, service) => service.close(),
        ),
        Provider<OpenFoodFactsService>(
          create: (_) => OpenFoodFactsService(),
          dispose: (_, service) => service.close(),
        ),
        Provider<GeminiService>(
          create: (context) => GeminiService(api: context.read<ApiClient>()),
        ),
        Provider<HealthConnectService>(
          create: (_) => HealthConnectService(),
        ),
        Provider<ReminderService>.value(value: reminderService),
        ChangeNotifierProvider.value(value: appProvider),
        ChangeNotifierProvider.value(value: lifestyleProvider),
        ChangeNotifierProvider.value(value: languageProvider),
        ChangeNotifierProvider.value(value: themeProvider),
      ],
      child: YakurtLifeApp(skipOnboarding: onboarded),
    ),
  );
}

class YakurtLifeApp extends StatefulWidget {
  final bool skipOnboarding;
  const YakurtLifeApp({super.key, required this.skipOnboarding});

  @override
  State<YakurtLifeApp> createState() => _YakurtLifeAppState();
}

class _YakurtLifeAppState extends State<YakurtLifeApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      unawaited(context.read<SyncQueueService?>()?.flush());
      final lang = context.read<LanguageProvider>().code;
      unawaited(
        context
            .read<ReminderService?>()
            ?.rescheduleIfNeeded(languageCode: lang),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    final theme = context.watch<ThemeProvider>();
    return MaterialApp(
      title: 'YakurtLife',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: theme.mode,
      locale: language.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: widget.skipOnboarding ? const MainScreen() : const WelcomeScreen(),
      builder: (context, child) {
        final brightness = Theme.of(context).brightness;
        final dark = brightness == Brightness.dark;
        final media = MediaQuery.of(context);
        final scaler = media.textScaler.clamp(
          minScaleFactor: 0.85,
          maxScaleFactor: 2.0,
        );
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
            statusBarBrightness: dark ? Brightness.dark : Brightness.light,
            systemNavigationBarColor: Theme.of(context).scaffoldBackgroundColor,
            systemNavigationBarIconBrightness:
                dark ? Brightness.light : Brightness.dark,
          ),
          child: MediaQuery(
            data: media.copyWith(textScaler: scaler),
            child: child!,
          ),
        );
      },
    );
  }
}
