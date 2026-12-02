import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/l10n.dart';
import '../models/recipe.dart';
import '../providers/app_provider.dart';
import '../providers/lifestyle_provider.dart';
import '../services/recipe_filter.dart';
import '../services/recipe_service.dart';
import '../widgets/guest_sign_in_dialog.dart';
import 'recipes/ingredient_recipes_sheet.dart';
import 'recipes/recipe_catalog_view.dart';
import 'recipes/recipe_detail_sheet.dart';
import 'recipes/recipe_filter_sheet.dart';
import 'recipes/recipe_onboarding_wizard.dart';
import 'recipes/shopping_list_sheet.dart';

class RecipesScreen extends StatefulWidget {
  const RecipesScreen({super.key});

  @override
  State<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  late final RecipeService _service;
  final _search = TextEditingController();
  Timer? _debounce;
  List<Recipe> _recipes = [];
  final Map<String, Recipe> _seen = {};
  String _area = 'Vietnamese';
  String _errorKey = '';
  bool _loading = true;
  bool _favorites = false;
  bool _wizard = false;
  int _wizardStep = 0;
  String _level = 'Beginner';
  String _time = 'Any time';
  String _diet = 'No preference';
  final Map<String, Set<String>> _filters = {};
  bool _generatingIngredientRecipes = false;
  int _catalogGeneration = 0;
  int _titleLocalizationGeneration = 0;
  int _favoriteLocalizationGeneration = 0;
  String? _activeLanguage;

