/// Single source of truth for nutrition thresholds, meal calorie shares,
/// and streak milestones across models, providers, and screens.
abstract final class NutritionConstants {
  static const int minFemaleCalories = 1200;
  static const int minMaleCalories = 1500;
  static const int maxDailyCalories = 6000;

  static const Map<String, double> mealCalorieShares = <String, double>{
    'breakfast': 0.25,
    'lunch': 0.35,
    'dinner': 0.30,
    'snack': 0.10,
  };

  static int mealCalorieGoal(int dailyGoal, String mealType) {
    final share = mealCalorieShares[mealType] ?? mealCalorieShares['snack']!;
    return (dailyGoal * share).round();
  }

  static const List<int> streakMilestones = <int>[3, 7, 14, 30, 60, 100];

  static const Map<int, int> streakMilestoneRewards = <int, int>{
    3: 10,
    7: 25,
    14: 50,
    30: 100,
    60: 200,
    100: 400,
  };
}
