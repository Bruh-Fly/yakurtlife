import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/recipe.dart';
import '../providers/lifestyle_provider.dart';
import '../services/api_client.dart';
import '../services/api_exception.dart';
import '../services/recipe_service.dart';
import '../theme/app_theme.dart';
import '../services/app_text.dart';

class RecipesScreen extends StatefulWidget {
  const RecipesScreen({super.key});
  @override
  State<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  final _service = RecipeService();
  final _search = TextEditingController();
  Timer? _debounce;
  List<Recipe> _recipes = [];
  final Map<String, Recipe> _seen = {};
  String _area = 'Vietnamese';
  String _error = '';
  bool _loading = true, _favorites = false, _wizard = false;
  int _wizardStep = 0;
  String _level = 'Beginner', _time = 'Any time', _diet = 'No preference';
  RangeValues _calorieRange = const RangeValues(100, 900);
  bool _filterCalories = false;
  final Map<String, Set<String>> _filters = {};
  bool _generatingIngredientRecipes = false;
  static const _filterOptions = <String, List<String>>{
    'Meals': [
      'Breakfast',
      'Lunch',
      'Dinner',
      'Snack',
      'Dessert',
      'Salad',
      'Shake',
      'Soup',
      'Smoothie'
    ],
    'Preparation Method': [
      'Quickly Prepared',
      'On the Go',
      'Few Ingredients',
      'Baking',
      'Casserole',
      'Easy',
      'Basic'
    ],
    'Diets': [
      'Vegetarian',
      'Vegan',
      'Low Carb',
      'Low Fat',
      'Low Calorie',
      'High Protein',
      'High Fiber',
      'Clean Eating',
      'Ketogenic',
      'Pescatarian',
      'Sugar Free',
      'Lactose Free',
      'Gluten Free',
      'Detox'
    ],
    'Ingredients': ['Vegetables', 'Fruits', 'Meat', 'Fish', 'Sweet'],
    'Other': ['Christmas'],
  };
  int _catalogGeneration = 0;
  int _titleLocalizationGeneration = 0;
  int _favoriteLocalizationGeneration = 0;
  String? _activeLanguage;

  @override
  void initState() {
    super.initState();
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
    if (_activeLanguage == language) return;
    _activeLanguage = language;
    if (_recipes.isNotEmpty) {
      _localizeCatalogTitles(List.of(_recipes), _catalogGeneration);
    }
    if (_favorites) _localizeFavoriteTitles(language);
  }

