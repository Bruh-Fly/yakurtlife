import 'package:flutter/material.dart';

import '../../constants/recipe_constants.dart';
import '../../models/recipe.dart';
import '../../providers/lifestyle_provider.dart';
import '../../services/app_text.dart';
import '../../theme/app_theme.dart';
import 'recipe_tile.dart';

class RecipeCatalogView extends StatelessWidget {
  const RecipeCatalogView({
    super.key,
    required this.searchController,
    required this.area,
    required this.error,
    required this.loading,
    required this.favorites,
    required this.hasActiveFilters,
    required this.generatingFromPhoto,
    required this.shown,
    required this.life,
    required this.onRefresh,
    required this.onOpenFilters,
    required this.onOpenShopping,
    required this.onSearchChanged,
    required this.onGenerateFromPhoto,
    required this.onSelectDiscover,
    required this.onSelectFavorites,
    required this.onSelectCategory,
    required this.onRetry,
    required this.onOpenRecipe,
  });

  final TextEditingController searchController;
  final String area;
  final String error;
  final bool loading;
  final bool favorites;
  final bool hasActiveFilters;
  final bool generatingFromPhoto;
  final List<Recipe> shown;
  final LifestyleProvider life;
  final Future<void> Function() onRefresh;
  final VoidCallback onOpenFilters;
  final VoidCallback onOpenShopping;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onGenerateFromPhoto;
  final VoidCallback onSelectDiscover;
  final VoidCallback onSelectFavorites;
  final ValueChanged<String> onSelectCategory;
  final VoidCallback onRetry;
  final ValueChanged<Recipe> onOpenRecipe;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        color: p.brand,
        backgroundColor: p.surface,
        onRefresh: onRefresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 110),
              sliver: SliverList.list(
                children: [
                  _CatalogHeader(
                    hasActiveFilters: hasActiveFilters,
                    shoppingCount: life.shoppingList.length,
                    onOpenFilters: onOpenFilters,
                    onOpenShopping: onOpenShopping,
                  ),
                  TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: context.tr(
                        'Search recipes around the world',
                        'Tìm công thức trên khắp thế giới',
                      ),
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: p.surface,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: onSearchChanged,
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: generatingFromPhoto ? null : onGenerateFromPhoto,
                    icon: generatingFromPhoto
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.document_scanner_outlined),
                    label: Text(
                      context.tr(
                        'Find recipes from an ingredient photo',
                        'Tìm món từ ảnh nguyên liệu',
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(46),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  _DiscoverFavoritesTabs(
                    favorites: favorites,
                    onDiscover: onSelectDiscover,
                    onFavorites: onSelectFavorites,
                  ),
                  if (!favorites && searchController.text.isEmpty)
                    _DiscoverySection(
                      area: area,
                      onSelectCategory: onSelectCategory,
                    ),
                  const SizedBox(height: 20),
                  Text(
                    favorites
                        ? context.tr('My Favorites', 'Món yêu thích')
                        : searchController.text.isEmpty
                            ? '${context.tr('Recipes from', 'Công thức từ')} ${RecipeConstants.countryLabel(context, area)}'
                            : context.tr('Search results', 'Kết quả tìm kiếm'),
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  ..._buildBody(context),
                  const SizedBox(height: 15),
                  Text(
                    context.tr(
                      'Recipe data by TheMealDB · nutrition values are not supplied for every recipe.',
                      'Dữ liệu công thức từ TheMealDB · không phải món nào cũng có thông tin dinh dưỡng.',
                    ),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: p.textSecondary, fontSize: 10),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildBody(BuildContext context) {
    final p = context.palette;
    if (error.isNotEmpty) {
      return [
        Center(
          child: Column(
            children: [
              Text(error, style: TextStyle(color: p.textSecondary)),
              TextButton(
                onPressed: onRetry,
                child: Text(context.tr('Retry', 'Thử lại')),
              ),
            ],
          ),
        ),
      ];
    }
    if (loading) {
      return const [
        Padding(
          padding: EdgeInsets.all(28),
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
    }
    if (shown.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.all(25),
          child: Center(
            child: Text(
              favorites
                  ? context.tr(
                      'No favorite recipes yet.',
                      'Bạn chưa lưu món yêu thích nào.',
                    )
                  : context.tr(
                      'No recipes found.', 'Không tìm thấy công thức.'),
              style: TextStyle(color: p.textSecondary),
            ),
          ),
        ),
      ];
    }
    return [
      for (final recipe in shown)
        RecipeTile(
          recipe: recipe,
          fallbackArea: area,
          isFavorite: life.favoriteRecipes.contains(recipe.id),
          onTap: () => onOpenRecipe(recipe),
          onToggleFavorite: () => life.toggleFavorite(recipe.id),
        ),
    ];
  }
}

class _CatalogHeader extends StatelessWidget {
  const _CatalogHeader({
    required this.hasActiveFilters,
    required this.shoppingCount,
    required this.onOpenFilters,
    required this.onOpenShopping,
  });

  final bool hasActiveFilters;
  final int shoppingCount;
  final VoidCallback onOpenFilters;
  final VoidCallback onOpenShopping;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Row(
      children: [
        Expanded(
          child: Text(
            context.tr('Recipes', 'Công thức'),
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontWeight: FontWeight.w900),
          ),
        ),
        IconButton(
          tooltip: context.tr('Filter recipes', 'Lọc công thức'),
          onPressed: onOpenFilters,
          icon: Icon(
            Icons.tune,
            color: hasActiveFilters ? p.brand : p.textPrimary,
          ),
        ),
        IconButton(
          tooltip: context.tr('Grocery list', 'Danh sách mua sắm'),
          onPressed: onOpenShopping,
          icon: Badge(
            isLabelVisible: shoppingCount > 0,
            label: Text('$shoppingCount'),
            child: const Icon(Icons.shopping_basket_outlined),
          ),
        ),
      ],
    );
  }
}

class _DiscoverFavoritesTabs extends StatelessWidget {
  const _DiscoverFavoritesTabs({
    required this.favorites,
    required this.onDiscover,
    required this.onFavorites,
  });

  final bool favorites;
  final VoidCallback onDiscover;
  final VoidCallback onFavorites;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(
            child: _TabPill(
              name: context.tr('Discover', 'Khám phá'),
              selected: !favorites,
              onTap: onDiscover,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _TabPill(
              name: context.tr('My Favorites', 'Món yêu thích'),
              selected: favorites,
              onTap: onFavorites,
            ),
          ),
        ],
      );
}

