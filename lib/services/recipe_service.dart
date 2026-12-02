import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/recipe.dart';
import 'api_client.dart';
import 'app_database.dart';
import 'device_features_service.dart';

/// Uses TheMealDB's free development key. Keep this service replaceable so a
/// production API key/proxy can be configured without changing the UI.
class RecipeService {
  static const _base = 'https://www.themealdb.com/api/json/v1/1';
  final http.Client _client;
  final ApiClient _api;
  final AppDatabase? _db;
  final Map<String, Future<Recipe>> _pendingTranslations = {};

  RecipeService({http.Client? client, ApiClient? api, AppDatabase? db})
      : _client = client ?? http.Client(),
        _api = api ?? ApiClient(),
        _db = db;

  void close() => _client.close();

  Future<List<String>> areas({bool forceRefresh = false}) async {
    final json =
        await _get('/list.php', {'a': 'list'}, forceRefresh: forceRefresh);
    return (json['meals'] as List? ?? [])
        .map((e) => (e as Map<String, dynamic>)['strArea'] as String)
        .toList()
      ..sort();
  }

  Future<List<Recipe>> search(String query) async {
    final json = await _get('/search.php', {'s': query});
    return _recipes(json);
  }

  Future<List<Recipe>> byArea(String area, {bool forceRefresh = false}) async {
    final json =
        await _get('/filter.php', {'a': area}, forceRefresh: forceRefresh);
    return _recipes(json);
  }

  Future<List<Recipe>> byCategory(
    String category, {
    bool forceRefresh = false,
  }) async {
    final json =
        await _get('/filter.php', {'c': category}, forceRefresh: forceRefresh);
    return _recipes(json);
  }

  Future<Recipe?> details(String id) async {
    final json = await _get('/lookup.php', {'i': id});
    final meals = json['meals'] as List? ?? [];
    return meals.isEmpty
        ? null
        : Recipe.fromJson(meals.first as Map<String, dynamic>);
  }

  Future<List<Recipe>> localizedTitles(
    List<Recipe> recipes,
    String language,
  ) async {
    if (language == 'en' || recipes.isEmpty) {
      return recipes;
    }
    final translations = <String, Map<String, dynamic>>{};
    final pending = <Recipe>[];

    for (final recipe in recipes) {
      final cached = await _readTranslation(
        recipeId: recipe.id,
        language: language,
        kind: 'title',
      );
      if (cached == null) {
        pending.add(recipe);
      } else {
        translations[recipe.id] = cached;
      }
    }

    if (pending.isNotEmpty) {
      try {
        for (var start = 0; start < pending.length; start += 30) {
          final batch = pending.skip(start).take(30).toList();
          final values = <String>[
            for (final recipe in batch) ...[
              recipe.sourceName ?? recipe.name,
              recipe.sourceCategory ?? recipe.category,
            ],
          ];
          final localized = await DeviceFeaturesService.translateTexts(
            language: language,
            texts: values,
          );
          for (var i = 0; i < batch.length; i++) {
            final recipe = batch[i];
            final translation = <String, dynamic>{
              'id': recipe.id,
              'name': localized[i * 2],
              'category': localized[i * 2 + 1],
            };
            translations[recipe.id] = translation;
            await _writeTranslation(
              recipeId: recipe.id,
              language: language,
              kind: 'title',
              payload: translation,
            );
          }
        }
      } catch (_) {
        // Unsupported platforms/languages fall back to backend translation.
      }
    }

    final stillPending = pending
        .where((recipe) => !translations.containsKey(recipe.id))
        .toList();
    if (stillPending.isNotEmpty && await _api.hasStoredSession()) {
      for (var start = 0; start < stillPending.length; start += 30) {
        final batch = stillPending.skip(start).take(30).toList();
        try {
          final result = await _api.translateRecipeTitles(
            language: language,
            recipes: [
              for (final recipe in batch)
                {
                  'id': recipe.id,
                  'name': recipe.sourceName ?? recipe.name,
                  'area': recipe.area,
                  'category': recipe.sourceCategory ?? recipe.category,
                },
            ],
          );
          final batchIds = {for (final recipe in batch) recipe.id};
          for (final value in result) {
            final translation = value as Map<String, dynamic>;
            final id = translation['id'] as String?;
            if (id == null || !batchIds.contains(id)) {
              continue;
            }
            translations[id] = translation;
            await _writeTranslation(
              recipeId: id,
              language: language,
              kind: 'title',
              payload: translation,
            );
          }
        } catch (_) {
          break;
        }
      }
    }

    return recipes.map((recipe) {
      final translation = translations[recipe.id];
      return translation == null
          ? recipe
          : recipe.copyWith(
              name: translation['name'] as String?,
              category: translation['category'] as String?,
            );
    }).toList();
  }

