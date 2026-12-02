import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../services/api_exception.dart';
import 'app_localizations.dart';

export 'app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

class L10nHelpers {
  L10nHelpers._();

  static String localeTag(BuildContext context) =>
      Localizations.localeOf(context).toLanguageTag();

  static String formatShortDate(BuildContext context, DateTime date) =>
      DateFormat.yMd(localeTag(context)).format(date);

  static String formatDayMonth(BuildContext context, DateTime date) =>
      DateFormat.Md(localeTag(context)).format(date);

  static String formatMediumDate(BuildContext context, DateTime date) =>
      DateFormat.yMMMd(localeTag(context)).format(date);

  static String formatMonthYear(BuildContext context, DateTime date) =>
      DateFormat.yMMMM(localeTag(context)).format(date);

  static String formatTime(BuildContext context, DateTime date) =>
      DateFormat.Hm(localeTag(context)).format(date);

  static String formatDateTime(BuildContext context, DateTime date) =>
      DateFormat.yMMMd(localeTag(context)).add_Hm().format(date);

  static String formatInt(BuildContext context, num value) =>
      NumberFormat.decimalPattern(localeTag(context)).format(value.round());

  static String formatDecimal(
    BuildContext context,
    num value, {
    int decimals = 1,
  }) =>
      NumberFormat.decimalPatternDigits(
        locale: localeTag(context),
        decimalDigits: decimals,
      ).format(value);

  static String apiError(AppLocalizations l10n, Object error) {
    if (error is ApiException) {
      return switch (error.code) {
        'timeout' => l10n.errorTimeout,
        'network' => l10n.errorNetwork,
        'unauthorized' => l10n.errorUnauthorized,
        'rate_limited' => l10n.errorRateLimited,
        _ => l10n.errorDefault,
      };
    }
    final text = error.toString();
    if (text.contains('150 KB')) {
      return l10n.errorImageTooLarge;
    }
    if (text.contains('Profile is not available')) {
      return l10n.errorProfileUnavailable;
    }
    return l10n.errorDefault;
  }

  static String mealType(AppLocalizations l10n, String type) => switch (type) {
        'breakfast' => l10n.breakfast,
        'lunch' => l10n.lunch,
        'dinner' => l10n.dinner,
        _ => l10n.snacks,
      };

  static String goalName(AppLocalizations l10n, String goal) => switch (goal) {
        'lose_weight' => l10n.loseWeight,
        'gain_weight' => l10n.gainWeight,
        'build_muscle' => l10n.buildMuscle,
        _ => l10n.optGoalMaintain,
      };

  static String rateName(AppLocalizations l10n, String rate) => switch (rate) {
        'slow' => l10n.optRateSlow,
        'fast' => l10n.optRateFast,
        _ => l10n.optRateModerate,
      };

  static String moodLabel(AppLocalizations l10n, int mood) => switch (mood) {
        1 => l10n.mood1,
        2 => l10n.mood2,
        3 => l10n.mood3,
        4 => l10n.mood4,
        5 => l10n.mood5,
        _ => l10n.trackFeelings,
      };

  static String servingUnit(AppLocalizations l10n, String unit) =>
      switch (unit) {
        'egg' => l10n.unitEggs,
        'piece' => l10n.unitPieces,
        'serving' => l10n.servingLabel,
        'cup' => l10n.unitCup,
        'tbsp' => l10n.unitTbsp,
        'tsp' => l10n.unitTsp,
        _ => unit,
      };

