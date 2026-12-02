import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../models/recipe.dart';
import '../../providers/lifestyle_provider.dart';
import '../../services/recipe_service.dart';
import '../../theme/app_theme.dart';

Future<void> showRecipeDetailSheet(
  BuildContext context, {
  required Recipe summary,
  required RecipeService recipeService,
  required LifestyleProvider life,
}) async {
  final l10n = context.l10n;
  final source = await recipeService.details(summary.id);
  if (!context.mounted) {
    return;
  }
  if (source == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.recipeDetailsUnavailable)),
    );
    return;
  }
  final language = Localizations.localeOf(context).languageCode;
  var recipe = source;
  var translating = language != 'en';
  var translationFailed = false;
  StateSetter? updateModal;
  BuildContext? modalContext;

  if (translating) {
    unawaited(
      recipeService.localized(source, language).then(
        (localized) {
          recipe = localized;
          translating = false;
          translationFailed = identical(localized, source);
          if (modalContext?.mounted == true) {
            updateModal?.call(() {});
          }
        },
        onError: (_) {
          translating = false;
          translationFailed = true;
          if (modalContext?.mounted == true) {
            updateModal?.call(() {});
          }
        },
      ),
    );
  }

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.palette.surface,
    builder: (sheet) => StatefulBuilder(
      builder: (sheet, setModalState) {
        modalContext = sheet;
        updateModal = setModalState;
        return _RecipeDetailBody(
          recipe: recipe,
          translating: translating,
          translationFailed: translationFailed,
          onAddIngredients: () {
            life.addShoppingItems(
              recipe.ingredients
                  .map((e) => e.$2.isEmpty ? e.$1 : '${e.$1} · ${e.$2}'),
            );
            ScaffoldMessenger.of(sheet).showSnackBar(
              SnackBar(content: Text(sheet.l10n.ingredientsAddedToast)),
            );
          },
        );
      },
    ),
  );
}

class _RecipeDetailBody extends StatelessWidget {
  const _RecipeDetailBody({
    required this.recipe,
    required this.translating,
    required this.translationFailed,
    required this.onAddIngredients,
  });

  final Recipe recipe;
  final bool translating;
  final bool translationFailed;
  final VoidCallback onAddIngredients;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final steps = recipe.instructions
        .split(RegExp(r'\r?\n|(?<=[.!?])\s+(?=[A-Z0-9])'))
        .where((s) => s.trim().isNotEmpty)
        .toList();
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          15,
          20,
          MediaQuery.viewInsetsOf(context).bottom + 20,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (recipe.thumbnail.isNotEmpty)
                Hero(
                  tag: 'recipe_thumb_${recipe.id}',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: CachedNetworkImage(
                      imageUrl: recipe.thumbnail,
                      width: double.infinity,
                      height: 210,
                      fit: BoxFit.cover,
                      memCacheWidth: 900,
                      placeholder: (_, __) => Container(
                        width: double.infinity,
                        height: 210,
                        color: p.surfaceRaised,
                      ),
                      errorWidget: (_, __, ___) => const SizedBox(height: 70),
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              Text(
                recipe.name,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              Text(
                '${L10nHelpers.countryName(l10n, recipe.area)} · ${recipe.category}',
                style: TextStyle(color: p.textSecondary),
              ),
              if (translating || translationFailed) ...[
                const SizedBox(height: 10),
                Text(
                  translating
                      ? l10n.translatingRecipe
                      : l10n.translationUnavailable,
                  style: TextStyle(color: p.textSecondary),
                ),
              ],
              const SizedBox(height: 19),
              Text(
                l10n.ingredients,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              for (final item in recipe.ingredients)
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.circle, color: p.brand, size: 8),
                  title: Text(item.$1),
                  trailing: Text(
                    item.$2,
                    style: TextStyle(color: p.textSecondary),
                  ),
                ),
              const SizedBox(height: 10),
              Text(
                l10n.cookingSteps,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              for (final entry in steps.asMap().entries)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    '${entry.key + 1}. ${entry.value.trim()}',
                    style: const TextStyle(height: 1.4),
                  ),
                ),
              if (recipe.source != null && recipe.source!.isNotEmpty)
                SelectableText(
                  '${l10n.sourceLabel}: ${recipe.source}',
                  style: TextStyle(fontSize: 11, color: p.textSecondary),
                ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onAddIngredients,
                  icon: const Icon(Icons.add_shopping_cart),
                  label: Text(l10n.addIngredientsToBasket),
                ),
              ),
              const SizedBox(height: 9),
              Text(
                l10n.themealdbDetailNote,
                style: TextStyle(color: p.textSecondary, fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
