import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../constants/nutrition_constants.dart';
import '../../models/meal_entry.dart';
import '../../providers/app_provider.dart';
import '../../services/app_text.dart';
import '../../theme/app_theme.dart';

class NutritionDetailsScreen extends StatelessWidget {
  const NutritionDetailsScreen({super.key, required this.date});
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(title: Text(_dateTitle(context, date))),
      body: Consumer<AppProvider>(
        builder: (context, app, _) {
          final meals = app.mealsForDate(date);
          final daily = _buildDailyRows(context, app, meals);
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text(
                    context.tr('Goal', 'Mục tiêu'),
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
                    context.tr('Meals', 'Các bữa ăn'),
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
    BuildContext context,
    AppProvider app,
    List<MealEntry> meals,
  ) {
    final calories = meals.fold<int>(0, (sum, meal) => sum + meal.calories);
    final protein = meals.fold<double>(0, (sum, meal) => sum + meal.protein);
    final carbs = meals.fold<double>(0, (sum, meal) => sum + meal.carbs);
    final fat = meals.fold<double>(0, (sum, meal) => sum + meal.fat);
    return [
      (
        context.tr('Calories', 'Calo'),
        calories.toDouble(),
        app.calorieGoal.toDouble(),
        'kcal',
      ),
      (context.tr('Carbs', 'Tinh bột'), carbs, app.carbsGoal, 'g'),
      (context.tr('Protein', 'Đạm'), protein, app.proteinGoal, 'g'),
      (context.tr('Fat', 'Chất béo'), fat, app.fatGoal, 'g'),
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
      (
        context.tr('Calories', 'Calo'),
        eaten.toDouble(),
        goalKcal.toDouble(),
        'kcal',
      ),
      (
        context.tr('Carbs', 'Tinh bột'),
        meals.fold<double>(0, (s, m) => s + m.carbs),
        app.carbsGoal * share,
        'g',
      ),
      (
        context.tr('Protein', 'Đạm'),
        meals.fold<double>(0, (s, m) => s + m.protein),
        app.proteinGoal * share,
        'g',
      ),
      (
        context.tr('Fat', 'Chất béo'),
        meals.fold<double>(0, (s, m) => s + m.fat),
        app.fatGoal * share,
        'g',
      ),
    ];
    final title = switch (type) {
      'breakfast' => context.tr('Breakfast', 'Bữa sáng'),
      'lunch' => context.tr('Lunch', 'Bữa trưa'),
      'dinner' => context.tr('Dinner', 'Bữa tối'),
      _ => context.tr('Snacks', 'Bữa phụ'),
    };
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
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                  ),
                ),
              ),
              Text(
                '$eaten / $goalKcal kcal',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final row in macros)
            _progressRow(context, row.$1, row.$2, row.$3, row.$4),
          if (meals.isEmpty)
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  context.tr('No food logged yet.', 'Chưa ghi món ăn.'),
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
    String format(double v) => v.toStringAsFixed(v % 1 == 0 ? 0 : 1);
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
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final target = DateTime(date.year, date.month, date.day);
  final formatted = '${date.day}/${date.month}/${date.year}';
  if (target == today) {
    return '${context.tr('Today', 'Hôm nay')} · $formatted';
  }
  if (target == today.subtract(const Duration(days: 1))) {
    return '${context.tr('Yesterday', 'Hôm qua')} · $formatted';
  }
  return formatted;
}
