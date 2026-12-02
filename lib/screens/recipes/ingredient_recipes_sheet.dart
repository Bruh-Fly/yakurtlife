import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../providers/lifestyle_provider.dart';
import '../../services/api_client.dart';
import '../../services/api_exception.dart';
import '../../services/app_text.dart';
import '../../theme/app_theme.dart';

Future<void> pickAndGenerateRecipesFromPhoto(
  BuildContext context, {
  required LifestyleProvider life,
  required ValueChanged<bool> onBusyChanged,
}) async {
  final source = await showModalBottomSheet<ImageSource>(
    context: context,
    builder: (sheet) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.camera_alt_outlined),
            title: Text(sheet.tr('Take a photo', 'Chụp ảnh')),
            onTap: () => Navigator.pop(sheet, ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: Text(sheet.tr('Choose from gallery', 'Chọn từ thư viện')),
            onTap: () => Navigator.pop(sheet, ImageSource.gallery),
          ),
        ],
      ),
    ),
  );
  if (source == null || !context.mounted) {
    return;
  }
  final api = context.read<ApiClient>();
  final language = Localizations.localeOf(context).languageCode;
  final messenger = ScaffoldMessenger.of(context);
  final image = await ImagePicker().pickImage(
    source: source,
    imageQuality: 84,
    maxWidth: 1600,
    maxHeight: 1600,
  );
  if (image == null) {
    return;
  }
  onBusyChanged(true);
  try {
    final result = await api.generateRecipesFromIngredients(
      File(image.path),
      language: language,
    );
    if (!context.mounted) {
      return;
    }
    final ingredients =
        (result['identified_ingredients'] as List<dynamic>? ?? [])
            .map((v) => v.toString())
            .toList();
    final recipes = (result['recipes'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .toList();
    await showGeneratedRecipesSheet(
      context,
      life: life,
      identified: ingredients,
      recipes: recipes,
    );
  } catch (error) {
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          ApiException.userMessageFor(error, languageCode: language),
        ),
      ),
    );
  } finally {
    onBusyChanged(false);
  }
}

Future<void> showGeneratedRecipesSheet(
  BuildContext context, {
  required LifestyleProvider life,
  required List<String> identified,
  required List<Map<String, dynamic>> recipes,
}) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheet) => FractionallySizedBox(
      heightFactor: .9,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: [
          Text(
            sheet.tr(
              'Recipes from your ingredients',
              'Món ăn từ nguyên liệu của bạn',
            ),
            style: Theme.of(sheet).textTheme.titleLarge,
          ),
          if (identified.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                '${sheet.tr('I can see', 'Nhận diện được')}: ${identified.join(', ')}',
                style: TextStyle(color: sheet.palette.textSecondary),
              ),
            ),
          for (final recipe in recipes)
            _GeneratedRecipeCard(recipe: recipe, life: life),
          Text(
            sheet.tr(
              'Nutrition is an AI estimate. Double-check ingredients and cooking instructions before preparing.',
              'Dinh dưỡng do AI ước tính. Hãy kiểm tra nguyên liệu và cách nấu trước khi thực hiện.',
            ),
            style: TextStyle(
              color: sheet.palette.textSecondary,
              fontSize: 11,
            ),
          ),
        ],
      ),
    ),
  );
}

class _GeneratedRecipeCard extends StatelessWidget {
  const _GeneratedRecipeCard({required this.recipe, required this.life});

  final Map<String, dynamic> recipe;
  final LifestyleProvider life;

  @override
  Widget build(BuildContext context) {
    final ingredients = (recipe['ingredients'] as List<dynamic>? ?? [])
        .map((value) => value.toString())
        .toList();
    final instructions = (recipe['instructions'] as List<dynamic>? ?? [])
        .map((value) => value.toString())
        .toList();
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              recipe['name']?.toString() ?? '',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(recipe['description']?.toString() ?? ''),
            const SizedBox(height: 8),
            Text(
              '${recipe['prep_minutes']} min · ~${recipe['calories_per_serving']} kcal · P ${recipe['protein_g']}g · C ${recipe['carbs_g']}g · F ${recipe['fat_g']}g',
              style: TextStyle(
                color: context.palette.textSecondary,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 8),
            for (final ingredient in ingredients) Text('• $ingredient'),
            const SizedBox(height: 8),
            for (final step in instructions.asMap().entries)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text('${step.key + 1}. ${step.value}'),
              ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {
                life.addShoppingItems(ingredients);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      context.tr(
                        'Ingredients added to your grocery list.',
                        'Đã thêm nguyên liệu vào danh sách mua sắm.',
                      ),
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.add_shopping_cart),
              label: Text(
                context.tr(
                  'Add ingredients to grocery list',
                  'Thêm nguyên liệu vào danh sách mua sắm',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
