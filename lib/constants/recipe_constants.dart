import 'package:flutter/material.dart';

import '../services/app_text.dart';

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

  static Color filterIconColor(String option) => switch (option) {
        'Breakfast' ||
        'Dessert' ||
        'Sweet' ||
        'Christmas' =>
          const Color(0xFFE59A22),
        'Lunch' ||
        'Dinner' ||
        'Meat' ||
        'Fish' ||
        'Pescatarian' =>
          const Color(0xFFEF6C5B),
        'Vegan' ||
        'Vegetarian' ||
        'Vegetables' ||
        'Salad' ||
        'Clean Eating' ||
        'Detox' =>
          const Color(0xFF42A879),
        'Low Carb' ||
        'Low Fat' ||
        'Sugar Free' ||
        'Gluten Free' ||
        'Lactose Free' =>
          const Color(0xFF4B9DC7),
        'High Protein' ||
        'High Fiber' ||
        'Ketogenic' =>
          const Color(0xFF9270C9),
        _ => const Color(0xFF68858B),
      };

  static String recipeVietnamese(String value) => switch (value) {
        'Breakfast' => 'Bữa sáng',
        'Chicken' => 'Món gà',
        'Seafood' => 'Hải sản',
        'Lunch' => 'Bữa trưa',
        'Dinner' => 'Bữa tối',
        'Snack' => 'Ăn nhẹ',
        'Dessert' => 'Tráng miệng',
        'Salad' => 'Salad',
        'Shake' => 'Sinh tố',
        'Soup' => 'Súp',
        'Smoothie' => 'Sinh tố',
        'Quickly Prepared' => 'Chuẩn bị nhanh',
        'On the Go' => 'Mang đi',
        'Few Ingredients' => 'Ít nguyên liệu',
        'Baking' => 'Nướng',
        'Casserole' => 'Đút lò',
        'Easy' => 'Dễ làm',
        'Basic' => 'Cơ bản',
        'Low Carb' => 'Ít tinh bột',
        'Low Fat' => 'Ít chất béo',
        'High Protein' => 'Nhiều đạm',
        'High Fiber' => 'Nhiều chất xơ',
        'Clean Eating' => 'Ăn lành mạnh',
        'Ketogenic' => 'Keto',
        'Pescatarian' => 'Ăn chay có cá',
        'Sugar Free' => 'Không đường',
        'Lactose Free' => 'Không lactose',
        'Gluten Free' => 'Không gluten',
        'Detox' => 'Thanh lọc',
        'Vegetables' => 'Rau củ',
        'Fruits' => 'Trái cây',
        'Meat' => 'Thịt',
        'Fish' => 'Cá',
        'Sweet' => 'Đồ ngọt',
        'Christmas' => 'Giáng sinh',
        'Vegetarian' => 'Món chay',
        'Vegan' => 'Thuần chay',
        'Beginner' => 'Mới bắt đầu',
        'Home cook' => 'Nấu ăn gia đình',
        'Confident' => 'Tự tin nấu ăn',
        'I am learning the basics' => 'Tôi đang học những điều cơ bản',
        'I cook familiar meals' => 'Tôi nấu các món quen thuộc',
        'I enjoy trying new techniques' => 'Tôi thích thử kỹ thuật mới',
        'Under 20 min' => 'Dưới 20 phút',
        'Under 45 min' => 'Dưới 45 phút',
        'Any time' => 'Không giới hạn thời gian',
        'Quick recipes' => 'Công thức nhanh',
        'A little more time' => 'Có thể nấu lâu hơn',
        'No time limit' => 'Không giới hạn thời gian',
        'No preference' => 'Không có yêu cầu',
        'Show all recipes' => 'Hiển thị mọi công thức',
        'Plant-forward ideas' => 'Ưu tiên món nhiều thực vật',
        'Plant-based recipes' => 'Công thức thuần thực vật',
        _ => value,
      };

  static String filterGroupVietnamese(String group) => switch (group) {
        'Meals' => 'Bữa ăn',
        'Preparation Method' => 'Cách chuẩn bị',
        'Diets' => 'Chế độ ăn',
        'Ingredients' => 'Nguyên liệu',
        'Other' => 'Khác',
        _ => group,
      };

  static String countryLabel(BuildContext context, String country) {
    final vietnamese = switch (country) {
      'American' => 'Mỹ',
      'British' => 'Anh',
      'Canadian' => 'Canada',
      'Chinese' => 'Trung Quốc',
      'Croatian' => 'Croatia',
      'Dutch' => 'Hà Lan',
      'Egyptian' => 'Ai Cập',
      'Filipino' => 'Philippines',
      'French' => 'Pháp',
      'Greek' => 'Hy Lạp',
      'Indian' => 'Ấn Độ',
      'Irish' => 'Ireland',
      'Italian' => 'Ý',
      'Jamaican' => 'Jamaica',
      'Japanese' => 'Nhật Bản',
      'Kenyan' => 'Kenya',
      'Malaysian' => 'Malaysia',
      'Mexican' => 'Mexico',
      'Moroccan' => 'Maroc',
      'Polish' => 'Ba Lan',
      'Portuguese' => 'Bồ Đào Nha',
      'Russian' => 'Nga',
      'Spanish' => 'Tây Ban Nha',
      'Thai' => 'Thái Lan',
      'Tunisian' => 'Tunisia',
      'Turkish' => 'Thổ Nhĩ Kỳ',
      'Ukrainian' => 'Ukraine',
      'Vietnamese' => 'Việt Nam',
      _ => country,
    };
    return context.tr(country, vietnamese);
  }
}
