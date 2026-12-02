import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../l10n/l10n.dart';
import '../../providers/lifestyle_provider.dart';
import '../../services/api_client.dart';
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
            title: Text(sheet.l10n.takePhoto),
            onTap: () => Navigator.pop(sheet, ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: Text(sheet.l10n.chooseFromGallery),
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
  final l10n = context.l10n;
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
      SnackBar(content: Text(L10nHelpers.apiError(l10n, error))),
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
    builder: (sheet) {
      final l10n = sheet.l10n;
      return FractionallySizedBox(
        heightFactor: .9,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          children: [
            Text(
              l10n.recipesFromIngredients,
              style: Theme.of(sheet).textTheme.titleLarge,
            ),
            if (identified.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  '${l10n.iCanSee}: ${identified.join(', ')}',
                  style: TextStyle(color: sheet.palette.textSecondary),
                ),
              ),
            for (final recipe in recipes)
              _GeneratedRecipeCard(recipe: recipe, life: life),
            Text(
              l10n.aiRecipeDisclaimer,
              style: TextStyle(
                color: sheet.palette.textSecondary,
                fontSize: 11,
              ),
            ),
          ],
        ),
      );
    },
  );
}

class _GeneratedRecipeCard extends StatelessWidget {
  const _GeneratedRecipeCard({required this.recipe, required this.life});

  final Map<String, dynamic> recipe;
  final LifestyleProvider life;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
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
              '${recipe['prep_minutes']} ${l10n.minUnit} · ~${recipe['calories_per_serving']} ${l10n.kcal} · P ${recipe['protein_g']}g · C ${recipe['carbs_g']}g · F ${recipe['fat_g']}g',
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
                  SnackBar(content: Text(l10n.ingredientsAddedToast)),
                );
              },
              icon: const Icon(Icons.add_shopping_cart),
              label: Text(l10n.addIngredientsToGrocery),
            ),
          ],
        ),
      ),
    );
  }
}
