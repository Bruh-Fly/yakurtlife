import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/user_profile.dart';
import '../providers/app_provider.dart';
import '../providers/lifestyle_provider.dart';
import '../services/sync_queue_service.dart';
import '../theme/app_theme.dart';
import '../widgets/guest_sign_in_dialog.dart';
import '../widgets/meal_card.dart';
import '../widgets/motion_widgets.dart';
import 'day_summary_screen.dart';
import 'today/today_dialogs.dart';
import 'today/today_lifestyle_section.dart';
import 'today/today_nutrition_section.dart';
import 'today/today_summary_section.dart';
import 'today/today_sync_banner.dart';

class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key});

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  late DateTime _selectedDate = _day(DateTime.now());
  bool _guestBannerDismissed = false;

  static DateTime _day(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final p = context.palette;
        final life = context.watch<LifestyleProvider>();
        final meals = provider.mealsForDate(_selectedDate);
        final calories = meals.fold<int>(0, (sum, meal) => sum + meal.calories);
        final protein =
            meals.fold<double>(0, (sum, meal) => sum + meal.protein);
        final carbs = meals.fold<double>(0, (sum, meal) => sum + meal.carbs);
        final fat = meals.fold<double>(0, (sum, meal) => sum + meal.fat);
        final remaining = (provider.calorieGoal - calories).clamp(0, 99999);
        final isToday = _selectedDate == _day(DateTime.now());
        final burned = isToday ? life.activityCaloriesToday : 0;
        final switchDuration =
            motionDuration(context, const Duration(milliseconds: 220));

        return SafeArea(
          bottom: false,
          child: RefreshIndicator(
            color: p.brand,
            backgroundColor: p.surface,
            onRefresh: () => _refreshToday(context, provider, life),
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              slivers: [
                SliverToBoxAdapter(
                  child: TodayHeader(
                    dateLabel: _dateLabel(context, _selectedDate),
                    selectedDate: _selectedDate,
                    currentStreak: provider.currentStreak,
                    diamonds: provider.diamonds,
                    onPickDate: _pickDate,
                  ),
                ),
                if (provider.isGuestMode && !_guestBannerDismissed)
                  SliverToBoxAdapter(
                    child: GuestBackupBanner(
                      onDismiss: () =>
                          setState(() => _guestBannerDismissed = true),
                    ),
                  ),
                const SliverToBoxAdapter(child: TodaySyncBanner()),
                SliverToBoxAdapter(
                  child: AnimatedSwitcher(
                    duration: switchDuration,
                    child: Column(
                      key: ValueKey(_selectedDate.toIso8601String()),
                      children: [
                        TodaySummaryCard(
                          selectedDate: _selectedDate,
                          calories: calories,
                          calorieGoal: provider.calorieGoal,
                          remaining: remaining,
                          burned: burned,
                          carbs: carbs,
                          carbsGoal: provider.carbsGoal,
                          protein: protein,
                          proteinGoal: provider.proteinGoal,
                          fat: fat,
                          fatGoal: provider.fatGoal,
                          onOpenSummary: () => _openDaySummary(context),
                        ),
                        TodayNutritionSection(
                          selectedDate: _selectedDate,
                          meals: meals,
                          calorieGoal: provider.calorieGoal,
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: MeasurementsCard(
                    life: life,
                    onAdjust: (delta) =>
                        _adjustWeight(context, life, provider, delta),
                    onGoal: () => TodayDialogs.editWeightGoal(context, life),
                  ),
                ),
                const SliverToBoxAdapter(child: FastingPromoCard()),
                SliverToBoxAdapter(child: WaterCard(life: life)),
                SliverToBoxAdapter(
                  child: ActivityCard(
                    life: life,
                    onAddActivity: () =>
                        TodayDialogs.addActivity(context, life),
                    onConnectHealth: () =>
                        TodayDialogs.connectHealth(context, life),
                    onEditSteps: () => TodayDialogs.editSteps(context, life),
                  ),
                ),
                SliverToBoxAdapter(
                  child: MoodNoteCard(
                    life: life,
                    onEditNote: () => TodayDialogs.editNote(context, life),
                  ),
                ),
                SliverToBoxAdapter(
                  child: _buildDiaryHeader(context, p, meals.length),
                ),
                if (meals.isEmpty)
                  SliverToBoxAdapter(child: TodayEmptyMeals(isToday: isToday))
                else
                  SliverList.builder(
                    itemCount: meals.length,
                    itemBuilder: (context, index) => MealCard(
                      meal: meals[index],
                      onDelete: () =>
                          _deleteMeal(context, provider, meals[index].id),
                    ),
                  ),
                const SliverPadding(padding: EdgeInsets.only(bottom: 112)),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _refreshToday(
    BuildContext context,
    AppProvider provider,
    LifestyleProvider life,
  ) async {
    if (provider.isGuestMode) {
      await provider.reloadFromLocal();
      await life.init();
      return;
    }
    final queue = context.read<SyncQueueService?>();
    if (queue != null) {
      await queue.flush(forceDue: true);
    }
    await Future.wait([
      provider.refreshMealsFromBackend(),
      provider.refreshRewards(),
      life.refreshWeightsFromBackend(),
    ]);
  }

  Widget _buildDiaryHeader(BuildContext context, AppPalette p, int count) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 27, 22, 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              l10n.foodDiary,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontSize: 17),
            ),
          ),
          Text(
            l10n.foodsCount(count),
            style: TextStyle(color: p.textSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Future<bool> _deleteMeal(
    BuildContext context,
    AppProvider provider,
    String id,
  ) async {
    final l10n = context.l10n;
    try {
      await provider.deleteMeal(id);
      return true;
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.couldNotDeleteMeal)),
        );
      }
      return false;
    }
  }

  Future<void> _pickDate() async {
    final today = _day(DateTime.now());
    final chosen = await showDatePicker(
      context: context,
      initialDate: _selectedDate.isAfter(today) ? today : _selectedDate,
      firstDate: DateTime(2010),
      lastDate: today,
      helpText: context.l10n.chooseDiaryDate,
    );
    if (chosen != null && mounted) {
      setState(() => _selectedDate = _day(chosen));
    }
  }

  void _openDaySummary(BuildContext context) => Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) => DaySummaryScreen(date: _selectedDate),
        ),
      );

  Future<void> _adjustWeight(
    BuildContext context,
    LifestyleProvider life,
    AppProvider app,
    double delta,
  ) async {
    await life.adjustWeight(delta);
    final target = life.recalculatedCalorieTarget;
    await app.updateCalorieGoal(target);
    final macros = UserProfile.calculateMacros(target, life.weightGoal);
    await app.updateMacroGoals(
      protein: macros['protein']!,
      carbs: macros['carbs']!,
      fat: macros['fat']!,
    );
  }

  String _dateLabel(BuildContext context, DateTime date) {
    final today = _day(DateTime.now());
    if (date == today) {
      return context.l10n.today;
    }
    if (date == today.subtract(const Duration(days: 1))) {
      return context.l10n.yesterday;
    }
    return L10nHelpers.formatDayMonth(context, date);
  }
}