  @override
  void initState() {
    super.initState();
    _service = context.read<RecipeService>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !context.read<LifestyleProvider>().recipesOnboarded) {
        setState(() => _wizard = true);
      }
      _ensureFavorites();
    });
    _loadAreas();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final language = Localizations.localeOf(context).languageCode;
    if (_activeLanguage == language) {
      return;
    }
    _activeLanguage = language;
    if (_recipes.isNotEmpty) {
      _localizeCatalogTitles(List.of(_recipes), _catalogGeneration);
    }
    if (_favorites) {
      _localizeFavoriteTitles(language);
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  Future<void> _ensureFavorites() async {
    final ids = context.read<LifestyleProvider>().favoriteRecipes;
    final loaded = <Recipe>[];
    for (final id in ids) {
      if (_seen.containsKey(id)) {
        continue;
      }
      try {
        final recipe = await _service.details(id);
        if (recipe != null) {
          loaded.add(recipe);
        }
      } catch (_) {}
    }
    if (loaded.isNotEmpty && mounted) {
      final localized = await _service.localizedTitles(
        loaded,
        Localizations.localeOf(context).languageCode,
      );
      if (!mounted) {
        return;
      }
      for (final recipe in localized) {
        _seen[recipe.id] = recipe;
      }
    }
    if (mounted) {
      setState(() {});
      if (_favorites) {
        _localizeFavoriteTitles(Localizations.localeOf(context).languageCode);
      }
    }
  }

  Future<void> _loadAreas({bool forceRefresh = false}) async {
    try {
      final areas = await _service.areas(forceRefresh: forceRefresh);
      if (!mounted) {
        return;
      }
      final life = context.read<LifestyleProvider>();
      if (life.recipeDiet == 'Vegetarian' || life.recipeDiet == 'Vegan') {
        await _loadCategory(life.recipeDiet, forceRefresh: forceRefresh);
        return;
      }
      final prefs = await SharedPreferences.getInstance();
      final preferred =
          prefs.getString('yakurtlife_recipe_country') ?? 'Vietnamese';
      final chosen = areas.firstWhere(
        (v) => v.toLowerCase() == preferred.toLowerCase(),
        orElse: () => areas.firstWhere(
          (v) => v.toLowerCase() == 'vietnamese',
          orElse: () => areas.isEmpty ? '' : areas.first,
        ),
      );
      if (chosen.isNotEmpty) {
        setState(() => _area = chosen);
        await _loadArea(chosen, forceRefresh: forceRefresh);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _loading = false;
          _errorKey = 'catalog';
        });
      }
    }
  }

  Future<void> _refreshInitialRecipes() async {
    _debounce?.cancel();
    _search.clear();
    setState(() {
      _favorites = false;
      _filters.clear();
      _errorKey = '';
      _loading = true;
    });
    await _loadAreas(forceRefresh: true);
  }

  Future<void> _loadCatalog(
    Future<List<Recipe>> Function() fetcher,
    String errorKey,
  ) async {
    final generation = ++_catalogGeneration;
    setState(() => _loading = true);
    try {
      final list = await fetcher();
      if (mounted && generation == _catalogGeneration) {
        setState(() {
          _recipes = list;
          for (final r in list) {
            _seen[r.id] = r;
          }
          _loading = false;
          _errorKey = '';
        });
        _localizeCatalogTitles(list, generation);
      }
    } catch (_) {
      if (mounted && generation == _catalogGeneration) {
        setState(() {
          _loading = false;
          _errorKey = errorKey;
        });
      }
    }
  }

  Future<void> _loadArea(String area, {bool forceRefresh = false}) =>
      _loadCatalog(
        () => _service.byArea(area, forceRefresh: forceRefresh),
        'area',
      );

  Future<void> _loadCategory(String category, {bool forceRefresh = false}) =>
      _loadCatalog(
        () => _service.byCategory(category, forceRefresh: forceRefresh),
        'category',
      );

  Future<void> _searchRecipes(String value) async {
    if (value.trim().isEmpty) {
      await _loadArea(_area);
      return;
    }
    await _loadCatalog(
      () => _service.search(value.trim()),
      'search',
    );
  }

  void _localizeCatalogTitles(List<Recipe> recipes, int catalogGeneration) {
    final language = Localizations.localeOf(context).languageCode;
    final localizationGeneration = ++_titleLocalizationGeneration;
    if (language == 'en') {
      final originals = {for (final r in recipes) r.id: r};
      setState(() {
        _recipes = _recipes
            .map((r) => originals.containsKey(r.id) ? _resetEnglish(r) : r)
            .toList();
        for (final r in recipes) {
          final current = _seen[r.id];
          if (current != null) {
            _seen[r.id] = _resetEnglish(current);
          }
        }
      });
      return;
    }
    unawaited(() async {
      final localized = await _service.localizedTitles(recipes, language);
      if (!mounted ||
          catalogGeneration != _catalogGeneration ||
          localizationGeneration != _titleLocalizationGeneration ||
          Localizations.localeOf(context).languageCode != language) {
        return;
      }
      final byId = {for (final r in localized) r.id: r};
      setState(() {
        _recipes = _recipes.map((r) => byId[r.id] ?? r).toList();
        _seen.addAll(byId);
      });
    }());
  }

  void _localizeFavoriteTitles(String language) {
    final favorites = context.read<LifestyleProvider>().favoriteRecipes;
    final recipes =
        _seen.values.where((r) => favorites.contains(r.id)).toList();
    if (recipes.isEmpty) {
      return;
    }
    final generation = ++_favoriteLocalizationGeneration;
    unawaited(() async {
      final localized = language == 'en'
          ? recipes.map(_resetEnglish).toList()
          : await _service.localizedTitles(recipes, language);
      if (!mounted ||
          generation != _favoriteLocalizationGeneration ||
          Localizations.localeOf(context).languageCode != language) {
        return;
      }
      setState(() => _seen.addAll({for (final r in localized) r.id: r}));
    }());
  }

  Recipe _resetEnglish(Recipe recipe) => recipe.copyWith(
        name: recipe.sourceName ?? recipe.name,
        category: recipe.sourceCategory ?? recipe.category,
      );

  String _errorMessage(AppLocalizations l10n) => switch (_errorKey) {
        'catalog' => l10n.recipeCatalogError,
        'area' => l10n.recipeLoadError,
        'category' => l10n.recipeCategoryError,
        'search' => l10n.recipeSearchError,
        _ => '',
      };

  @override
  Widget build(BuildContext context) {
    final life = context.watch<LifestyleProvider>();
    if (_wizard) {
      return RecipeOnboardingWizard(
        step: _wizardStep,
        level: _level,
        time: _time,
        diet: _diet,
        onSelect: (value) => setState(() {
          if (_wizardStep == 1) {
            _level = value;
          } else if (_wizardStep == 2) {
            _time = value;
          } else {
            _diet = value;
          }
        }),
        onContinue: () => _advanceWizard(life),
      );
    }
    final baseShown = _favorites
        ? _seen.values
            .where((r) => life.favoriteRecipes.contains(r.id))
            .toList()
        : _recipes;
    final shown = baseShown
        .where((r) => RecipeFilter.matchesSelectedFilters(r, _filters))
        .toList();
    return RecipeCatalogView(
      searchController: _search,
      area: _area,
      error: _errorMessage(context.l10n),
      loading: _loading,
      favorites: _favorites,
      hasActiveFilters: _filters.values.any((v) => v.isNotEmpty),
      generatingFromPhoto: _generatingIngredientRecipes,
      shown: shown,
      life: life,
      onRefresh: _refreshInitialRecipes,
      onOpenFilters: () => _openFilters(context),
      onOpenShopping: () => showShoppingListSheet(context),
      onSearchChanged: (v) {
        _debounce?.cancel();
        _debounce = Timer(
          const Duration(milliseconds: 450),
          () => _searchRecipes(v),
        );
      },
      onGenerateFromPhoto: () {
        if (context.read<AppProvider>().isGuestMode) {
          showGuestSignInDialog(
            context,
            featureName: context.l10n.guestFeatureRecipePhoto,
          );
          return;
        }
        pickAndGenerateRecipesFromPhoto(
          context,
          life: life,
          onBusyChanged: (busy) {
            if (mounted) {
              setState(() => _generatingIngredientRecipes = busy);
            }
          },
        );
      },
      onSelectDiscover: () => setState(() => _favorites = false),
      onSelectFavorites: () {
        setState(() => _favorites = true);
        _ensureFavorites();
      },
      onSelectCategory: _loadCategory,
      onRetry: () => _search.text.isEmpty
          ? _loadArea(_area)
          : _searchRecipes(_search.text),
      onOpenRecipe: (recipe) => showRecipeDetailSheet(
        context,
        summary: recipe,
        recipeService: _service,
        life: life,
      ),
    );
  }

  void _advanceWizard(LifestyleProvider life) => setState(() {
        if (_wizardStep < 3) {
          _wizardStep++;
          return;
        }
        life.finishRecipeOnboarding(_level, diet: _diet, time: _time);
        _wizard = false;
        if (_diet == 'Vegetarian' || _diet == 'Vegan') {
          _loadCategory(_diet);
        } else {
          _loadArea(_area);
        }
      });

  Future<void> _openFilters(BuildContext context) async {
    final result = await showRecipeFilterSheet(
      context,
      recipes: _recipes,
      initialFilters: _filters,
    );
    if (result != null && mounted) {
      setState(() {
        _filters
          ..clear()
          ..addAll(
            Map.fromEntries(
              result.entries
                  .where((e) => e.value.isNotEmpty)
                  .map((e) => MapEntry(e.key, {...e.value})),
            ),
          );
      });
    }
  }
}
