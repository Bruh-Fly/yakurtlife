import 'package:flutter/material.dart';

import '../l10n/l10n.dart';

class OnboardingChoiceOption {
  const OnboardingChoiceOption(this.value, this.title, this.detail, this.icon);

  final String value;
  final String title;
  final String detail;
  final IconData icon;
}

class OnboardingConstants {
  OnboardingConstants._();

  /// Maximum number of question steps (6 with target weight, 5 for maintain)
  /// plus the final plan result screen.
  static const int maxQuestionSteps = 6;
  static const int totalPages = maxQuestionSteps + 1;

  /// Safe defaults for non-TDEE questions removed from onboarding (all editable
  /// later in Settings).
  static const String defaultDiet = 'none';
  static const int defaultMealsPerDay = 3;
  static const String defaultExercise = 'never';
  static const String defaultSleep = '7_8';
  static const String defaultRate = 'moderate';

  static List<OnboardingChoiceOption> goalOptions(AppLocalizations l10n) => [
        OnboardingChoiceOption(
          'lose_weight',
          l10n.loseWeight,
          l10n.optGoalLoseDetail,
          Icons.trending_down_rounded,
        ),
        OnboardingChoiceOption(
          'eat_healthier',
          l10n.optGoalMaintain,
          l10n.optGoalMaintainDetail,
          Icons.balance_rounded,
        ),
        OnboardingChoiceOption(
          'gain_weight',
          l10n.gainWeight,
          l10n.optGoalGainDetail,
          Icons.trending_up_rounded,
        ),
      ];

  static List<OnboardingChoiceOption> rateOptions(AppLocalizations l10n) => [
        OnboardingChoiceOption(
          'slow',
          l10n.optRateSlow,
          l10n.optRateSlowDetail,
          Icons.spa_outlined,
        ),
        OnboardingChoiceOption(
          'moderate',
          l10n.optRateModerate,
          l10n.optRateModerateDetail,
          Icons.directions_walk_outlined,
        ),
        OnboardingChoiceOption(
          'fast',
          l10n.optRateFast,
          l10n.optRateFastDetail,
          Icons.bolt_outlined,
        ),
      ];

  static List<OnboardingChoiceOption> sexOptions(AppLocalizations l10n) => [
        OnboardingChoiceOption(
          'female',
          l10n.female,
          l10n.optSexFemaleDetail,
          Icons.female_rounded,
        ),
        OnboardingChoiceOption(
          'male',
          l10n.male,
          l10n.optSexMaleDetail,
          Icons.male_rounded,
        ),
      ];

  static List<OnboardingChoiceOption> activityOptions(AppLocalizations l10n) =>
      [
        OnboardingChoiceOption(
          'sedentary',
          l10n.sedentary,
          l10n.optActSedentaryDetail,
          Icons.weekend_outlined,
        ),
        OnboardingChoiceOption(
          'light',
          l10n.light,
          l10n.optActLightDetail,
          Icons.directions_walk_outlined,
        ),
        OnboardingChoiceOption(
          'moderate',
          l10n.moderate,
          l10n.optActModerateDetail,
          Icons.directions_bike_outlined,
        ),
        OnboardingChoiceOption(
          'active',
          l10n.active,
          l10n.optActActiveDetail,
          Icons.fitness_center_outlined,
        ),
        OnboardingChoiceOption(
          'very_active',
          l10n.veryActive,
          l10n.optActVeryActiveDetail,
          Icons.bolt_outlined,
        ),
      ];

  static List<OnboardingChoiceOption> dietOptions(AppLocalizations l10n) => [
        OnboardingChoiceOption(
          'none',
          l10n.noPreference,
          l10n.optDietNoneDetail,
          Icons.restaurant_menu_outlined,
        ),
        OnboardingChoiceOption(
          'vegetarian',
          l10n.vegetarian,
          l10n.optDietVegetarianDetail,
          Icons.eco_outlined,
        ),
        OnboardingChoiceOption(
          'vegan',
          l10n.vegan,
          l10n.optDietVeganDetail,
          Icons.spa_outlined,
        ),
        OnboardingChoiceOption(
          'gluten_free',
          l10n.glutenFree,
          l10n.optDietGlutenFreeDetail,
          Icons.grain_outlined,
        ),
        OnboardingChoiceOption(
          'dairy_free',
          l10n.dairyFree,
          l10n.optDietDairyFreeDetail,
          Icons.water_drop_outlined,
        ),
      ];

  static List<OnboardingChoiceOption> mealsOptions(AppLocalizations l10n) => [
        OnboardingChoiceOption(
          '2',
          l10n.optMeals2,
          l10n.optMeals2Detail,
          Icons.looks_two_outlined,
        ),
        OnboardingChoiceOption(
          '3',
          l10n.optMeals3,
          l10n.optMeals3Detail,
          Icons.looks_3_outlined,
        ),
        OnboardingChoiceOption(
          '4',
          l10n.optMeals4,
          l10n.optMeals4Detail,
          Icons.looks_4_outlined,
        ),
        OnboardingChoiceOption(
          '5',
          l10n.optMeals5,
          l10n.optMeals5Detail,
          Icons.more_horiz_rounded,
        ),
      ];

  static List<OnboardingChoiceOption> exerciseOptions(AppLocalizations l10n) =>
      [
        OnboardingChoiceOption(
          'never',
          l10n.optExNever,
          l10n.optExNeverDetail,
          Icons.self_improvement_outlined,
        ),
        OnboardingChoiceOption(
          '1_2',
          l10n.optEx12,
          l10n.optEx12Detail,
          Icons.looks_two_outlined,
        ),
        OnboardingChoiceOption(
          '3_4',
          l10n.optEx34,
          l10n.optEx34Detail,
          Icons.calendar_today_outlined,
        ),
        OnboardingChoiceOption(
          '5_plus',
          l10n.optEx5Plus,
          l10n.optEx5PlusDetail,
          Icons.bolt_outlined,
        ),
      ];

  static List<OnboardingChoiceOption> sleepOptions(AppLocalizations l10n) => [
        OnboardingChoiceOption(
          'less_6',
          l10n.optSleepLess6,
          l10n.optSleepLess6Detail,
          Icons.nights_stay_outlined,
        ),
        OnboardingChoiceOption(
          '6_7',
          l10n.optSleep67,
          l10n.optSleep67Detail,
          Icons.bed_outlined,
        ),
        OnboardingChoiceOption(
          '7_8',
          l10n.optSleep78,
          l10n.optSleep78Detail,
          Icons.bedtime_outlined,
        ),
        OnboardingChoiceOption(
          '8_plus',
          l10n.optSleep8Plus,
          l10n.optSleep8PlusDetail,
          Icons.hotel_outlined,
        ),
      ];
}
