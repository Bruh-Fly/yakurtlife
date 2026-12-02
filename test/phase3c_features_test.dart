import 'dart:convert';

import 'package:calo_ai/l10n/l10n.dart';
import 'package:calo_ai/models/meal_entry.dart';
import 'package:calo_ai/services/analytics_service.dart';
import 'package:calo_ai/services/app_database.dart';
import 'package:calo_ai/services/open_food_facts_service.dart';
import 'package:calo_ai/services/reminder_schedule.dart';
import 'package:calo_ai/services/voice_search_service.dart';
import 'package:calo_ai/theme/app_theme.dart';
import 'package:calo_ai/widgets/charts/nutrition_trend_chart.dart';
import 'package:calo_ai/widgets/charts/weight_trend_chart.dart';
import 'package:drift/drift.dart' hide Column, isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    tz_data.initializeTimeZones();
  });

  group('ReminderScheduleCalculator', () {
    test(
        'schedules today when target time is in the future and tomorrow when passed',
        () {
      final hcm = tz.getLocation('Asia/Ho_Chi_Minh');
      final now = tz.TZDateTime(hcm, 2026, 6, 1, 9, 15);

      final breakfast = ReminderScheduleCalculator.nextOccurrence(
        hour: 8,
        minute: 0,
        now: now,
        location: hcm,
      );
      final lunch = ReminderScheduleCalculator.nextOccurrence(
        hour: 12,
        minute: 30,
        now: now,
        location: hcm,
      );

      expect(breakfast, tz.TZDateTime(hcm, 2026, 6, 2, 8, 0));
      expect(lunch, tz.TZDateTime(hcm, 2026, 6, 1, 12, 30));
    });

    test('preserves wall-clock time across timezone and DST transitions', () {
      final ny = tz.getLocation('America/New_York');
      // 2026-03-07 is the day before US spring-forward DST (2026-03-08 02:00).
      final beforeDst = tz.TZDateTime(ny, 2026, 3, 7, 10, 0);
      final nextBreakfast = ReminderScheduleCalculator.nextOccurrence(
        hour: 8,
        minute: 0,
        now: beforeDst,
        location: ny,
      );

      expect(nextBreakfast.year, 2026);
      expect(nextBreakfast.month, 3);
      expect(nextBreakfast.day, 8);
      expect(nextBreakfast.hour, 8);
      expect(nextBreakfast.minute, 0);
    });

    test('buildPlan cancels all when disabled and cancels only unchecked meals',
        () {
      final hcm = tz.getLocation('Asia/Ho_Chi_Minh');
      final now = tz.TZDateTime(hcm, 2026, 6, 1, 7, 0);

      final disabledPlan = ReminderScheduleCalculator.buildPlan(
        settings: const ReminderSettings(
          enabled: false,
          breakfast: true,
          lunch: true,
          dinner: true,
        ),
        now: now,
        location: hcm,
      );
      expect(disabledPlan.toSchedule, isEmpty);
      expect(disabledPlan.toCancelIds, [1001, 1002, 1003]);

      final partialPlan = ReminderScheduleCalculator.buildPlan(
        settings: const ReminderSettings(
          enabled: true,
          breakfast: true,
          lunch: false,
          dinner: true,
        ),
        now: now,
        location: hcm,
      );
      expect(partialPlan.toSchedule.map((e) => e.id).toList(), [1001, 1003]);
      expect(partialPlan.toCancelIds, [1002]);
    });
  });

  group('Barcode OpenFoodFacts parsing & Voice locale matching', () {
    test('distinguishes per-100g vs per-serving nutrition accurately',
        () async {
      final client = MockClient((request) async {
        return http.Response(
          jsonEncode({
            'status': 1,
            'product': {
              'code': '8934563138165',
              'product_name': 'Oat Granola',
              'serving_size': '40 g',
              'serving_quantity': 40,
              'nutriments': {
                'energy-kcal_100g': 450,
                'proteins_100g': 10,
                'carbohydrates_100g': 65,
                'fat_100g': 15,
                'energy-kcal_serving': 180,
                'proteins_serving': 4,
                'carbohydrates_serving': 26,
                'fat_serving': 6,
              },
            },
          }),
          200,
        );
      });
      final service = OpenFoodFactsService(client: client);
      final outcome = await service.lookupBarcodeDetailed(
        '8934563138165',
        languageCode: 'vi',
      );
      expect(outcome.status, BarcodeLookupStatus.found);
      final p = outcome.product!;
      expect(p.hasPer100g, isTrue);
      expect(p.hasPerServing, isTrue);
      expect(p.kcalPer100g, 450);
      expect(p.kcalPerServing, 180);
      expect(p.servingSizeLabel, '40 g');

      final perGrams = p.toFoodResult(50);
      expect(perGrams.calories, 225);
      expect(perGrams.protein, closeTo(5.0, 0.01));

      final perServings = p.toServingFoodResult(2);
      expect(perServings.calories, 360);
      expect(perServings.protein, closeTo(8.0, 0.01));
      expect(perServings.serving, '2 × 40 g');
    });

    test('flags missing nutrition instead of fabricating zeros', () async {
      final client = MockClient((_) async {
        return http.Response(
          jsonEncode({
            'status': 1,
            'product': {
              'code': '1234567890123',
              'product_name': 'Mystery Snack',
              'nutriments': <String, dynamic>{},
            },
          }),
          200,
        );
      });
      final service = OpenFoodFactsService(client: client);
      final outcome = await service.lookupBarcodeDetailed(
        '1234567890123',
        languageCode: 'en',
      );
      expect(outcome.status, BarcodeLookupStatus.missingNutrition);
      expect(outcome.product?.name, 'Mystery Snack');
      expect(outcome.product?.hasNutritionData, isFalse);
    });

    test('returns notFound when barcode is absent on OpenFoodFacts', () async {
      final client = MockClient((_) async {
        return http.Response(jsonEncode({'status': 0}), 200);
      });
      final service = OpenFoodFactsService(client: client);
      final outcome = await service.lookupBarcodeDetailed(
        '0000000000000',
        languageCode: 'en',
      );
      expect(outcome.status, BarcodeLookupStatus.notFound);
      expect(outcome.product, isNull);
    });

    test(
        'VoiceSearchService.matchLocaleId matches preferred, fallback, or null',
        () {
      expect(
        VoiceSearchService.matchLocaleId('vi', ['en_US', 'vi_VN']),
        'vi_VN',
      );
      expect(
        VoiceSearchService.matchLocaleId('fr', ['en_US', 'fr-CA']),
        'fr-CA',
      );
      expect(
        VoiceSearchService.matchLocaleId('ar', ['en_US', 'vi_VN']),
        isNull,
      );
    });
  });

  group('AnalyticsAggregator & Drift indexed queries', () {
    test(
        'aggregates 7/30-day nutrition filling missing days with zero and excluding pending_delete',
        () {
      final end = DateTime(2026, 6, 7);
      final meals = [
        MealEntry(
          id: 'm1',
          name: 'Pho',
          calories: 500,
          protein: 30,
          carbs: 60,
          fat: 12,
          serving: '1 bowl',
          timestamp: DateTime(2026, 6, 5, 8, 0),
        ),
        MealEntry(
          id: 'm2',
          name: 'Chicken',
          calories: 700,
          protein: 50,
          carbs: 40,
          fat: 20,
          serving: '1 plate',
          timestamp: DateTime(2026, 6, 5, 13, 0),
        ),
        MealEntry(
          id: 'm3',
          name: 'Deleted Meal',
          calories: 900,
          protein: 40,
          carbs: 80,
          fat: 30,
          serving: '1 plate',
          timestamp: DateTime(2026, 6, 6, 12, 0),
          syncStatus: 'pending_delete',
        ),
        MealEntry(
          id: 'm4',
          name: 'Salad',
          calories: 400,
          protein: 20,
          carbs: 30,
          fat: 15,
          serving: '1 bowl',
          timestamp: DateTime(2026, 6, 7, 12, 0),
        ),
      ];

      final summary7 = AnalyticsAggregator.aggregateDailyNutrition(
        meals: meals,
        endDate: end,
        days: 7,
      );
      expect(summary7.points.length, 7);
      expect(summary7.loggedDayCount, 2); // June 5 (1200) & June 7 (400)
      expect(summary7.avgCalories, closeTo(800, 0.01));
      expect(summary7.maxCalories, 1200);
      // June 6 had only a pending_delete meal -> treated as 0 kcal!
      final june6 = summary7.points.firstWhere((p) => p.date.day == 6);
      expect(june6.calories, 0);
      expect(june6.mealCount, 0);

      final summary30 = AnalyticsAggregator.aggregateDailyNutrition(
        meals: meals,
        endDate: end,
        days: 30,
      );
      expect(summary30.points.length, 30);
      expect(summary30.loggedDayCount, 2);
    });

    test(
        'aggregates weights excluding legacy entries and deduplicating multiple weigh-ins per day',
        () {
      final points = AnalyticsAggregator.aggregateWeights([
        WeightChartInput(
          weightKg: 70.0,
          recordedOn: null,
          isLegacy: true,
          createdAt: DateTime(2026, 5, 1),
        ),
        WeightChartInput(
          weightKg: 68.5,
          recordedOn: DateTime(2026, 6, 1),
          isLegacy: false,
          createdAt: DateTime(2026, 6, 1, 7, 0),
        ),
        WeightChartInput(
          weightKg: 68.1,
          recordedOn: DateTime(2026, 6, 1),
          isLegacy: false,
          createdAt: DateTime(2026, 6, 1, 20, 0),
        ),
        WeightChartInput(
          weightKg: 67.6,
          recordedOn: DateTime(2026, 6, 3),
          isLegacy: false,
          createdAt: DateTime(2026, 6, 3, 8, 0),
        ),
      ]);

      expect(points.length, 2);
      expect(points[0].date, DateTime(2026, 6, 1));
      expect(points[0].weightKg, 68.1); // Latest entry on June 1
      expect(points[1].date, DateTime(2026, 6, 3));
      expect(points[1].weightKg, 67.6);
    });

    test('Drift schemaVersion 2 creates analytics indexes and queries cleanly',
        () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);

      final indexRows = await db
          .customSelect(
            "SELECT name FROM sqlite_master WHERE type = 'index'",
          )
          .get();
      final indexNames = indexRows.map((r) => r.read<String>('name')).toSet();
      expect(indexNames, contains('idx_meal_records_account_timestamp'));
      expect(indexNames, contains('idx_weight_records_account_dated'));
      expect(indexNames, contains('idx_sync_queue_account_status'));

      await db.into(db.weightRecords).insert(
            WeightRecordsCompanion(
              id: const Value('legacy-1'),
              accountUid: const Value('user-1'),
              weightKg: const Value(72.0),
              recordedOn: const Value(null),
              isLegacy: const Value(true),
              createdAt: Value(DateTime(2026, 5, 1)),
            ),
          );
      await db.into(db.weightRecords).insert(
            WeightRecordsCompanion(
              id: const Value('dated-1'),
              accountUid: const Value('user-1'),
              weightKg: const Value(69.5),
              recordedOn: Value(DateTime(2026, 6, 1)),
              isLegacy: const Value(false),
              createdAt: Value(DateTime(2026, 6, 1, 8, 0)),
            ),
          );
      await db.into(db.weightRecords).insert(
            WeightRecordsCompanion(
              id: const Value('dated-2'),
              accountUid: const Value('user-1'),
              weightKg: const Value(69.0),
              recordedOn: Value(DateTime(2026, 6, 2)),
              isLegacy: const Value(false),
              createdAt: Value(DateTime(2026, 6, 2, 8, 0)),
            ),
          );

      final snap = await const AnalyticsService().loadSnapshot(
        db: db,
        accountUid: 'user-1',
        fallbackMeals: const [],
        fallbackWeights: const [],
        now: DateTime(2026, 6, 2),
      );
      expect(snap.weightPoints.length, 2);
      expect(snap.weightPoints.first.weightKg, 69.5);
      expect(snap.weightPoints.last.weightKg, 69.0);
    });
  });

  group('Chart widgets empty & populated states (RTL, Dark, textScaler 2.0)',
      () {
    Widget wrap(Widget child, Locale locale, {bool dark = false}) =>
        MaterialApp(
          theme: dark ? AppTheme.dark : AppTheme.light,
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: MediaQuery(
            data: const MediaQueryData(
              size: Size(390, 844),
              textScaler: TextScaler.linear(2.0),
            ),
            child: Scaffold(body: SingleChildScrollView(child: child)),
          ),
        );

    testWidgets('empty states render cleanly in vi, en, and ar RTL at 2.0x',
        (tester) async {
      final emptySummary = AnalyticsAggregator.aggregateDailyNutrition(
        meals: const [],
        endDate: DateTime(2026, 6, 7),
        days: 7,
      );

      for (final locale in const [Locale('en'), Locale('vi'), Locale('ar')]) {
        await tester.pumpWidget(
          wrap(
            Column(
              children: [
                const WeightTrendChartCard(points: [], targetWeightKg: 62),
                NutritionTrendChartCard(
                  summary: emptySummary,
                  calorieGoal: 2000,
                  selectedDays: 7,
                  onRangeChanged: (_) {},
                ),
              ],
            ),
            locale,
            dark: locale.languageCode == 'ar',
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }

      await tester.pumpWidget(
        wrap(
          const WeightTrendChartCard(points: []),
          const Locale('en'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Not enough dated weight entries'), findsOneWidget);
    });

    testWidgets('populated charts render with Semantics in Dark mode',
        (tester) async {
      final populated = AnalyticsAggregator.aggregateDailyNutrition(
        meals: [
          MealEntry(
            id: 'c1',
            name: 'Bowl',
            calories: 1850,
            protein: 110,
            carbs: 190,
            fat: 55,
            serving: '1 day',
            timestamp: DateTime(2026, 6, 7, 12, 0),
          ),
        ],
        endDate: DateTime(2026, 6, 7),
        days: 7,
      );
      final weights = [
        WeightChartPoint(date: DateTime(2026, 6, 1), weightKg: 68.0),
        WeightChartPoint(date: DateTime(2026, 6, 7), weightKg: 67.2),
      ];

      await tester.pumpWidget(
        wrap(
          Column(
            children: [
              WeightTrendChartCard(points: weights, targetWeightKg: 65),
              NutritionTrendChartCard(
                summary: populated,
                calorieGoal: 2000,
                selectedDays: 7,
                onRangeChanged: (_) {},
              ),
            ],
          ),
          const Locale('en'),
          dark: true,
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}