  Future<Recipe> localized(Recipe recipe, String language) {
    if (language == 'en' || recipe.id.isEmpty) {
      return Future.value(recipe);
    }
    final requestKey = '$language:${recipe.id}';
    final pending = _pendingTranslations[requestKey];
    if (pending != null) {
      return pending;
    }
    final request = _localizedUncached(recipe, language);
    _pendingTranslations[requestKey] = request;
    return request.whenComplete(() => _pendingTranslations.remove(requestKey));
  }

  Future<Recipe> _localizedUncached(Recipe recipe, String language) async {
    final cached = await _readTranslation(
      recipeId: recipe.id,
      language: language,
      kind: 'detail',
    );
    if (cached != null) {
      return _translatedCopy(recipe, cached);
    }
    try {
      final sourceIngredients = recipe.ingredients;
      final sourceTags = recipe.tags;
      final sourceTexts = <String>[
        recipe.sourceName ?? recipe.name,
        recipe.area,
        recipe.sourceCategory ?? recipe.category,
        recipe.instructions,
        for (final ingredient in sourceIngredients) ingredient.$1,
        for (final ingredient in sourceIngredients) ingredient.$2,
        ...sourceTags,
      ];
      try {
        final values = await DeviceFeaturesService.translateTexts(
          language: language,
          texts: sourceTexts,
        );
        var offset = 0;
        final translated = <String, dynamic>{
          'name': values[offset++],
          'area': values[offset++],
          'category': values[offset++],
          'instructions': values[offset++],
          'ingredients': [
            for (var i = 0; i < sourceIngredients.length; i++)
              {
                'name': values[offset + i],
                'measure': values[offset + sourceIngredients.length + i],
              },
          ],
          'tags': values.sublist(offset + sourceIngredients.length * 2),
        };
        await _writeTranslation(
          recipeId: recipe.id,
          language: language,
          kind: 'detail',
          payload: translated,
        );
        return _translatedCopy(recipe, translated);
      } catch (_) {
        // Fall back to the server for unsupported device languages/platforms.
      }
      if (!await _api.hasStoredSession()) {
        return recipe;
      }
      final translated = await _api.translateRecipe({
        'language': language,
        'name': recipe.sourceName ?? recipe.name,
        'area': recipe.area,
        'category': recipe.sourceCategory ?? recipe.category,
        'instructions': recipe.instructions,
        'ingredients': [
          for (final item in recipe.ingredients)
            {'name': item.$1, 'measure': item.$2},
        ],
        'tags': recipe.tags,
      });
      await _writeTranslation(
        recipeId: recipe.id,
        language: language,
        kind: 'detail',
        payload: translated,
      );
      return _translatedCopy(recipe, translated);
    } catch (_) {
      return recipe;
    }
  }

