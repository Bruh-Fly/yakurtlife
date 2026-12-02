import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../providers/app_provider.dart';
import '../providers/lifestyle_provider.dart';
import '../services/share_card_service.dart';
import '../theme/app_theme.dart';
import '../widgets/guest_sign_in_dialog.dart';
import 'camera_screen.dart';
import 'track_food_screen.dart';

class DaySummaryScreen extends StatefulWidget {
  const DaySummaryScreen({
    super.key,
    required this.date,
    this.initialMealType = 'breakfast',
  });

  final DateTime date;
  final String initialMealType;

  @override
  State<DaySummaryScreen> createState() => _DaySummaryScreenState();
}

class _DaySummaryScreenState extends State<DaySummaryScreen> {
  late String _meal = widget.initialMealType;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Consumer2<AppProvider, LifestyleProvider>(
      builder: (context, app, life, _) {
        final meals = app.mealsForDate(widget.date);
        final kcal = meals.fold<int>(0, (s, m) => s + m.calories);
        final protein = meals.fold<double>(0, (s, m) => s + m.protein);
        final carbs = meals.fold<double>(0, (s, m) => s + m.carbs);
        final fat = meals.fold<double>(0, (s, m) => s + m.fat);
        final now = DateTime.now();
        final burned = DateUtils.isSameDay(widget.date, now)
            ? life.activityCaloriesToday
            : 0;
        final selectedMeals = meals.where((m) => m.mealType == _meal).toList();
        final mealCalories =
            selectedMeals.fold<int>(0, (s, m) => s + m.calories);
        final mealProtein =
            selectedMeals.fold<double>(0, (s, m) => s + m.protein);
        final mealCarbs = selectedMeals.fold<double>(0, (s, m) => s + m.carbs);
        final mealFat = selectedMeals.fold<double>(0, (s, m) => s + m.fat);
        final photoPaths =
            selectedMeals.map((m) => m.imagePath).whereType<String>().toList();
        final photoPath = photoPaths.isEmpty ? null : photoPaths.first;
        final formattedDate = L10nHelpers.formatShortDate(context, widget.date);

        return Scaffold(
          backgroundColor: p.background,
          appBar: AppBar(title: Text(formattedDate)),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              Text(
                L10nHelpers.mealType(l10n, _meal),
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: () {
                  if (app.isGuestMode) {
                    showGuestSignInDialog(
                      context,
                      featureName: l10n.guestFeatureAiScan,
                    );
                    return;
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => CameraScreen(mealType: _meal),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(22),
                child: Container(
                  height: 190,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: p.brandSoft,
                    border: Border.all(color: p.outline),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (photoPath != null)
                        Image.file(
                          File(photoPath),
                          fit: BoxFit.cover,
                          cacheWidth: 900,
                          errorBuilder: (_, __, ___) =>
                              _mealEmojiFallback(_meal),
                        )
                      else
                        _mealEmojiFallback(_meal),
                      PositionedDirectional(
                        end: 12,
                        bottom: 12,
                        child: CircleAvatar(
                          backgroundColor: p.surface,
                          child: Icon(
                            Icons.camera_alt_outlined,
                            color: p.brand,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              _panel(
                p,
                Row(
                  children: [
                    Expanded(
                      child: _mealStat(
                        l10n.calories,
                        '${L10nHelpers.formatInt(context, mealCalories)} ${l10n.kcal}',
                      ),
                    ),
                    Expanded(
                      child: _mealStat(
                        l10n.carbs,
                        '${L10nHelpers.formatDecimal(context, mealCarbs)} g',
                      ),
                    ),
                    Expanded(
                      child: _mealStat(
                        l10n.protein,
                        '${L10nHelpers.formatDecimal(context, mealProtein)} g',
                      ),
                    ),
                    Expanded(
                      child: _mealStat(
                        l10n.fat,
                        '${L10nHelpers.formatDecimal(context, mealFat)} g',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              Text(l10n.goal, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 10),
              _panel(
                p,
                Column(
                  children: [
                    _bar(
                      p,
                      l10n.calories,
                      kcal.toDouble(),
                      app.calorieGoal.toDouble(),
                      l10n.kcal,
                    ),
                    _bar(p, l10n.carbs, carbs, app.carbsGoal, 'g'),
                    _bar(p, l10n.protein, protein, app.proteinGoal, 'g'),
                    _bar(p, l10n.fat, fat, app.fatGoal, 'g'),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              Text(l10n.meals, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 10),
              _panel(
                p,
                Wrap(
                  spacing: 7,
                  runSpacing: 7,
                  children: [
                    for (final x in const [
                      ('breakfast', '☕'),
                      ('lunch', '🍜'),
                      ('dinner', '🥗'),
                      ('snack', '🍎'),
                    ])
                      ChoiceChip(
                        selected: _meal == x.$1,
                        label: Text(
                          '${x.$2} ${L10nHelpers.mealType(l10n, x.$1)}',
                        ),
                        onSelected: (_) => setState(() => _meal = x.$1),
                        selectedColor: p.brandSoft,
                        side: BorderSide(
                          color: _meal == x.$1 ? p.brand : p.outline,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              for (final m in selectedMeals)
                _panel(
                  p,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Hero(
                            tag: 'meal_thumb_${m.id}',
                            child: m.imagePath != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(14),
                                    child: Image.file(
                                      File(m.imagePath!),
                                      width: 76,
                                      height: 76,
                                      fit: BoxFit.cover,
                                      cacheWidth: 200,
                                      errorBuilder: (_, __, ___) =>
                                          _smallEmojiFallback(p, m.name),
                                    ),
                                  )
                                : _smallEmojiFallback(p, m.name),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  m.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 17,
                                  ),
                                ),
                                Text(
                                  m.serving,
                                  style: TextStyle(color: p.textSecondary),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${L10nHelpers.formatInt(context, m.calories)} ${l10n.kcal}',
                                  style: TextStyle(
                                    color: p.brand,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      _fact(
                        p,
                        l10n.protein,
                        '${L10nHelpers.formatDecimal(context, m.protein)} g',
                      ),
                      _fact(
                        p,
                        l10n.carbs,
                        '${L10nHelpers.formatDecimal(context, m.carbs)} g',
                      ),
                      _fact(
                        p,
                        l10n.totalFat,
                        '${L10nHelpers.formatDecimal(context, m.fat)} g',
                      ),
                    ],
                  ),
                ),
              if (selectedMeals.isEmpty)
                _panel(
                  p,
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Text(l10n.noMealsForSlot),
                  ),
                ),
              if (selectedMeals.isEmpty)
                ElevatedButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => TrackFoodScreen(mealType: _meal),
                    ),
                  ),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.trackNow),
                )
              else ...[
                OutlinedButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => TrackFoodScreen(mealType: _meal),
                    ),
                  ),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.addMore),
                ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () => ShareCardService.shareMeal(
                    context: context,
                    title:
                        '${L10nHelpers.mealType(l10n, _meal)} · $formattedDate',
                    meals: selectedMeals,
                    imagePath: photoPath,
                  ),
                  icon: const Icon(Icons.ios_share),
                  label: Text(l10n.shareToApps),
                ),
              ],
              const SizedBox(height: 24),
              Text(
                l10n.nutritionInfo,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              _panel(
                p,
                Column(
                  children: [
                    _fact(
                      p,
                      l10n.calories,
                      '${L10nHelpers.formatInt(context, kcal)} ${l10n.kcal}',
                    ),
                    _fact(
                      p,
                      l10n.protein,
                      '${L10nHelpers.formatDecimal(context, protein)} g',
                    ),
                    _fact(
                      p,
                      l10n.carbs,
                      '${L10nHelpers.formatDecimal(context, carbs)} g',
                    ),
                    _fact(
                      p,
                      l10n.totalFat,
                      '${L10nHelpers.formatDecimal(context, fat)} g',
                    ),
                    _fact(
                      p,
                      l10n.activityCaloriesBurned,
                      '${L10nHelpers.formatInt(context, burned)} ${l10n.kcal}',
                    ),
                    _fact(
                      p,
                      l10n.remainingCalories,
                      '${L10nHelpers.formatInt(context, (app.calorieGoal - kcal).clamp(0, 99999))} ${l10n.kcal}',
                    ),
                  ],
                ),
              ),
              if (meals.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    l10n.noNutritionDataDay,
                    style: TextStyle(color: p.textSecondary),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _mealEmojiFallback(String meal) => Center(
        child: Text(
          meal == 'breakfast'
              ? '☕'
              : meal == 'lunch'
                  ? '🍜'
                  : meal == 'dinner'
                      ? '🥗'
                      : '🍎',
          style: const TextStyle(fontSize: 74),
        ),
      );

  Widget _smallEmojiFallback(AppPalette p, String name) => Container(
        width: 76,
        height: 76,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: p.brandSoft,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(foodEmoji(name), style: const TextStyle(fontSize: 32)),
      );

  Widget _mealStat(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style:
                  TextStyle(color: context.palette.textSecondary, fontSize: 11),
            ),
          ],
        ),
      );

  Widget _panel(AppPalette p, Widget child) => Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: p.surface,
          border: Border.all(color: p.outline),
          borderRadius: BorderRadius.circular(20),
        ),
        child: child,
      );

  Widget _bar(
    AppPalette p,
    String label,
    double value,
    double goal,
    String unit,
  ) {
    final progress = goal <= 0 ? 0.0 : (value / goal).clamp(0.0, 1.0);
    String fmt(double v) => v % 1 == 0
        ? L10nHelpers.formatInt(context, v)
        : L10nHelpers.formatDecimal(context, v);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(label, style: TextStyle(color: p.textSecondary)),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  '${fmt(value)} / ${fmt(goal)} $unit',
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            borderRadius: BorderRadius.circular(8),
            color: p.brand,
            backgroundColor: p.surfaceRaised,
          ),
        ],
      ),
    );
  }

  Widget _fact(AppPalette p, String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: Text(label, style: TextStyle(color: p.textSecondary)),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                value,
                textAlign: TextAlign.end,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      );
}
