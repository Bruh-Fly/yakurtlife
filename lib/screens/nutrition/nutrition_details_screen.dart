import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../constants/nutrition_constants.dart';
import '../../l10n/l10n.dart';
import '../../models/meal_entry.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_theme.dart';

class NutritionDetailsScreen extends StatelessWidget {
  const NutritionDetailsScreen({super.key, required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(title: Text(_dateTitle(context, date))),
      body: Consumer<AppProvider>(
        builder: (context, app, _) {
          final meals = app.mealsForDate(date);
          final daily = _buildDailyRows(l10n, app, meals);
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text(
                    l10n.goal,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 10),
                  _surface(
                    context,
                    Column(
                      children: [
                        for (final row in daily)
                          _progressRow(context, row.$1, row.$2, row.$3, row.$4),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.meals,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 10),
                  for (final entry
                      in NutritionConstants.mealCalorieShares.entries)
                    _mealProgress(context, app, meals, entry.key, entry.value),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  List<(String, double, double, String)> _buildDailyRows(
    AppLocalizations l10n,
    AppProvider app,
    List<MealEntry> meals,
  ) {
    final calories = meals.fold<int>(0, (sum, meal) => sum + meal.calories);
    final protein = meals.fold<double>(0, (sum, meal) => sum + meal.protein);
    final carbs = meals.fold<double>(0, (sum, meal) => sum + meal.carbs);
    final fat = meals.fold<double>(0, (sum, meal) => sum + meal.fat);
    return [
      (
        l10n.calories,
        calories.toDouble(),
        app.calorieGoal.toDouble(),
        l10n.kcal,
      ),
      (l10n.carbs, carbs, app.carbsGoal, 'g'),
      (l10n.protein, protein, app.proteinGoal, 'g'),
      (l10n.fat, fat, app.fatGoal, 'g'),
    ];
  }

  Widget _mealProgress(
    BuildContext context,
    AppProvider app,
    List<MealEntry> all,
    String type,
    double share,
  ) {
    final palette = context.palette;
    final l10n = context.l10n;
    final meals = all
        .where(
          (meal) => type == 'snack'
              ? meal.mealType == 'snack' ||
                  !const [
                    'breakfast',
                    'lunch',
                    'dinner',
                    'snack',
                  ].contains(meal.mealType)
              : meal.mealType == type,
        )
        .toList();
    final goalKcal = (app.calorieGoal * share).round();
    final eaten = meals.fold<int>(0, (sum, meal) => sum + meal.calories);
    final macros = [
      (l10n.calories, eaten.toDouble(), goalKcal.toDouble(), l10n.kcal),
      (
        l10n.carbs,
        meals.fold<double>(0, (s, m) => s + m.carbs),
        app.carbsGoal * share,
        'g',
      ),
      (
        l10n.protein,
        meals.fold<double>(0, (s, m) => s + m.protein),
        app.proteinGoal * share,
        'g',
      ),
      (
        l10n.fat,
        meals.fold<double>(0, (s, m) => s + m.fat),
        app.fatGoal * share,
        'g',
      ),
    ];
    final emoji = switch (type) {
      'breakfast' => '☕',
      'lunch' => '🍜',
      'dinner' => '🥗',
      _ => '🍎',
    };
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.surface,
        border: Border.all(color: palette.outline),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 25)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  L10nHelpers.mealType(l10n, type),
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                  ),
                ),
              ),
              Text(
                '${L10nHelpers.formatInt(context, eaten)} / ${L10nHelpers.formatInt(context, goalKcal)} ${l10n.kcal}',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final row in macros)
            _progressRow(context, row.$1, row.$2, row.$3, row.$4),
          if (meals.isEmpty)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  l10n.noFoodLoggedYet,
                  style: TextStyle(color: palette.textSecondary, fontSize: 12),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _surface(BuildContext context, Widget child) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.palette.surface,
          border: Border.all(color: context.palette.outline),
          borderRadius: BorderRadius.circular(20),
        ),
        child: child,
      );

  Widget _progressRow(
    BuildContext context,
    String label,
    double value,
    double goal,
    String unit,
  ) {
    final palette = context.palette;
    String format(double v) => v % 1 == 0
        ? L10nHelpers.formatInt(context, v)
        : L10nHelpers.formatDecimal(context, v);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(color: palette.textSecondary),
                ),
              ),
              Text('${format(value)} / ${format(goal)} $unit'),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: goal <= 0 ? 0 : (value / goal).clamp(0.0, 1.0),
            minHeight: 7,
            borderRadius: BorderRadius.circular(6),
            color: palette.brand,
            backgroundColor: palette.surfaceRaised,
          ),
        ],
      ),
    );
  }
}

String _dateTitle(BuildContext context, DateTime date) {
  final l10n = context.l10n;
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final target = DateTime(date.year, date.month, date.day);
  final formatted = L10nHelpers.formatShortDate(context, date);
  if (target == today) {
    return '${l10n.today} · $formatted';
  }
  if (target == today.subtract(const Duration(days: 1))) {
    return '${l10n.yesterday} · $formatted';
  }
  return formatted;
}
