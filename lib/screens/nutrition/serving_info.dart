import '../../models/meal_entry.dart';

class ServingInfo {
  const ServingInfo(
    this.quantity,
    this.unit,
    this.baseGrams,
    this.massPerUnit,
  );

  final double quantity;
  final String unit;
  final double? baseGrams;
  final double? massPerUnit;

  factory ServingInfo.parse(MealEntry meal) {
    final value = meal.serving.trim();
    final quantityMatch = RegExp(
      r'^(\d+(?:[.,]\d+)?)\s*([^,(]*)',
    ).firstMatch(value);
    final quantity = quantityMatch == null
        ? 1.0
        : double.tryParse(quantityMatch.group(1)!.replaceAll(',', '.')) ?? 1;
    var unit = quantityMatch?.group(2)?.trim() ?? '';
    if (unit.isEmpty) {
      unit = 'serving';
    }
    final parenthetical = RegExp(
      r'\((\d+(?:[.,]\d+)?)\s*(g|ml)\)',
      caseSensitive: false,
    ).firstMatch(value);
    final base = meal.servingGrams ??
        (parenthetical == null
            ? null
            : double.tryParse(parenthetical.group(1)!.replaceAll(',', '.')));
    final massPerUnit = base == null || quantity <= 0 ? null : base / quantity;
    final lower = unit.toLowerCase();
    if (lower == 'grams' || lower == 'gram') {
      unit = 'g';
    }
    if (lower == 'milliliters' || lower == 'milliliter' || lower == 'ml') {
      unit = 'mL';
    }
    if (lower == 'eggs') {
      unit = 'egg';
    }
    if (lower == 'pieces') {
      unit = 'piece';
    }
    if (lower == 'cups') {
      unit = 'cup';
    }
    if (lower == 'tablespoons' || lower == 'tablespoon') {
      unit = 'tbsp';
    }
    if (lower == 'teaspoons' || lower == 'teaspoon') {
      unit = 'tsp';
    }
    if (lower == 'ounce' || lower == 'ounces') {
      unit = 'oz';
    }
    if (lower == 'whole' || lower == 'wholes') {
      final name = meal.name.toLowerCase();
      if (RegExp(r'\b(egg|eggs)\b').hasMatch(name)) {
        unit = 'egg';
      } else if (RegExp(
        r'\b(apple|banana|orange|pear|peach|avocado)\b',
      ).hasMatch(name)) {
        unit = 'piece';
      }
    }
    return ServingInfo(quantity, unit, base, massPerUnit);
  }

  List<String> availableUnits(String mealName) {
    final name = mealName.toLowerCase();
    final originalUnit = unit.toLowerCase();
    final isEgg =
        RegExp(r'\b(egg|eggs)\b').hasMatch(name) || originalUnit == 'egg';
    final isDrink = RegExp(
          r'\b(coffee|tea|water|milk|juice|smoothie|drink|latte|soda)\b',
        ).hasMatch(name) ||
        originalUnit == 'cup' ||
        originalUnit == 'ml';
    final isFruit = RegExp(
      r'\b(apple|banana|orange|pear|peach|avocado)\b',
    ).hasMatch(name);
    final preferred = isEgg
        ? ['egg', 'g']
        : isDrink
            ? ['mL', 'cup']
            : isFruit
                ? ['piece', 'g']
                : ['g', 'serving'];
    return [
      if (!preferred.contains(unit)) unit,
      ...preferred,
    ];
  }

  double factorFor(String targetUnit, String mealName) {
    final normalized = targetUnit.toLowerCase();
    if (normalized == 'g' || normalized == 'ml') return 1;
    if (normalized == 'cup') return 237;
    if (normalized == 'tbsp' || normalized == 'tablespoon') return 15;
    if (normalized == 'tsp' || normalized == 'teaspoon') return 5;
    if (normalized == 'oz') return 28.35;
    if (normalized == 'egg') return massPerUnit ?? 47;
    if (normalized == 'piece') return massPerUnit ?? fruitWeight(mealName);
    if (normalized == 'serving') return massPerUnit ?? 100;
    return massPerUnit ?? 100;
  }

  static bool isMassUnit(String unit) => unit.toLowerCase() == 'g';

  static bool isVolumeUnit(String unit) =>
      const ['ml', 'cup', 'tbsp', 'tsp'].contains(unit.toLowerCase());

  static double fruitWeight(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('banana')) return 118;
    if (lower.contains('apple')) return 182;
    if (lower.contains('orange')) return 130;
    if (lower.contains('pear')) return 178;
    if (lower.contains('peach')) return 150;
    if (lower.contains('avocado')) return 150;
    return 100;
  }

  static String formatQuantity(double value) => value == value.roundToDouble()
      ? value.round().toString()
      : value.toStringAsFixed(1);
}
