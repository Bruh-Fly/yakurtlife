import '../models/meal_entry.dart';
import 'app_database.dart';
import 'lifestyle_storage.dart';

class DailyNutritionPoint {
  const DailyNutritionPoint({
    required this.date,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.mealCount,
  });

  final DateTime date;
  final int calories;
  final double protein;
  final double carbs;
  final double fat;
  final int mealCount;
}

class NutritionSeriesSummary {
  const NutritionSeriesSummary({
    required this.days,
    required this.points,
    required this.loggedDayCount,
    required this.avgCalories,
    required this.avgProtein,
    required this.avgCarbs,
    required this.avgFat,
    required this.maxCalories,
  });

  final int days;
  final List<DailyNutritionPoint> points;
  final int loggedDayCount;
  final double avgCalories;
  final double avgProtein;
  final double avgCarbs;
  final double avgFat;
  final int maxCalories;
}

class WeightChartInput {
  const WeightChartInput({
    required this.weightKg,
    required this.recordedOn,
    required this.isLegacy,
    required this.createdAt,
  });

  final double weightKg;
  final DateTime? recordedOn;
  final bool isLegacy;
  final DateTime createdAt;
}

class WeightChartPoint {
  const WeightChartPoint({
    required this.date,
    required this.weightKg,
  });

  final DateTime date;
  final double weightKg;
}

class ProgressChartSnapshot {
  const ProgressChartSnapshot({
    required this.weightPoints,
    required this.nutrition7d,
    required this.nutrition30d,
  });

  final List<WeightChartPoint> weightPoints;
  final NutritionSeriesSummary nutrition7d;
  final NutritionSeriesSummary nutrition30d;
}

class AnalyticsAggregator {
  AnalyticsAggregator._();

  static DateTime _dayOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Aggregates weight records into one point per calendar day.
  /// - Excludes legacy records (`isLegacy == true` or `recordedOn == null`).
  /// - When multiple weigh-ins occur on the same day, keeps the latest one
  ///   by [WeightChartInput.createdAt].
  static List<WeightChartPoint> aggregateWeights(
    Iterable<WeightChartInput> entries,
  ) {
    final latestByDay = <DateTime, WeightChartInput>{};
    for (final entry in entries) {
      if (entry.isLegacy || entry.recordedOn == null) {
        continue;
      }
      if (entry.weightKg <= 0) {
        continue;
      }
      final day = _dayOnly(entry.recordedOn!.toLocal());
      final previous = latestByDay[day];
      if (previous == null || !entry.createdAt.isBefore(previous.createdAt)) {
        latestByDay[day] = entry;
      }
    }
    final sortedDays = latestByDay.keys.toList()..sort();
    return [
      for (final day in sortedDays)
        WeightChartPoint(date: day, weightKg: latestByDay[day]!.weightKg),
    ];
  }

  static List<WeightChartPoint> aggregateWeightEntries(
    List<WeightRecordEntry> entries,
  ) {
    // LifestyleProvider stores weightEntries newest-first, so earlier index = newer.
    final now = DateTime.now();
    return aggregateWeights([
      for (var i = 0; i < entries.length; i++)
        WeightChartInput(
          weightKg: entries[i].weightKg,
          recordedOn: entries[i].recordedOn,
          isLegacy: entries[i].isLegacy,
          createdAt: now.subtract(Duration(seconds: i)),
        ),
    ]);
  }

