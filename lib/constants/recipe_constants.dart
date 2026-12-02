import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class RecipeConstants {
  RecipeConstants._();

  static const List<(String, String)> popularCategories = [
    ('Breakfast', '☕'),
    ('Chicken', '🍗'),
    ('Seafood', '🐟'),
    ('Vegetarian', '🥗'),
    ('Vegan', '🌱'),
  ];

  static const Map<String, List<String>> filterOptions = {
    'Meals': [
      'Breakfast',
      'Lunch',
      'Dinner',
      'Snack',
      'Dessert',
      'Salad',
      'Shake',
      'Soup',
      'Smoothie',
    ],
    'Preparation Method': [
      'Quickly Prepared',
      'On the Go',
      'Few Ingredients',
      'Baking',
      'Casserole',
      'Easy',
      'Basic',
    ],
    'Diets': [
      'Vegetarian',
      'Vegan',
      'Low Carb',
      'Low Fat',
      'High Protein',
      'High Fiber',
      'Clean Eating',
      'Ketogenic',
      'Pescatarian',
      'Sugar Free',
      'Lactose Free',
      'Gluten Free',
      'Detox',
    ],
    'Ingredients': ['Vegetables', 'Fruits', 'Meat', 'Fish', 'Sweet'],
    'Other': ['Christmas'],
  };

  static IconData filterIcon(String option) => switch (option) {
        'Breakfast' => Icons.free_breakfast_rounded,
        'Lunch' => Icons.lunch_dining_rounded,
        'Dinner' => Icons.dinner_dining_rounded,
        'Snack' || 'Fruits' || 'Sweet' => Icons.emoji_food_beverage_rounded,
        'Dessert' => Icons.cake_rounded,
        'Salad' || 'Vegetables' => Icons.eco_rounded,
        'Shake' || 'Smoothie' => Icons.blender_rounded,
        'Soup' => Icons.soup_kitchen_rounded,
        'Quickly Prepared' || 'Easy' => Icons.timer_rounded,
        'On the Go' => Icons.directions_run_rounded,
        'Few Ingredients' => Icons.shopping_basket_rounded,
        'Baking' => Icons.bakery_dining_rounded,
        'Casserole' => Icons.ramen_dining_rounded,
        'Basic' => Icons.restaurant_menu_rounded,
        'Vegetarian' ||
        'Vegan' ||
        'Clean Eating' ||
        'Detox' =>
          Icons.spa_rounded,
        'Low Carb' || 'Ketogenic' => Icons.energy_savings_leaf_rounded,
        'Low Fat' => Icons.monitor_weight_rounded,
        'High Protein' => Icons.fitness_center_rounded,
        'High Fiber' => Icons.grass_rounded,
        'Pescatarian' || 'Fish' => Icons.set_meal_rounded,
        'Sugar Free' => Icons.no_food_rounded,
        'Lactose Free' => Icons.water_drop_rounded,
        'Gluten Free' => Icons.grain_rounded,
        'Meat' => Icons.kebab_dining_rounded,
        'Christmas' => Icons.celebration_rounded,
        _ => Icons.restaurant_rounded,
      };

  static Color filterIconColor(String option, AppPalette p) => switch (option) {
        'Breakfast' || 'Dessert' || 'Sweet' || 'Christmas' => p.categoryWarm,
        'Lunch' ||
        'Dinner' ||
        'Meat' ||
        'Fish' ||
        'Pescatarian' =>
          p.categoryCoral,
        'Vegan' ||
        'Vegetarian' ||
        'Vegetables' ||
        'Salad' ||
        'Clean Eating' ||
        'Detox' =>
          p.categoryGreen,
        'Low Carb' ||
        'Low Fat' ||
        'Sugar Free' ||
        'Gluten Free' ||
        'Lactose Free' =>
          p.categoryBlue,
        'High Protein' || 'High Fiber' || 'Ketogenic' => p.categoryPurple,
        _ => p.categoryNeutral,
      };
}
