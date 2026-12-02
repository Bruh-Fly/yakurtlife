import 'package:flutter/material.dart';

import '../../constants/nutrition_constants.dart';
import '../../l10n/l10n.dart';
import '../../models/meal_entry.dart';
import '../../theme/app_theme.dart';
import '../day_summary_screen.dart';
import '../nutrition_screens.dart';
import '../track_food_screen.dart';

class TodayNutritionSection extends StatelessWidget {
  const TodayNutritionSection({
    super.key,
    required this.selectedDate,
    required this.meals,
    required this.calorieGoal,
  });

  final DateTime selectedDate;
  final List<MealEntry> meals;
  final int calorieGoal;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final mealGroups = [
      ('breakfast', l10n.breakfast, '☕'),
      ('lunch', l10n.lunch, '🍜'),
      ('dinner', l10n.dinner, '🥗'),
      ('snack', l10n.snacks, '🍎'),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.nutrition,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontSize: 17),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => NutritionItemsScreen(date: selectedDate),
                  ),
                ),
                child: Text(l10n.more),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                for (final item in mealGroups)
                  _MealSlotRow(
                    selectedDate: selectedDate,
                    mealType: item.$1,
                    label: item.$2,
                    emoji: item.$3,
                    meals: meals,
                    calorieGoal: calorieGoal,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MealSlotRow extends StatelessWidget {
  const _MealSlotRow({
    required this.selectedDate,
    required this.mealType,
    required this.label,
    required this.emoji,
    required this.meals,
    required this.calorieGoal,
  });

  final DateTime selectedDate;
  final String mealType;
  final String label;
  final String emoji;
  final List<MealEntry> meals;
  final int calorieGoal;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final slotMeals = meals.where((m) => m.mealType == mealType);
    final total = slotMeals.fold<int>(0, (s, m) => s + m.calories);
    final foods = slotMeals.map((m) => m.name).take(3).join(', ');
    final mealGoal = NutritionConstants.mealCalorieGoal(calorieGoal, mealType);

    void openDaySummary() => Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (_) => DaySummaryScreen(
              date: selectedDate,
              initialMealType: mealType,
            ),
          ),
        );

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Text(emoji, style: const TextStyle(fontSize: 25)),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(
        '${L10nHelpers.formatInt(context, total)} / ${L10nHelpers.formatInt(context, mealGoal)} ${l10n.kcal}${foods.isEmpty ? '' : '\n$foods'}',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: p.textSecondary, fontSize: 11),
      ),
      onTap: openDaySummary,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: l10n.openMealTooltip(label),
            onPressed: openDaySummary,
            icon: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
          IconButton(
            tooltip: l10n.addMealTooltip(label),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => TrackFoodScreen(mealType: mealType),
              ),
            ),
            icon: Icon(Icons.add_circle, color: p.brand, size: 32),
          ),
        ],
      ),
    );
  }
}

class TodayEmptyMeals extends StatelessWidget {
  const TodayEmptyMeals({super.key, required this.isToday});

  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 15, 22, 25),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 26),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Column(
          children: [
            Icon(Icons.restaurant_outlined, color: p.textSecondary, size: 26),
            const SizedBox(height: 10),
            Text(
              isToday ? l10n.noFoodToday : l10n.noFoodThisDay,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: p.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.tapPlusFirstMeal,
              textAlign: TextAlign.center,
              style: TextStyle(color: p.textSecondary, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
