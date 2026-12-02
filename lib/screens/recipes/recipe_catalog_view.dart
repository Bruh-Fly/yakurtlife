import 'package:flutter/material.dart';

import '../../constants/recipe_constants.dart';
import '../../l10n/l10n.dart';
import '../../models/recipe.dart';
import '../../providers/lifestyle_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/skeleton_loader.dart';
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
    final l10n = context.l10n;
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
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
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
                        hintText: l10n.searchRecipesHint,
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
                      onPressed:
                          generatingFromPhoto ? null : onGenerateFromPhoto,
                      icon: generatingFromPhoto
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.document_scanner_outlined),
                      label: Text(l10n.findRecipesFromPhoto),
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
                          ? l10n.myFavorites
                          : searchController.text.isEmpty
                              ? l10n.recipesFromCountry(
                                  L10nHelpers.countryName(l10n, area),
                                )
                              : l10n.searchResults,
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: _buildBodySliver(context),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 15, 20, 110),
              sliver: SliverToBoxAdapter(
                child: Text(
                  l10n.themealdbFooter,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: p.textSecondary, fontSize: 10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBodySliver(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    if (error.isNotEmpty) {
      return SliverToBoxAdapter(
        child: Center(
          child: Column(
            children: [
              Text(error, style: TextStyle(color: p.textSecondary)),
              TextButton(onPressed: onRetry, child: Text(l10n.retry)),
            ],
          ),
        ),
      );
    }
    if (loading) {
      return const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.only(top: 8),
          child: RecipeListSkeleton(),
        ),
      );
    }
    if (shown.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Center(
            child: Text(
              favorites ? l10n.noFavoriteRecipes : l10n.noRecipesFound,
              style: TextStyle(color: p.textSecondary),
            ),
          ),
        ),
      );
    }
    return SliverList.builder(
      itemCount: shown.length,
      itemBuilder: (context, index) {
        final recipe = shown[index];
        return RecipeTile(
          key: ValueKey(recipe.id),
          recipe: recipe,
          fallbackArea: area,
          isFavorite: life.favoriteRecipes.contains(recipe.id),
          onTap: () => onOpenRecipe(recipe),
          onToggleFavorite: () => life.toggleFavorite(recipe.id),
        );
      },
    );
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
    final l10n = context.l10n;
    return Row(
      children: [
        Expanded(
          child: Text(
            l10n.navRecipes,
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontWeight: FontWeight.w900),
          ),
        ),
        IconButton(
          tooltip: l10n.filterRecipes,
          onPressed: onOpenFilters,
          icon: Icon(
            Icons.tune,
            color: hasActiveFilters ? p.brand : p.textPrimary,
          ),
        ),
        IconButton(
          tooltip: l10n.groceryList,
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
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        Expanded(
          child: _TabPill(
            name: l10n.discover,
            selected: !favorites,
            onTap: onDiscover,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _TabPill(
            name: l10n.myFavorites,
            selected: favorites,
            onTap: onFavorites,
          ),
        ),
      ],
    );
  }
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
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 22),
        Text(
          l10n.popularCategories,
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
                label: Text(L10nHelpers.recipeTerm(l10n, cat.$1)),
                onPressed: () => onSelectCategory(cat.$1),
              ),
          ],
        ),
        const SizedBox(height: 22),
        Text(
          l10n.exploreByCountry,
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        Text(
          l10n.recipeDatabaseLabel(L10nHelpers.countryName(l10n, area)),
          style: TextStyle(color: p.textSecondary, fontSize: 12),
        ),
      ],
    );
  }
}
