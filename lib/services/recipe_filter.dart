import '../models/recipe.dart';

class RecipeFilter {
  RecipeFilter._();

  static bool matchesSelectedFilters(
    Recipe recipe,
    Map<String, Set<String>> filters,
  ) {
    for (final group in filters.entries) {
      if (group.value.isEmpty) {
        continue;
      }
      if (!group.value
          .any((option) => recipeMatches(recipe, group.key, option))) {
        return false;
      }
    }
    return true;
  }

  static bool recipeMatches(Recipe recipe, String group, String option) {
    final hasIngredientDetails = recipe.ingredients.isNotEmpty;
    final text = <String>[
      recipe.name,
      recipe.sourceName ?? '',
      recipe.category,
      recipe.area,
      ...recipe.tags,
      for (final ingredient in recipe.ingredients) ingredient.$1,
      recipe.instructions,
    ].join(' ').toLowerCase();
    final normalized = option.toLowerCase();

    if (group == 'Meals') {
      return text.contains(normalized);
    }

    if (group == 'Ingredients') {
      const terms = {
        'Vegetables': [
          'vegetable',
          'tomato',
          'potato',
          'carrot',
          'onion',
          'spinach',
          'broccoli',
          'pepper',
          'cucumber',
          'lettuce',
        ],
        'Fruits': [
          'fruit',
          'apple',
          'banana',
          'berry',
          'orange',
          'mango',
          'pineapple',
          'lemon',
        ],
        'Meat': ['chicken', 'beef', 'pork', 'lamb', 'bacon', 'turkey', 'meat'],
        'Fish': ['fish', 'salmon', 'tuna', 'cod', 'shrimp', 'prawn', 'seafood'],
        'Sweet': ['sugar', 'honey', 'chocolate', 'syrup', 'dessert', 'cake'],
      };
      final directMatch =
          terms[option]?.any(text.contains) ?? text.contains(normalized);
      if (directMatch) {
        return true;
      }
      final category = recipe.category.toLowerCase();
      return switch (option) {
        'Vegetables' =>
          ['vegetarian', 'vegan', 'side', 'salad'].any(category.contains),
        'Fruits' || 'Sweet' => category.contains('dessert'),
        'Meat' => ['beef', 'chicken', 'lamb', 'pork'].any(category.contains),
        'Fish' => category.contains('seafood'),
        _ => false,
      };
    }

    if (group == 'Preparation Method') {
      if (option == 'Few Ingredients') {
        return hasIngredientDetails
            ? recipe.ingredients.length <= 5
            : text.contains('simple') || text.contains('easy');
      }
      if (option == 'Quickly Prepared') {
        return text.contains('quick') ||
            text.contains('15 minute') ||
            text.contains('20 minute') ||
            (hasIngredientDetails && recipe.ingredients.length <= 6);
      }
      if (option == 'On the Go') {
        return ['wrap', 'sandwich', 'portable', 'lunchbox'].any(text.contains);
      }
      if (option == 'Baking') {
        return ['bake', 'oven', 'roast'].any(text.contains);
      }
      if (option == 'Casserole') {
        return text.contains('casserole');
      }
      if (option == 'Easy') {
        return text.contains('easy') ||
            (hasIngredientDetails && recipe.ingredients.length <= 6);
      }
      if (option == 'Basic') {
        return hasIngredientDetails
            ? recipe.ingredients.length <= 5
            : text.contains('classic') || text.contains('basic');
      }
    }

    if (group == 'Diets') {
      const meat = [
        'chicken',
        'beef',
        'pork',
        'lamb',
        'bacon',
        'turkey',
        'fish',
        'salmon',
        'tuna',
        'shrimp',
        'prawn',
      ];
      const animal = [
        ...meat,
        'egg',
        'milk',
        'cheese',
        'butter',
        'cream',
        'yogurt',
        'honey',
      ];
      if (option == 'Vegan') {
        return hasIngredientDetails
            ? !animal.any(text.contains)
            : text.contains('vegan');
      }
      if (option == 'Vegetarian') {
        return hasIngredientDetails
            ? !meat.any(text.contains)
            : text.contains('vegetarian') || text.contains('vegan');
      }
      if (option == 'Pescatarian') {
        return !['chicken', 'beef', 'pork', 'lamb', 'bacon', 'turkey']
            .any(text.contains);
      }
      if (option == 'High Protein') {
        return meat.any(text.contains) ||
            ['egg', 'bean', 'lentil', 'tofu'].any(text.contains);
      }
      if (option == 'Low Carb' || option == 'Ketogenic') {
        if (!hasIngredientDetails) {
          return text.contains('keto') ||
              text.contains('low carb') ||
              text.contains('ketogenic');
        }
        return !['rice', 'pasta', 'noodle', 'bread', 'potato', 'sugar']
            .any(text.contains);
      }
      if (option == 'Low Fat') {
        if (!hasIngredientDetails) {
          return text.contains('low fat');
        }
        return !['butter', 'cream', 'oil', 'bacon', 'cheese']
            .any(text.contains);
      }
      if (option == 'Gluten Free') {
        if (!hasIngredientDetails) {
          return text.contains('gluten free');
        }
        return !['wheat', 'flour', 'bread', 'pasta', 'noodle', 'barley']
            .any(text.contains);
      }
      if (option == 'Lactose Free') {
        if (!hasIngredientDetails) {
          return text.contains('lactose free');
        }
        return !['milk', 'cheese', 'butter', 'cream', 'yogurt']
            .any(text.contains);
      }
      if (option == 'Sugar Free') {
        if (!hasIngredientDetails) {
          return text.contains('sugar free');
        }
        return !['sugar', 'honey', 'syrup', 'chocolate'].any(text.contains);
      }
      if (option == 'High Fiber') {
        return ['bean', 'lentil', 'oat', 'vegetable', 'wholegrain']
            .any(text.contains);
      }
      if (option == 'Clean Eating') {
        return ['vegetable', 'fruit', 'wholegrain', 'bean'].any(text.contains);
      }
      if (option == 'Detox') {
        return ['vegetable', 'fruit', 'lemon', 'spinach'].any(text.contains);
      }
    }

    return text.contains(normalized);
  }
}