  /// Builds a contiguous [days]-day series ending on [endDate] (inclusive).
  /// Days with no meals have zero calories/macros so chart axes never have gaps.
  static NutritionSeriesSummary aggregateDailyNutrition({
    required Iterable<MealEntry> meals,
    required DateTime endDate,
    required int days,
  }) {
    final safeDays = days < 1 ? 1 : days;
    final end = _dayOnly(endDate);
    final start = end.subtract(Duration(days: safeDays - 1));

    final totals = <DateTime, _DayAccumulator>{};
    for (final meal in meals) {
      if (meal.syncStatus == 'pending_delete') {
        continue;
      }
      final day = _dayOnly(meal.timestamp.toLocal());
      if (day.isBefore(start) || day.isAfter(end)) {
        continue;
      }
      final acc = totals.putIfAbsent(day, _DayAccumulator.new);
      acc.calories += meal.calories;
      acc.protein += meal.protein;
      acc.carbs += meal.carbs;
      acc.fat += meal.fat;
      acc.mealCount += 1;
    }

    final points = <DailyNutritionPoint>[];
    var loggedDays = 0;
    var sumCal = 0;
    var sumP = 0.0;
    var sumC = 0.0;
    var sumF = 0.0;
    var maxCal = 0;

    for (var i = 0; i < safeDays; i++) {
      final day = start.add(Duration(days: i));
      final acc = totals[day];
      final cal = acc?.calories ?? 0;
      final p = acc?.protein ?? 0;
      final c = acc?.carbs ?? 0;
      final f = acc?.fat ?? 0;
      final count = acc?.mealCount ?? 0;
      points.add(
        DailyNutritionPoint(
          date: day,
          calories: cal,
          protein: p,
          carbs: c,
          fat: f,
          mealCount: count,
        ),
      );
      if (count > 0) {
        loggedDays++;
        sumCal += cal;
        sumP += p;
        sumC += c;
        sumF += f;
        if (cal > maxCal) {
          maxCal = cal;
        }
      }
    }

    return NutritionSeriesSummary(
      days: safeDays,
      points: points,
      loggedDayCount: loggedDays,
      avgCalories: loggedDays == 0 ? 0 : sumCal / loggedDays,
      avgProtein: loggedDays == 0 ? 0 : sumP / loggedDays,
      avgCarbs: loggedDays == 0 ? 0 : sumC / loggedDays,
      avgFat: loggedDays == 0 ? 0 : sumF / loggedDays,
      maxCalories: maxCal,
    );
  }
}

class AnalyticsService {
  const AnalyticsService();

  Future<ProgressChartSnapshot> loadSnapshot({
    required AppDatabase? db,
    required String accountUid,
    required List<MealEntry> fallbackMeals,
    required List<WeightRecordEntry> fallbackWeights,
    DateTime? now,
  }) async {
    final anchor = now ?? DateTime.now();
    final endDay = DateTime(anchor.year, anchor.month, anchor.day);
    final start30 = endDay.subtract(const Duration(days: 29));
    final endExclusive = endDay.add(const Duration(days: 1));

    if (db != null) {
      final mealRows = await db.queryMealsInRange(
        accountUid: accountUid,
        startInclusive: start30,
        endExclusive: endExclusive,
      );
      final weightRows = await db.queryDatedWeights(accountUid: accountUid);
      final meals = [
        for (final row in mealRows)
          MealEntry(
            id: row.id,
            name: row.name,
            calories: row.calories,
            protein: row.protein,
            carbs: row.carbs,
            fat: row.fat,
            serving: row.serving,
            servingGrams: row.servingGrams,
            timestamp: row.timestamp,
            imagePath: row.imagePath,
            mealType: row.mealType,
            mealId: row.remoteMealId,
            itemId: row.remoteItemId,
            syncStatus: row.syncStatus,
          ),
      ];
      final weights = [
        for (final row in weightRows)
          WeightChartInput(
            weightKg: row.weightKg,
            recordedOn: row.recordedOn,
            isLegacy: row.isLegacy,
            createdAt: row.createdAt,
          ),
      ];
      return ProgressChartSnapshot(
        weightPoints: AnalyticsAggregator.aggregateWeights(weights),
        nutrition7d: AnalyticsAggregator.aggregateDailyNutrition(
          meals: meals,
          endDate: endDay,
          days: 7,
        ),
        nutrition30d: AnalyticsAggregator.aggregateDailyNutrition(
          meals: meals,
          endDate: endDay,
          days: 30,
        ),
      );
    }

    return ProgressChartSnapshot(
      weightPoints: AnalyticsAggregator.aggregateWeightEntries(fallbackWeights),
      nutrition7d: AnalyticsAggregator.aggregateDailyNutrition(
        meals: fallbackMeals,
        endDate: endDay,
        days: 7,
      ),
      nutrition30d: AnalyticsAggregator.aggregateDailyNutrition(
        meals: fallbackMeals,
        endDate: endDay,
        days: 30,
      ),
    );
  }
}

class _DayAccumulator {
  int calories = 0;
  double protein = 0;
  double carbs = 0;
  double fat = 0;
  int mealCount = 0;
}
