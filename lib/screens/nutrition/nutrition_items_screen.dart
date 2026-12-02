import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/l10n.dart';
import '../../models/meal_entry.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_theme.dart';
import 'meal_serving_editor_screen.dart';

class NutritionItemsScreen extends StatelessWidget {
  const NutritionItemsScreen({super.key, required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(title: Text(l10n.nutrition)),
      body: Consumer<AppProvider>(
        builder: (context, app, _) {
          final entries = app.mealsForDate(date);
          const groups = <(String, String)>[
            ('breakfast', '☕'),
            ('lunch', '🍜'),
            ('dinner', '🥗'),
            ('snack', '🍎'),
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
                      label: L10nHelpers.mealType(l10n, group.$1),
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
                        l10n.noMealsRecordedDay,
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
    if (meals.isEmpty) {
      return const SizedBox.shrink();
    }
    final palette = context.palette;
    final l10n = context.l10n;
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
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              Text(
                '${L10nHelpers.formatInt(context, calories)} ${l10n.kcal}',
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
                          if (meal.isPendingSync || meal.isSyncFailed) ...[
                            const SizedBox(height: 4),
                            Semantics(
                              label: meal.isSyncFailed
                                  ? l10n.syncFailedBadge
                                  : l10n.syncPendingBadge,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    meal.isSyncFailed
                                        ? Icons.error_outline_rounded
                                        : Icons.cloud_off_outlined,
                                    size: 13,
                                    color: meal.isSyncFailed
                                        ? palette.error
                                        : palette.textSecondary,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    meal.isSyncFailed
                                        ? l10n.syncFailedBadge
                                        : l10n.syncPendingBadge,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: meal.isSyncFailed
                                          ? palette.error
                                          : palette.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${L10nHelpers.formatInt(context, meal.calories)} ${l10n.kcal}',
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