  static String recipeTerm(AppLocalizations l10n, String value) =>
      switch (value) {
        'Breakfast' => l10n.breakfast,
        'Chicken' => l10n.catChicken,
        'Seafood' => l10n.catSeafood,
        'Lunch' => l10n.lunch,
        'Dinner' => l10n.dinner,
        'Snack' => l10n.catSnack,
        'Dessert' => l10n.catDessert,
        'Salad' => l10n.catSalad,
        'Shake' => l10n.catShake,
        'Soup' => l10n.catSoup,
        'Smoothie' => l10n.catSmoothie,
        'Quickly Prepared' => l10n.prepQuick,
        'On the Go' => l10n.prepOnTheGo,
        'Few Ingredients' => l10n.prepFewIngredients,
        'Baking' => l10n.prepBaking,
        'Casserole' => l10n.prepCasserole,
        'Easy' => l10n.prepEasy,
        'Basic' => l10n.prepBasic,
        'Low Carb' => l10n.dietLowCarb,
        'Low Fat' => l10n.dietLowFat,
        'High Protein' => l10n.dietHighProtein,
        'High Fiber' => l10n.dietHighFiber,
        'Clean Eating' => l10n.dietCleanEating,
        'Ketogenic' => l10n.dietKetogenic,
        'Pescatarian' => l10n.dietPescatarian,
        'Sugar Free' => l10n.dietSugarFree,
        'Lactose Free' => l10n.dietLactoseFree,
        'Gluten Free' => l10n.dietGlutenFree,
        'Detox' => l10n.dietDetox,
        'Vegetables' => l10n.ingVegetables,
        'Fruits' => l10n.ingFruits,
        'Meat' => l10n.ingMeat,
        'Fish' => l10n.ingFish,
        'Sweet' => l10n.ingSweet,
        'Christmas' => l10n.otherChristmas,
        'Vegetarian' => l10n.vegetarian,
        'Vegan' => l10n.vegan,
        'Beginner' => l10n.wizardBeginner,
        'Home cook' => l10n.wizardHomeCook,
        'Confident' => l10n.wizardConfident,
        'I am learning the basics' => l10n.wizardBeginnerSub,
        'I cook familiar meals' => l10n.wizardHomeCookSub,
        'I enjoy trying new techniques' => l10n.wizardConfidentSub,
        'Under 20 min' => l10n.wizardUnder20,
        'Under 45 min' => l10n.wizardUnder45,
        'Any time' => l10n.wizardAnyTime,
        'Quick recipes' => l10n.wizardUnder20Sub,
        'A little more time' => l10n.wizardUnder45Sub,
        'No time limit' => l10n.wizardAnyTimeSub,
        'No preference' => l10n.noPreference,
        'Show all recipes' => l10n.wizardShowAllSub,
        'Plant-forward ideas' => l10n.wizardPlantForwardSub,
        'Plant-based recipes' => l10n.wizardPlantBasedSub,
        _ => value,
      };

  static String recipeFilterGroup(AppLocalizations l10n, String group) =>
      switch (group) {
        'Meals' => l10n.meals,
        'Preparation Method' => l10n.filterGroupPrep,
        'Diets' => l10n.filterGroupDiets,
        'Ingredients' => l10n.ingredients,
        'Other' => l10n.filterGroupOther,
        _ => group,
      };

  static String countryName(AppLocalizations l10n, String country) =>
      switch (country) {
        'American' => l10n.countryAmerican,
        'British' => l10n.countryBritish,
        'Canadian' => l10n.countryCanadian,
        'Chinese' => l10n.countryChinese,
        'Croatian' => l10n.countryCroatian,
        'Dutch' => l10n.countryDutch,
        'Egyptian' => l10n.countryEgyptian,
        'Filipino' => l10n.countryFilipino,
        'French' => l10n.countryFrench,
        'Greek' => l10n.countryGreek,
        'Indian' => l10n.countryIndian,
        'Irish' => l10n.countryIrish,
        'Italian' => l10n.countryItalian,
        'Jamaican' => l10n.countryJamaican,
        'Japanese' => l10n.countryJapanese,
        'Kenyan' => l10n.countryKenyan,
        'Malaysian' => l10n.countryMalaysian,
        'Mexican' => l10n.countryMexican,
        'Moroccan' => l10n.countryMoroccan,
        'Polish' => l10n.countryPolish,
        'Portuguese' => l10n.countryPortuguese,
        'Russian' => l10n.countryRussian,
        'Spanish' => l10n.countrySpanish,
        'Thai' => l10n.countryThai,
        'Tunisian' => l10n.countryTunisian,
        'Turkish' => l10n.countryTurkish,
        'Ukrainian' => l10n.countryUkrainian,
        'Vietnamese' => l10n.countryVietnamese,
        _ => country,
      };
}
