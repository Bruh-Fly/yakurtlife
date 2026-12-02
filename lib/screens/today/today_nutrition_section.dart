import 'package:flutter/material.dart';

import '../../constants/nutrition_constants.dart';
import '../../models/meal_entry.dart';
import '../../services/app_text.dart';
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
    final mealGroups = [
      ('breakfast', context.tr('Breakfast', 'Bữa sáng'), '☕'),
      ('lunch', context.tr('Lunch', 'Bữa trưa'), '🍜'),
      ('dinner', context.tr('Dinner', 'Bữa tối'), '🥗'),
      ('snack', context.tr('Snacks', 'Bữa phụ'), '🍎'),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.tr('Nutrition', 'Dinh dưỡng'),
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontSize: 17),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => NutritionItemsScreen(date: selectedDate),
                  ),
                ),
                child: Text(context.tr('More', 'Thêm')),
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
    final slotMeals = meals.where((m) => m.mealType == mealType);
    final total = slotMeals.fold<int>(0, (s, m) => s + m.calories);
    final foods = slotMeals.map((m) => m.name).take(3).join(', ');
    final mealGoal = NutritionConstants.mealCalorieGoal(calorieGoal, mealType);

    void openDaySummary() => Navigator.push(
          context,
          MaterialPageRoute(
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
        '$total / $mealGoal kcal${foods.isEmpty ? '' : '\n$foods'}',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: p.textSecondary, fontSize: 11),
      ),
      onTap: openDaySummary,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Open $label',
            onPressed: openDaySummary,
            icon: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => TrackFoodScreen(mealType: mealType),
              ),
            ),
            icon: const Icon(Icons.add_circle, color: Colors.black, size: 34),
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
              isToday
                  ? context.tr(
                      'No food logged today yet',
                      'Hôm nay chưa có món ăn nào',
                    )
                  : context.tr(
                      'No food logged on this day',
                      'Ngày này chưa có món ăn nào',
                    ),
              style: TextStyle(
                color: p.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              context.tr(
                'Tap + in Nutrition to log your first meal.',
                'Chạm dấu + trong Dinh dưỡng để ghi lại bữa ăn đầu tiên.',
              ),
              textAlign: TextAlign.center,
              style: TextStyle(color: p.textSecondary, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
