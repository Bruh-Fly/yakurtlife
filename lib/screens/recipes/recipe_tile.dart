import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../models/recipe.dart';
import '../../theme/app_theme.dart';
import '../../widgets/motion_widgets.dart';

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
    final l10n = context.l10n;
    return LayoutBuilder(
      builder: (context, constraints) {
        final imageWidth =
            (constraints.maxWidth * .32).clamp(104.0, 128.0).toDouble();
        final areaLabel = L10nHelpers.countryName(
          l10n,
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
                    Hero(
                      tag: 'recipe_thumb_${recipe.id}',
                      child: ClipRRect(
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
                              : CachedNetworkImage(
                                  imageUrl: recipe.thumbnail,
                                  fit: BoxFit.cover,
                                  memCacheWidth: (imageWidth *
                                          MediaQuery.devicePixelRatioOf(
                                            context,
                                          ))
                                      .round()
                                      .clamp(160, 480),
                                  placeholder: (_, __) => ColoredBox(
                                    color: p.surfaceRaised,
                                    child: const Center(
                                      child: Text(
                                        '🍲',
                                        style: TextStyle(fontSize: 30),
                                      ),
                                    ),
                                  ),
                                  errorWidget: (_, __, ___) => const Center(
                                    child: Text(
                                      '🍲',
                                      style: TextStyle(fontSize: 34),
                                    ),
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
                              Tooltip(
                                message: isFavorite
                                    ? l10n.removeFavoriteTooltip
                                    : l10n.addFavoriteTooltip,
                                child: Semantics(
                                  button: true,
                                  selected: isFavorite,
                                  label: isFavorite
                                      ? l10n.removeFavoriteTooltip
                                      : l10n.addFavoriteTooltip,
                                  child: BounceTapScale(
                                    borderRadius: BorderRadius.circular(15),
                                    onTap: onToggleFavorite,
                                    child: SizedBox(
                                      width: 48,
                                      height: 48,
                                      child: Icon(
                                        isFavorite
                                            ? Icons.favorite_rounded
                                            : Icons.favorite_border_rounded,
                                        size: 22,
                                        color: isFavorite
                                            ? p.error
                                            : p.textSecondary,
                                      ),
                                    ),
                                  ),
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
                                  l10n.recipeDetailsAction,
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
