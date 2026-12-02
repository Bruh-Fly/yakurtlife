import 'package:flutter/material.dart';

import '../../constants/recipe_constants.dart';
import '../../models/recipe.dart';
import '../../services/app_text.dart';
import '../../theme/app_theme.dart';

class RecipeTile extends StatelessWidget {
  const RecipeTile({
    super.key,
    required this.recipe,
    required this.fallbackArea,
    required this.isFavorite,
    required this.onTap,
    required this.onToggleFavorite,
  });

  final Recipe recipe;
  final String fallbackArea;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return LayoutBuilder(
      builder: (context, constraints) {
        final imageWidth =
            (constraints.maxWidth * .32).clamp(104.0, 128.0).toDouble();
        final areaLabel = RecipeConstants.countryLabel(
          context,
          recipe.area.isEmpty ? fallbackArea : recipe.area,
        );
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Material(
            color: p.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: BorderSide(color: p.outline, width: 1.4),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: SizedBox(
                        width: imageWidth,
                        height: 132,
                        child: recipe.thumbnail.isEmpty
                            ? const Center(
                                child: Text(
                                  '🍲',
                                  style: TextStyle(fontSize: 36),
                                ),
                              )
                            : Image.network(
                                recipe.thumbnail,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const Center(
                                  child: Text(
                                    '🍲',
                                    style: TextStyle(fontSize: 34),
                                  ),
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  recipe.name,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w800),
                                ),
                              ),
                              IconButton(
                                tooltip: context.tr(
                                  isFavorite
                                      ? 'Remove favorite'
                                      : 'Add favorite',
                                  isFavorite ? 'Bỏ yêu thích' : 'Yêu thích',
                                ),
                                onPressed: onToggleFavorite,
                                icon: Icon(
                                  isFavorite
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  size: 22,
                                  color: isFavorite
                                      ? const Color(0xFFE66B78)
                                      : p.textSecondary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$areaLabel${recipe.category.isEmpty ? '' : ' · ${recipe.category}'}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: p.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.menu_book_rounded,
                                size: 16,
                                color: p.brand,
                              ),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  context.tr(
                                    'Recipe details',
                                    'Chi tiết món ăn',
                                  ),
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