  Future<Map<String, dynamic>?> _readTranslation({
    required String recipeId,
    required String language,
    required String kind,
  }) async {
    final db = _db;
    if (db != null) {
      final raw = await db.readRecipeTranslation(
        recipeId: recipeId,
        language: language,
        kind: kind,
      );
      if (raw == null) {
        return null;
      }
      try {
        return jsonDecode(raw) as Map<String, dynamic>;
      } catch (_) {
        return null;
      }
    }
    final prefs = await SharedPreferences.getInstance();
    final key = kind == 'title'
        ? 'yakurtlife_recipe_title_v2_${language}_$recipeId'
        : 'yakurtlife_recipe_v2_${recipeId}_$language';
    final raw = prefs.getString(key);
    if (raw == null) {
      return null;
    }
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      await prefs.remove(key);
      return null;
    }
  }

  Future<void> _writeTranslation({
    required String recipeId,
    required String language,
    required String kind,
    required Map<String, dynamic> payload,
  }) async {
    final encoded = jsonEncode(payload);
    final db = _db;
    if (db != null) {
      await db.writeRecipeTranslation(
        recipeId: recipeId,
        language: language,
        kind: kind,
        payloadJson: encoded,
      );
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    final key = kind == 'title'
        ? 'yakurtlife_recipe_title_v2_${language}_$recipeId'
        : 'yakurtlife_recipe_v2_${recipeId}_$language';
    await prefs.setString(key, encoded);
  }

  Recipe _translatedCopy(Recipe recipe, Map<String, dynamic> json) {
    final ingredients = (json['ingredients'] as List<dynamic>? ?? [])
        .map((value) => value as Map<String, dynamic>)
        .map(
          (value) => (
            value['name'] as String? ?? '',
            value['measure'] as String? ?? '',
          ),
        )
        .toList();
    return recipe.copyWith(
      name: json['name'] as String?,
      area: json['area'] as String?,
      category: json['category'] as String?,
      instructions: json['instructions'] as String?,
      ingredients: ingredients,
      tags: (json['tags'] as List<dynamic>? ?? []).cast<String>(),
    );
  }

  Future<Map<String, dynamic>> _get(
    String path,
    Map<String, String> params, {
    bool forceRefresh = false,
  }) async {
    final uri = Uri.parse('$_base$path').replace(queryParameters: params);
    final cacheKey = Uri.encodeComponent(uri.toString());
    final db = _db;

    if (db != null) {
      if (!forceRefresh) {
        final valid = await db.readValidRecipeCache(cacheKey);
        if (valid != null) {
          try {
            return jsonDecode(valid.payloadJson) as Map<String, dynamic>;
          } catch (_) {}
        }
      }
      try {
        final response =
            await _client.get(uri).timeout(const Duration(seconds: 15));
        if (response.statusCode != 200) {
          throw const RecipeApiException('Recipe service is unavailable.');
        }
        await db.writeRecipeCache(
          cacheKey: cacheKey,
          payloadJson: response.body,
        );
        return jsonDecode(response.body) as Map<String, dynamic>;
      } catch (_) {
        final stale =
            await db.readValidRecipeCache(cacheKey, allowExpired: true);
        if (stale != null) {
          return jsonDecode(stale.payloadJson) as Map<String, dynamic>;
        }
        rethrow;
      }
    }

    final prefs = await SharedPreferences.getInstance();
    final prefKey = 'caloai_recipe_cache_$cacheKey';
    final cached = prefs.getString(prefKey);
    final cachedAt = prefs.getInt('${prefKey}_time');
    if (!forceRefresh &&
        cached != null &&
        cachedAt != null &&
        DateTime.now().millisecondsSinceEpoch - cachedAt <
            const Duration(hours: 24).inMilliseconds) {
      return jsonDecode(cached) as Map<String, dynamic>;
    }
    try {
      final response =
          await _client.get(uri).timeout(const Duration(seconds: 15));
      if (response.statusCode != 200) {
        throw const RecipeApiException('Recipe service is unavailable.');
      }
      await prefs.setString(prefKey, response.body);
      await prefs.setInt(
        '${prefKey}_time',
        DateTime.now().millisecondsSinceEpoch,
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      if (cached != null) {
        return jsonDecode(cached) as Map<String, dynamic>;
      }
      rethrow;
    }
  }

  List<Recipe> _recipes(Map<String, dynamic> json) =>
      (json['meals'] as List? ?? [])
          .map((e) => Recipe.fromJson(e as Map<String, dynamic>))
          .toList();
}

class RecipeApiException implements Exception {
  const RecipeApiException(this.message);
  final String message;
}