  Future<void> _ensureFavorites() async {
    final ids = context.read<LifestyleProvider>().favoriteRecipes;
    final loaded = <Recipe>[];
    for (final id in ids) {
      if (_seen.containsKey(id)) continue;
      try {
        final recipe = await _service.details(id);
        if (recipe != null) loaded.add(recipe);
      } catch (_) {
        // Keep favorites that are already in the in-memory catalog visible.
      }
    }
    if (loaded.isNotEmpty) {
      if (!mounted) return;
      final localized = await _service.localizedTitles(
        loaded,
        Localizations.localeOf(context).languageCode,
      );
      if (!mounted) return;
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

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    _service.close();
    super.dispose();
  }

  Future<void> _loadAreas({bool forceRefresh = false}) async {
    try {
      final a = await _service.areas(forceRefresh: forceRefresh);
      if (!mounted) return;
      final life = context.read<LifestyleProvider>();
      if (life.recipeDiet == 'Vegetarian' || life.recipeDiet == 'Vegan') {
        await _loadCategory(life.recipeDiet, forceRefresh: forceRefresh);
        return;
      }
      final prefs = await SharedPreferences.getInstance();
      final preferred =
          prefs.getString('yakurtlife_recipe_country') ?? 'Vietnamese';
      final chosen = a.firstWhere(
          (v) => v.toLowerCase() == preferred.toLowerCase(),
          orElse: () => a.firstWhere((v) => v.toLowerCase() == 'vietnamese',
              orElse: () => a.isEmpty ? '' : a.first));
      if (chosen.isNotEmpty) {
        setState(() => _area = chosen);
        await _loadArea(chosen, forceRefresh: forceRefresh);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = context.tr(
            'Could not reach the recipe catalog. Check your internet connection.',
            'Không kết nối được danh sách món ăn. Hãy kiểm tra Internet.',
          );
        });
      }
    }
  }

  Future<void> _refreshInitialRecipes() async {
    _debounce?.cancel();
    _search.clear();
    setState(() {
      _favorites = false;
      _filterCalories = false;
      _filters.clear();
      _calorieRange = const RangeValues(100, 900);
      _error = '';
      _loading = true;
    });
    // _loadAreas reapplies the user's initial diet preference and default area.
    await _loadAreas(forceRefresh: true);
  }

  Future<void> _loadArea(String area, {bool forceRefresh = false}) async {
    final generation = ++_catalogGeneration;
    setState(() => _loading = true);
    try {
      final list = await _service.byArea(area, forceRefresh: forceRefresh);
      if (mounted && generation == _catalogGeneration) {
        setState(() {
          _recipes = list;
          for (final r in list) {
            _seen[r.id] = r;
          }
          _loading = false;
          _error = '';
        });
        _localizeCatalogTitles(list, generation);
      }
    } catch (_) {
      if (mounted && generation == _catalogGeneration) {
        setState(() {
          _loading = false;
          _error = context.tr(
            'Could not load these recipes. Try again.',
            'Không tải được công thức. Hãy thử lại.',
          );
        });
      }
    }
  }

  Future<void> _loadCategory(String category,
      {bool forceRefresh = false}) async {
    final generation = ++_catalogGeneration;
    setState(() => _loading = true);
    try {
      final list =
          await _service.byCategory(category, forceRefresh: forceRefresh);
      if (mounted && generation == _catalogGeneration) {
        setState(() {
          _recipes = list;
          for (final r in list) {
            _seen[r.id] = r;
          }
          _loading = false;
          _error = '';
        });
        _localizeCatalogTitles(list, generation);
      }
    } catch (_) {
      if (mounted && generation == _catalogGeneration) {
        setState(() {
          _loading = false;
          _error = context.tr(
            'Could not load this category. Try again.',
            'Không tải được danh mục này. Hãy thử lại.',
          );
        });
      }
    }
  }

  Future<void> _searchRecipes(String value) async {
    if (value.trim().isEmpty) {
      _loadArea(_area);
      return;
    }
    final generation = ++_catalogGeneration;
    setState(() => _loading = true);
    try {
      final list = await _service.search(value.trim());
      if (mounted && generation == _catalogGeneration) {
        setState(() {
          _recipes = list;
          for (final r in list) {
            _seen[r.id] = r;
          }
          _loading = false;
          _error = '';
        });
        _localizeCatalogTitles(list, generation);
      }
    } catch (_) {
      if (mounted && generation == _catalogGeneration) {
        setState(() {
          _loading = false;
          _error = context.tr(
            'Online search is temporarily unavailable.',
            'Tìm kiếm trực tuyến hiện không khả dụng.',
          );
        });
      }
    }
  }

  void _localizeCatalogTitles(List<Recipe> recipes, int catalogGeneration) {
    final language = Localizations.localeOf(context).languageCode;
    final localizationGeneration = ++_titleLocalizationGeneration;
    if (language == 'en') {
      final originals = {for (final recipe in recipes) recipe.id: recipe};
      setState(() {
        _recipes = _recipes
            .map((recipe) => originals.containsKey(recipe.id)
                ? recipe.copyWith(
                    name: recipe.sourceName ?? recipe.name,
                    category: recipe.sourceCategory ?? recipe.category,
                  )
                : recipe)
            .toList();
        for (final recipe in recipes) {
          final current = _seen[recipe.id];
          if (current != null) {
            _seen[recipe.id] = current.copyWith(
              name: current.sourceName ?? current.name,
              category: current.sourceCategory ?? current.category,
            );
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
      final byId = {for (final recipe in localized) recipe.id: recipe};
      setState(() {
        _recipes = _recipes.map((recipe) => byId[recipe.id] ?? recipe).toList();
        _seen.addAll(byId);
      });
    }());
  }

  void _localizeFavoriteTitles(String language) {
    final recipes = _seen.values
        .where((recipe) => context
            .read<LifestyleProvider>()
            .favoriteRecipes
            .contains(recipe.id))
        .toList();
    if (recipes.isEmpty) return;
    final generation = ++_favoriteLocalizationGeneration;
    unawaited(() async {
      final localized = language == 'en'
          ? recipes
              .map((recipe) => recipe.copyWith(
                    name: recipe.sourceName ?? recipe.name,
                    category: recipe.sourceCategory ?? recipe.category,
                  ))
              .toList()
          : await _service.localizedTitles(recipes, language);
      if (!mounted ||
          generation != _favoriteLocalizationGeneration ||
          Localizations.localeOf(context).languageCode != language) {
        return;
      }
      setState(() => _seen.addAll({
            for (final recipe in localized) recipe.id: recipe,
          }));
    }());
  }

  @override
  Widget build(BuildContext context) {
    final life = context.watch<LifestyleProvider>();
    if (_wizard || !life.recipesOnboarded) {
      return _wizard ? _welcome(context) : _catalog(context, life);
    }
    return _catalog(context, life);
  }

  Widget _welcome(BuildContext context) {
    final p = context.palette;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(26, 18, 26, 18),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (_wizardStep + 1) / 4,
              minHeight: 6,
              borderRadius: BorderRadius.circular(9),
              backgroundColor: p.surfaceRaised,
              color: p.brand,
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 32,
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 600),
                        child: _wizardStep == 0
                            ? _welcomePanel(
                                context,
                                (constraints.maxWidth * .62)
                                    .clamp(150.0, 230.0)
                                    .toDouble(),
                              )
                            : _questionPanel(context),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 58,
              child: ElevatedButton(
                onPressed: () => setState(() {
                  if (_wizardStep < 3) {
                    _wizardStep++;
                  } else {
                    context.read<LifestyleProvider>().finishRecipeOnboarding(
                          _level,
                          diet: _diet,
                          time: _time,
                        );
                    _wizard = false;
                    if (_diet == 'Vegetarian') {
                      _loadCategory('Vegetarian');
                    } else if (_diet == 'Vegan') {
                      _loadCategory('Vegan');
                    } else {
                      _loadArea(_area);
                    }
                  }
                }),
                child: Text(
                  _wizardStep == 0
                      ? context.tr('Get Started', 'Bắt đầu')
                      : _wizardStep == 3
                          ? context.tr('Show me recipes', 'Xem công thức')
                          : context.tr('Continue', 'Tiếp tục'),
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _welcomePanel(BuildContext context, double imageSize) {
    final p = context.palette;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: imageSize,
          width: imageSize,
          decoration: BoxDecoration(
            color: p.brandSoft,
            borderRadius: BorderRadius.circular(34),
          ),
          child: Center(
            child: Text(
              '🥗\n🍲\n🥕',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: imageSize * .24, height: 1.28),
            ),
          ),
        ),
        const SizedBox(height: 32),
        Text(
          context.tr('Welcome to recipes!', 'Chào mừng đến với công thức!'),
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 15),
        Text(
          context.tr(
            'Transform your cooking experience into a delightful and rewarding adventure.',
            'Biến việc nấu ăn thành một hành trình thú vị và bổ ích.',
          ),
          textAlign: TextAlign.center,
          style: TextStyle(color: p.textSecondary, fontSize: 17, height: 1.35),
        ),
        const SizedBox(height: 25),
        Text(
          context.tr(
            'Let’s start by answering a few quick questions about your cooking habits and preferences.',
            'Hãy trả lời vài câu hỏi ngắn về thói quen và sở thích nấu ăn của bạn.',
          ),
          textAlign: TextAlign.center,
          style: TextStyle(color: p.textSecondary, fontSize: 15, height: 1.4),
        ),
      ],
    );
  }

  Widget _questionPanel(BuildContext context) {
    final p = context.palette;
    final options = switch (_wizardStep) {
      1 => [
          ('🥄', 'Beginner', 'I am learning the basics'),
          ('🍳', 'Home cook', 'I cook familiar meals'),
          ('👩‍🍳', 'Confident', 'I enjoy trying new techniques'),
        ],
      2 => [
          ('⚡', 'Under 20 min', 'Quick recipes'),
          ('⏱️', 'Under 45 min', 'A little more time'),
          ('🧑‍🍳', 'Any time', 'No time limit'),
        ],
      _ => [
          ('🥗', 'No preference', 'Show all recipes'),
          ('🌱', 'Vegetarian', 'Plant-forward ideas'),
          ('🌿', 'Vegan', 'Plant-based recipes'),
        ],
    };
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          switch (_wizardStep) {
            1 => context.tr(
                'What is your cooking level?',
                'Trình độ nấu ăn của bạn?',
              ),
            2 => context.tr(
                'How much time do you have?',
                'Bạn có bao nhiêu thời gian?',
              ),
            _ => context.tr(
                'What kind of food do you prefer?',
                'Bạn thích loại món ăn nào?',
              ),
          },
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        Text(
          context.tr(
            'You can change these preferences any time.',
            'Bạn có thể thay đổi lựa chọn này bất cứ lúc nào.',
          ),
          style: TextStyle(color: p.textSecondary),
        ),
        const SizedBox(height: 22),
        for (var i = 0; i < options.length; i++)
          _option(
            context,
            options[i].$1,
            context.tr(options[i].$2, _recipeVietnamese(options[i].$2)),
            context.tr(options[i].$3, _recipeVietnamese(options[i].$3)),
            _selected(options[i].$2),
            () => setState(() => _select(options[i].$2)),
          ),
      ],
    );
  }

  Widget _option(
    BuildContext context,
    String emoji,
    String title,
    String subtitle,
    bool selected,
    VoidCallback tap,
  ) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Material(
        color: p.surface,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: tap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: selected ? p.brand : p.outline,
                width: selected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 30)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(color: p.textSecondary, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Icon(
                  selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                  color: selected ? p.brand : p.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool _selected(String label) => _wizardStep == 1
      ? _level == label
      : _wizardStep == 2
          ? _time == label
          : _diet == label;
  void _select(String label) {
    if (_wizardStep == 1) _level = label;
    if (_wizardStep == 2) _time = label;
    if (_wizardStep == 3) _diet = label;
  }

  Widget _catalog(BuildContext context, LifestyleProvider life) {
    final p = context.palette;
    final baseShown = _favorites
        ? _seen.values
            .where((r) => life.favoriteRecipes.contains(r.id))
            .toList()
        : _recipes;
    final shown = baseShown.where((recipe) {
      if (!_matchesSelectedFilters(recipe)) return false;
      if (!_filterCalories) return true;
      final estimate = _estimateCalories(recipe);
      return estimate >= _calorieRange.start && estimate <= _calorieRange.end;
    }).toList();
    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        color: p.brand,
        backgroundColor: p.surface,
        onRefresh: _refreshInitialRecipes,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 110),
              sliver: SliverList.list(
                children: [
                  Row(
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
                        tooltip: context.tr(
                          'Filter recipes',
                          'Lọc công thức',
                        ),
                        onPressed: () => _showFilters(context),
                        icon: Icon(
                          Icons.tune,
                          color: _filterCalories ||
                                  _filters.values
                                      .any((values) => values.isNotEmpty)
                              ? p.brand
                              : p.textPrimary,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _shopping(context, life),
                        icon: Badge(
                          isLabelVisible: life.shoppingList.isNotEmpty,
                          label: Text('${life.shoppingList.length}'),
                          child: const Icon(Icons.shopping_basket_outlined),
                        ),
                      ),
                    ],
                  ),
                  TextField(
                    controller: _search,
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
                    onChanged: (v) {
                      _debounce?.cancel();
                      _debounce = Timer(
                        const Duration(milliseconds: 450),
                        () => _searchRecipes(v),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: _generatingIngredientRecipes
                        ? null
                        : () => _generateRecipesFromPhoto(context, life),
                    icon: _generatingIngredientRecipes
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.document_scanner_outlined),
                    label: Text(context.tr(
                        'Find recipes from an ingredient photo',
                        'Tìm món từ ảnh nguyên liệu')),
                    style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(46),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14))),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _tab(
                          context.tr('Discover', 'Khám phá'),
                          !_favorites,
                          () => setState(() => _favorites = false),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _tab(
                          context.tr('My Favorites', 'Món yêu thích'),
                          _favorites,
                          () {
                            setState(() => _favorites = true);
                            _ensureFavorites();
                          },
                        ),
                      ),
                    ],
                  ),
                  if (!_favorites && _search.text.isEmpty) ...[
                    const SizedBox(height: 22),
                    Text(
                      context.tr('Popular Categories', 'Danh mục phổ biến'),
                      style: Theme.of(
                        context,
                      )
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 9,
                      runSpacing: 9,
                      children: [
                        for (final c in [
                          'Breakfast',
                          'Chicken',
                          'Seafood',
                          'Vegetarian',
                          'Vegan',
                        ])
                          ActionChip(
                            avatar: Text(
                              {
                                'Breakfast': '☕',
                                'Chicken': '🍗',
                                'Seafood': '🐟',
                                'Vegetarian': '🥗',
                                'Vegan': '🌱',
                              }[c]!,
                            ),
                            label: Text(context.tr(c, _recipeVietnamese(c))),
                            onPressed: () => _loadCategory(c),
                          ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Text(
                      context.tr(
                          'Explore by country', 'Khám phá theo quốc gia'),
                      style: Theme.of(
                        context,
                      )
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 10),
                    Text(
                        context.tr(
                            'Recipe database: ${_countryLabel(context, _area)}',
                            'Nguồn công thức: ${_countryLabel(context, _area)}'),
                        style: TextStyle(color: p.textSecondary, fontSize: 12)),
                  ],
                  const SizedBox(height: 20),
                  Text(
                    _favorites
                        ? context.tr('My Favorites', 'Món yêu thích')
                        : _search.text.isEmpty
                            ? '${context.tr('Recipes from', 'Công thức từ')} ${_countryLabel(context, _area)}'
                            : context.tr('Search results', 'Kết quả tìm kiếm'),
                    style: Theme.of(
                      context,
                    )
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  if (_error.isNotEmpty)
                    Center(
                      child: Column(
                        children: [
                          Text(_error,
                              style: TextStyle(color: p.textSecondary)),
                          TextButton(
                            onPressed: () => _search.text.isEmpty
                                ? _loadArea(_area)
                                : _searchRecipes(_search.text),
                            child: Text(context.tr('Retry', 'Thử lại')),
                          ),
                        ],
                      ),
                    )
                  else if (_loading)
                    const Padding(
                      padding: EdgeInsets.all(28),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (shown.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(25),
                      child: Center(
                        child: Text(
                          _favorites
                              ? context.tr(
                                  'No favorite recipes yet.',
                                  'Bạn chưa lưu món yêu thích nào.',
                                )
                              : context.tr(
                                  'No recipes found.',
                                  'Không tìm thấy công thức.',
                                ),
                          style: TextStyle(color: p.textSecondary),
                        ),
                      ),
                    )
                  else
                    for (final recipe in shown)
                      _recipeTile(context, recipe, life),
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

  Widget _tab(String name, bool selected, VoidCallback onTap) {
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

  Widget _recipeTile(
    BuildContext context,
    Recipe recipe,
    LifestyleProvider life,
  ) {
    final p = context.palette;
    return LayoutBuilder(builder: (context, constraints) {
      final imageWidth =
          (constraints.maxWidth * .32).clamp(104.0, 128.0).toDouble();
      final isFavorite = life.favoriteRecipes.contains(recipe.id);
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
            onTap: () => _showDetails(context, recipe, life),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: SizedBox(
                      width: imageWidth,
                      height: 148,
                      child: recipe.thumbnail.isEmpty
                          ? const Center(
                              child: Text('🍲', style: TextStyle(fontSize: 36)),
                            )
                          : Image.network(
                              recipe.thumbnail,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const Center(
                                child:
                                    Text('🍲', style: TextStyle(fontSize: 34)),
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
                            const SizedBox(width: 2),
                            SizedBox(
                              width: 34,
                              height: 34,
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                visualDensity: VisualDensity.compact,
                                tooltip: context.tr(
                                  isFavorite
                                      ? 'Remove favorite'
                                      : 'Add favorite',
                                  isFavorite ? 'Bỏ yêu thích' : 'Yêu thích',
                                ),
                                onPressed: () => life.toggleFavorite(recipe.id),
                                icon: Icon(
                                  isFavorite
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  size: 21,
                                  color: isFavorite
                                      ? const Color(0xFFE66B78)
                                      : p.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${_countryLabel(context, recipe.area.isEmpty ? _area : recipe.area)}${recipe.category.isEmpty ? '' : ' · ${recipe.category}'}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: p.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 12,
                          runSpacing: 6,
                          children: [
                            _recipeMeta(
                              Icons.local_fire_department_rounded,
                              '~${_estimateCalories(recipe)} kcal',
                              const Color(0xFFE58B44),
                            ),
                            _recipeMeta(
                              Icons.menu_book_rounded,
                              context.tr('Recipe details', 'Chi tiết món ăn'),
                              p.brand,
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
    });
  }

  Widget _recipeMeta(IconData icon, String label, Color color) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      );

  int _estimateCalories(Recipe recipe) {
    final text =
        '${recipe.sourceName ?? recipe.name} ${recipe.sourceCategory ?? recipe.category} ${recipe.ingredients.map((i) => i.$1).join(' ')}'
            .toLowerCase();
    if (text.contains('soup') ||
        text.contains('broth') ||
        text.contains('salad')) {
      return 300;
    }
    if (text.contains('fried') ||
        text.contains('cream') ||
        text.contains('butter') ||
        text.contains('cheese')) {
      return 700;
    }
    if (text.contains('rice') ||
        text.contains('pasta') ||
        text.contains('noodle') ||
        text.contains('curry')) {
      return 550;
    }
    if (text.contains('chicken') ||
        text.contains('beef') ||
        text.contains('pork') ||
        text.contains('lamb')) {
      return 600;
    }
    return 450;
  }

  bool _matchesSelectedFilters(Recipe recipe) {
    for (final group in _filters.entries) {
      if (group.value.isEmpty) continue;
      if (!group.value
          .any((option) => _recipeMatches(recipe, group.key, option))) {
        return false;
      }
    }
    return true;
  }

  bool _recipeMatches(Recipe recipe, String group, String option) {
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
      if (option == 'Breakfast') return text.contains('breakfast');
      if (option == 'Lunch') return text.contains('lunch');
      if (option == 'Dinner') return text.contains('dinner');
      if (option == 'Snack') return text.contains('snack');
      if (option == 'Shake') return text.contains('shake');
      if (option == 'Soup') return text.contains('soup');
      if (option == 'Smoothie') return text.contains('smoothie');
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
          'lettuce'
        ],
        'Fruits': [
          'fruit',
          'apple',
          'banana',
          'berry',
          'orange',
          'mango',
          'pineapple',
          'lemon'
        ],
        'Meat': ['chicken', 'beef', 'pork', 'lamb', 'bacon', 'turkey', 'meat'],
        'Fish': ['fish', 'salmon', 'tuna', 'cod', 'shrimp', 'prawn', 'seafood'],
        'Sweet': ['sugar', 'honey', 'chocolate', 'syrup', 'dessert', 'cake'],
      };
      final directMatch =
          terms[option]?.any(text.contains) ?? text.contains(normalized);
      if (directMatch) return true;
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
      if (option == 'Casserole') return text.contains('casserole');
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
        'prawn'
      ];
      const animal = [
        ...meat,
        'egg',
        'milk',
        'cheese',
        'butter',
        'cream',
        'yogurt',
        'honey'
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
      if (option == 'Low Calorie') return _estimateCalories(recipe) <= 450;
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
        if (!hasIngredientDetails) return text.contains('low fat');
        return !['butter', 'cream', 'oil', 'bacon', 'cheese']
            .any(text.contains);
      }
      if (option == 'Gluten Free') {
        if (!hasIngredientDetails) return text.contains('gluten free');
        return !['wheat', 'flour', 'bread', 'pasta', 'noodle', 'barley']
            .any(text.contains);
      }
      if (option == 'Lactose Free') {
        if (!hasIngredientDetails) return text.contains('lactose free');
        return !['milk', 'cheese', 'butter', 'cream', 'yogurt']
            .any(text.contains);
      }
      if (option == 'Sugar Free') {
        if (!hasIngredientDetails) return text.contains('sugar free');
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

  Future<void> _showFilters(BuildContext context) async {
    var caloriesEnabled = _filterCalories;
    var calorieRange = _calorieRange;
    final draft = <String, Set<String>>{
      for (final entry in _filters.entries) entry.key: {...entry.value},
    };
    final result = await showModalBottomSheet<
        (Map<String, Set<String>>, bool, RangeValues)>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheet) => StatefulBuilder(builder: (sheet, setSheet) {
        final estimatedCount = _recipes.where((recipe) {
          final filtersMatch = draft.entries.every((entry) =>
              entry.value.isEmpty ||
              entry.value
                  .any((value) => _recipeMatches(recipe, entry.key, value)));
          final estimate = _estimateCalories(recipe);
          return filtersMatch &&
              (!caloriesEnabled ||
                  (estimate >= calorieRange.start &&
                      estimate <= calorieRange.end));
        }).length;
        return FractionallySizedBox(
          heightFactor: .9,
          child: Column(children: [
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(children: [
                  Expanded(
                      child: Text(sheet.tr('Filter recipes', 'Lọc công thức'),
                          style: Theme.of(sheet).textTheme.titleLarge)),
                  TextButton(
                      onPressed: () => setSheet(() {
                            draft.clear();
                            caloriesEnabled = false;
                            calorieRange = const RangeValues(100, 900);
                          }),
                      child: Text(sheet.tr('Reset', 'Đặt lại'))),
                ])),
            Expanded(
                child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                    children: [
                  SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(sheet.tr('Energy Value', 'Năng lượng')),
                      subtitle: Text(sheet.tr('Estimated calories per serving',
                          'Calo ước tính mỗi khẩu phần')),
                      value: caloriesEnabled,
                      onChanged: (value) =>
                          setSheet(() => caloriesEnabled = value)),
                  RangeSlider(
                      values: calorieRange,
                      min: 100,
                      max: 900,
                      divisions: 16,
                      labels: RangeLabels('${calorieRange.start.round()}',
                          '${calorieRange.end.round()}'),
                      onChanged: caloriesEnabled
                          ? (value) => setSheet(() => calorieRange = value)
                          : null),
                  for (final group in _filterOptions.entries) ...[
                    const Divider(height: 24),
                    Text(sheet.tr(group.key, _filterGroupVietnamese(group.key)),
                        style: Theme.of(sheet)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    Wrap(spacing: 8, runSpacing: 2, children: [
                      for (final option in group.value)
                        FilterChip(
                            avatar: Icon(
                              _filterIcon(option),
                              size: 18,
                              color: draft[group.key]?.contains(option) ?? false
                                  ? sheet.palette.onBrand
                                  : _filterIconColor(option),
                            ),
                            label: Text(
                                sheet.tr(option, _recipeVietnamese(option))),
                            selected:
                                draft[group.key]?.contains(option) ?? false,
                            onSelected: (selected) => setSheet(() {
                                  final choices = draft.putIfAbsent(
                                      group.key, () => <String>{});
                                  if (selected) {
                                    choices.add(option);
                                  } else {
                                    choices.remove(option);
                                  }
                                })),
                    ]),
                  ],
                ])),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(
                        sheet, (draft, caloriesEnabled, calorieRange)),
                    child: Text(sheet.tr('See $estimatedCount recipes',
                        'Xem $estimatedCount công thức')),
                  ),
                ),
              ),
            ),
          ]),
        );
      }),
    );
    if (result != null && mounted) {
      setState(() {
        _filters
          ..clear()
          ..addAll(Map.fromEntries(result.$1.entries
              .where((entry) => entry.value.isNotEmpty)
              .map((entry) => MapEntry(entry.key, {...entry.value}))));
        _filterCalories = result.$2;
        _calorieRange = result.$3;
      });
    }
  }

  IconData _filterIcon(String option) => switch (option) {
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
        'Low Fat' || 'Low Calorie' => Icons.monitor_weight_rounded,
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

  Color _filterIconColor(String option) => switch (option) {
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
        'Low Calorie' ||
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

  Future<void> _generateRecipesFromPhoto(
      BuildContext context, LifestyleProvider life) async {
    final source = await showModalBottomSheet<ImageSource>(
        context: context,
        builder: (sheet) => SafeArea(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
              ListTile(
                  leading: const Icon(Icons.camera_alt_outlined),
                  title: Text(sheet.tr('Take a photo', 'Chụp ảnh')),
                  onTap: () => Navigator.pop(sheet, ImageSource.camera)),
              ListTile(
                  leading: const Icon(Icons.photo_library_outlined),
                  title:
                      Text(sheet.tr('Choose from gallery', 'Chọn từ thư viện')),
                  onTap: () => Navigator.pop(sheet, ImageSource.gallery)),
            ])));
    if (source == null || !context.mounted) return;
    final language = Localizations.localeOf(context).languageCode;
    final messenger = ScaffoldMessenger.of(context);
    final image = await ImagePicker().pickImage(
        source: source, imageQuality: 84, maxWidth: 1600, maxHeight: 1600);
    if (image == null || !mounted) return;
    setState(() => _generatingIngredientRecipes = true);
    try {
      final result = await ApiClient()
          .generateRecipesFromIngredients(File(image.path), language: language);
      if (!mounted || !context.mounted) return;
      final ingredients =
          (result['identified_ingredients'] as List<dynamic>? ?? [])
              .map((value) => value.toString())
              .toList();
      final recipes = (result['recipes'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .toList();
      await _showGeneratedRecipes(context, life, ingredients, recipes);
    } catch (error) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              ApiException.userMessageFor(error, languageCode: language),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _generatingIngredientRecipes = false);
    }
  }

  Future<void> _showGeneratedRecipes(
      BuildContext context,
      LifestyleProvider life,
      List<String> identified,
      List<Map<String, dynamic>> recipes) async {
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
                      sheet.tr('Recipes from your ingredients',
                          'Món ăn từ nguyên liệu của bạn'),
                      style: Theme.of(sheet).textTheme.titleLarge),
                  if (identified.isNotEmpty)
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                            '${sheet.tr('I can see', 'Nhận diện được')}: ${identified.join(', ')}',
                            style:
                                TextStyle(color: sheet.palette.textSecondary))),
                  for (final recipe in recipes)
                    Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(recipe['name']?.toString() ?? '',
                                      style: Theme.of(sheet)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.w800)),
                                  const SizedBox(height: 4),
                                  Text(recipe['description']?.toString() ?? ''),
                                  const SizedBox(height: 8),
                                  Text(
                                      '${recipe['prep_minutes']} min · ~${recipe['calories_per_serving']} kcal · P ${recipe['protein_g']}g · C ${recipe['carbs_g']}g · F ${recipe['fat_g']}g',
                                      style: TextStyle(
                                          color: sheet.palette.textSecondary,
                                          fontSize: 12)),
                                  const SizedBox(height: 8),
                                  for (final ingredient
                                      in (recipe['ingredients']
                                              as List<dynamic>? ??
                                          []))
                                    Text('• $ingredient'),
                                  const SizedBox(height: 8),
                                  for (final step in (recipe['instructions']
                                              as List<dynamic>? ??
                                          [])
                                      .asMap()
                                      .entries)
                                    Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 4),
                                        child: Text(
                                            '${step.key + 1}. ${step.value}')),
                                  const SizedBox(height: 8),
                                  OutlinedButton.icon(
                                      onPressed: () {
                                        life.addShoppingItems((recipe[
                                                        'ingredients']
                                                    as List<dynamic>? ??
                                                [])
                                            .map((value) => value.toString()));
                                        ScaffoldMessenger.of(sheet)
                                            .showSnackBar(SnackBar(
                                                content: Text(sheet.tr(
                                                    'Ingredients added to your grocery list.',
                                                    'Đã thêm nguyên liệu vào danh sách mua sắm.'))));
                                      },
                                      icon: const Icon(Icons.add_shopping_cart),
                                      label: Text(sheet.tr(
                                          'Add ingredients to grocery list',
                                          'Thêm nguyên liệu vào danh sách mua sắm'))),
                                ]))),
                  Text(
                      sheet.tr(
                          'Nutrition is an AI estimate. Double-check ingredients and cooking instructions before preparing.',
                          'Dinh dưỡng do AI ước tính. Hãy kiểm tra nguyên liệu và cách nấu trước khi thực hiện.'),
                      style: TextStyle(
                          color: sheet.palette.textSecondary, fontSize: 11)),
                ])));
  }

  Future<void> _showDetails(
    BuildContext context,
    Recipe summary,
    LifestyleProvider life,
  ) async {
    final source = await _service.details(summary.id);
    if (!context.mounted) return;
    if (source == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr(
              'Recipe details are unavailable.',
              'Chi tiết công thức hiện không khả dụng.',
            ),
          ),
        ),
      );
      return;
    }
    final language = Localizations.localeOf(context).languageCode;
    var recipe = source;
    var translating = language != 'en';
    var translationFailed = false;
    StateSetter? updateModal;
    BuildContext? modalContext;
    final translation = translating
        ? _service.localized(source, language)
        : Future<Recipe>.value(source);
    if (translating) {
      unawaited(
        translation.then(
          (localized) {
            recipe = localized;
            translating = false;
            translationFailed = identical(localized, source);
            if (modalContext?.mounted == true) updateModal?.call(() {});
          },
          onError: (_) {
            translating = false;
            translationFailed = true;
            if (modalContext?.mounted == true) updateModal?.call(() {});
          },
        ),
      );
    }
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.palette.surface,
      builder: (sheet) => StatefulBuilder(
        builder: (sheet, setModalState) {
          modalContext = sheet;
          updateModal = setModalState;
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                15,
                20,
                MediaQuery.viewInsetsOf(sheet).bottom + 20,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (recipe.thumbnail.isNotEmpty)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Image.network(
                          recipe.thumbnail,
                          width: double.infinity,
                          height: 210,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              const SizedBox(height: 70),
                        ),
                      ),
                    const SizedBox(height: 16),
                    Text(
                      recipe.name,
                      style: Theme.of(sheet).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    Text(
                      '${recipe.area} · ${recipe.category}',
                      style: TextStyle(color: sheet.palette.textSecondary),
                    ),
                    if (translating || translationFailed) ...[
                      const SizedBox(height: 10),
                      Text(
                        translating
                            ? sheet.tr(
                                'Translating recipe…', 'Đang dịch công thức…')
                            : sheet.tr(
                                'Translation unavailable; showing the original.',
                                'Chưa dịch được; đang hiển thị nội dung gốc.',
                              ),
                        style: TextStyle(color: sheet.palette.textSecondary),
                      ),
                    ],
                    const SizedBox(height: 19),
                    Text(
                      sheet.tr('Ingredients', 'Nguyên liệu'),
                      style: Theme.of(sheet).textTheme.titleLarge,
                    ),
                    for (final i in recipe.ingredients)
                      ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          Icons.circle,
                          color: sheet.palette.brand,
                          size: 8,
                        ),
                        title: Text(i.$1),
                        trailing: Text(
                          i.$2,
                          style: TextStyle(color: sheet.palette.textSecondary),
                        ),
                      ),
                    const SizedBox(height: 10),
                    Text(
                      sheet.tr('Cooking steps', 'Các bước nấu'),
                      style: Theme.of(sheet).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    ...recipe.instructions
                        .split(RegExp(r'\r?\n|(?<=[.!?])\s+(?=[A-Z0-9])'))
                        .where((s) => s.trim().isNotEmpty)
                        .toList()
                        .asMap()
                        .entries
                        .map(
                          (e) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Text(
                              '${e.key + 1}. ${e.value.trim()}',
                              style: const TextStyle(height: 1.4),
                            ),
                          ),
                        ),
                    if (recipe.source != null && recipe.source!.isNotEmpty)
                      SelectableText(
                        '${sheet.tr('Source', 'Nguồn')}: ${recipe.source}',
                        style: TextStyle(
                          fontSize: 11,
                          color: sheet.palette.textSecondary,
                        ),
                      ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => life.addShoppingItems(
                          recipe.ingredients.map(
                            (e) => e.$2.isEmpty ? e.$1 : '${e.$1} · ${e.$2}',
                          ),
                        ),
                        icon: const Icon(Icons.add_shopping_cart),
                        label: Text(
                          sheet.tr(
                            'Add ingredients to basket',
                            'Thêm nguyên liệu vào giỏ',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      sheet.tr(
                        'Recipe instructions provided by TheMealDB. Nutrition information may not be available.',
                        'Hướng dẫn từ TheMealDB. Thông tin dinh dưỡng có thể chưa có.',
                      ),
                      style: TextStyle(
                        color: sheet.palette.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _shopping(BuildContext context, LifestyleProvider life) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.palette.surface,
      builder: (sheet) => SafeArea(
        child: FractionallySizedBox(
            heightFactor: .78,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 10),
              child: Consumer<LifestyleProvider>(builder: (context, state, _) {
                final checkedCount = state.checkedShoppingItems.length;
                return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Expanded(
                            child: Text(
                                sheet.tr('Grocery list', 'Danh sách mua sắm'),
                                style: Theme.of(sheet).textTheme.titleLarge)),
                        TextButton(
                            onPressed: state.shoppingList.isEmpty
                                ? null
                                : state.clearShoppingList,
                            child: Text(sheet.tr('Clear all', 'Xóa tất cả'))),
                      ]),
                      if (state.shoppingList.isEmpty)
                        Expanded(
                            child: Center(
                                child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                              Icon(Icons.shopping_basket_outlined,
                                  size: 42, color: sheet.palette.textSecondary),
                              const SizedBox(height: 8),
                              Text(
                                  sheet.tr(
                                      'Add ingredients from a recipe to see them here.',
                                      'Thêm nguyên liệu từ công thức để xem chúng ở đây.'),
                                  textAlign: TextAlign.center),
                            ])))
                      else ...[
                        Text(
                            sheet.tr(
                                '$checkedCount of ${state.shoppingList.length} items checked',
                                'Đã chọn $checkedCount/${state.shoppingList.length} món'),
                            style:
                                TextStyle(color: sheet.palette.textSecondary)),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                            value: state.shoppingList.isEmpty
                                ? 0
                                : checkedCount / state.shoppingList.length,
                            color: sheet.palette.brand,
                            backgroundColor: sheet.palette.surfaceRaised),
                        const SizedBox(height: 8),
                        Expanded(
                            child: ListView.builder(
                                itemCount: state.shoppingList.length,
                                itemBuilder: (context, index) {
                                  final item = state.shoppingList[index];
                                  final checked =
                                      state.checkedShoppingItems.contains(item);
                                  return Dismissible(
                                      key: ValueKey(item),
                                      direction: DismissDirection.endToStart,
                                      onDismissed: (_) =>
                                          state.removeShoppingItem(item),
                                      background: Container(
                                          alignment: Alignment.centerRight,
                                          padding:
                                              const EdgeInsets.only(right: 20),
                                          color: sheet.palette.error,
                                          child: Icon(Icons.delete_outline,
                                              color: sheet.palette.onBrand)),
                                      child: CheckboxListTile(
                                          value: checked,
                                          onChanged: (value) =>
                                              state.toggleShoppingItem(
                                                  item, value ?? false),
                                          title: Text(item,
                                              style: TextStyle(
                                                  decoration: checked
                                                      ? TextDecoration
                                                          .lineThrough
                                                      : null,
                                                  color: checked
                                                      ? sheet
                                                          .palette.textSecondary
                                                      : sheet.palette.textPrimary)),
                                          secondary: IconButton(icon: const Icon(Icons.close_rounded), tooltip: sheet.tr('Remove item', 'Xóa món'), onPressed: () => state.removeShoppingItem(item)),
                                          controlAffinity: ListTileControlAffinity.leading));
                                })),
                        const SizedBox(height: 8),
                        SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                                onPressed: checkedCount == 0
                                    ? null
                                    : state.removeCheckedShoppingItems,
                                icon: const Icon(Icons.done_all_rounded),
                                label: Text(sheet.tr(
                                    'Finish shopping · remove checked',
                                    'Hoàn tất mua sắm · xóa món đã chọn')))),
                      ],
                    ]);
              }),
            )),
      ),
    );
  }
}

String _recipeVietnamese(String value) => switch (value) {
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
      'Low Calorie' => 'Ít calo',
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

String _filterGroupVietnamese(String group) => switch (group) {
      'Preparation Method' => 'Cách chuẩn bị',
      'Diets' => 'Chế độ ăn',
      'Ingredients' => 'Nguyên liệu',
      'Other' => 'Khác',
      _ => group,
    };

String _countryLabel(BuildContext context, String country) {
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