class _TabPill extends StatelessWidget {
  const _TabPill({
    required this.name,
    required this.selected,
    required this.onTap,
  });

  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: selected ? p.brandSoft : p.surface,
        side: BorderSide(
          color: selected ? p.brand : p.outline,
          width: selected ? 2 : 1,
        ),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(vertical: 13),
      ),
      child: Text(
        name,
        style: TextStyle(
          color: selected ? p.brand : p.textPrimary,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
        ),
      ),
    );
  }
}

class _DiscoverySection extends StatelessWidget {
  const _DiscoverySection({required this.area, required this.onSelectCategory});

  final String area;
  final ValueChanged<String> onSelectCategory;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 22),
        Text(
          context.tr('Popular Categories', 'Danh mục phổ biến'),
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 9,
          runSpacing: 9,
          children: [
            for (final cat in RecipeConstants.popularCategories)
              ActionChip(
                avatar: Text(cat.$2),
                label: Text(
                  context.tr(cat.$1, RecipeConstants.recipeVietnamese(cat.$1)),
                ),
                onPressed: () => onSelectCategory(cat.$1),
              ),
          ],
        ),
        const SizedBox(height: 22),
        Text(
          context.tr('Explore by country', 'Khám phá theo quốc gia'),
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        Text(
          context.tr(
            'Recipe database: ${RecipeConstants.countryLabel(context, area)}',
            'Nguồn công thức: ${RecipeConstants.countryLabel(context, area)}',
          ),
          style: TextStyle(color: p.textSecondary, fontSize: 12),
        ),
      ],
    );
  }
}
