import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/meal_entry.dart';
import '../../providers/app_provider.dart';
import '../../services/app_text.dart';
import '../../theme/app_theme.dart';
import 'meal_serving_editor_screen.dart';

class NutritionItemsScreen extends StatelessWidget {
  const NutritionItemsScreen({super.key, required this.date});
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(title: Text(context.tr('Nutrition', 'Dinh dưỡng'))),
      body: Consumer<AppProvider>(
        builder: (context, app, _) {
          final entries = app.mealsForDate(date);
          const groups = <(String, String, String)>[
            ('breakfast', '☕', 'Breakfast'),
            ('lunch', '🍜', 'Lunch'),
            ('dinner', '🥗', 'Dinner'),
            ('snack', '🍎', 'Snacks'),
          ];
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
                children: [
                  for (final group in groups)
                    _NutritionMealGroup(
                      date: date,
                      type: group.$1,
                      emoji: group.$2,
                      label: context.tr(group.$3, _mealVietnamese(group.$1)),
                      meals: entries
                          .where(
                            (meal) => group.$1 == 'snack'
                                ? meal.mealType == 'snack' ||
                                    !const [
                                      'breakfast',
                                      'lunch',
                                      'dinner',
                                      'snack',
                                    ].contains(meal.mealType)
                                : meal.mealType == group.$1,
                          )
                          .toList(),
                    ),
                  if (entries.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 64),
                      child: Text(
                        context.tr(
                          'No meals recorded for this day.',
                          'Chưa có món ăn nào trong ngày này.',
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(color: palette.textSecondary),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _NutritionMealGroup extends StatelessWidget {
  const _NutritionMealGroup({
    required this.date,
    required this.type,
    required this.emoji,
    required this.label,
    required this.meals,
  });

  final DateTime date;
  final String type;
  final String emoji;
  final String label;
  final List<MealEntry> meals;

  @override
  Widget build(BuildContext context) {
    if (meals.isEmpty) return const SizedBox.shrink();
    final palette = context.palette;
    final calories = meals.fold<int>(0, (sum, meal) => sum + meal.calories);
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              Text(
                '$calories kcal',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final meal in meals)
            InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => MealServingEditorScreen(meal: meal),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            meal.name,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            meal.serving,
                            style: TextStyle(color: palette.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${meal.calories} kcal',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(width: 5),
                    Icon(Icons.chevron_right, color: palette.textSecondary),
                  ],
                ),
              ),
            ),
          Divider(height: 1, color: palette.outline),
        ],
      ),
    );
  }
}

String _mealVietnamese(String meal) => switch (meal) {
      'breakfast' => 'Bữa sáng',
      'lunch' => 'Bữa trưa',
      'dinner' => 'Bữa tối',
      _ => 'Bữa phụ',
    };
