import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/food_result.dart';
import 'api_exception.dart';

enum BarcodeLookupStatus { found, missingNutrition, notFound }

class BarcodeLookupResult {
  const BarcodeLookupResult({
    required this.status,
    required this.barcode,
    this.product,
  });

  final BarcodeLookupStatus status;
  final String barcode;
  final OpenFoodProduct? product;
}

class OpenFoodProduct {
  const OpenFoodProduct(
    this.name,
    this.kcal,
    this.protein,
    this.carbs,
    this.fat, {
    this.serving = '100 g',
    this.image,
    this.barcode,
    this.hasPer100g = true,
    this.kcalPer100g,
    this.proteinPer100g,
    this.carbsPer100g,
    this.fatPer100g,
    this.servingSizeLabel,
    this.servingQuantityGrams,
    this.kcalPerServing,
    this.proteinPerServing,
    this.carbsPerServing,
    this.fatPerServing,
  });

  final String name;
  final String serving;
  final int kcal;
  final double protein;
  final double carbs;
  final double fat;
  final String? image;
  final String? barcode;

  final bool hasPer100g;
  final int? kcalPer100g;
  final double? proteinPer100g;
  final double? carbsPer100g;
  final double? fatPer100g;

  final String? servingSizeLabel;
  final double? servingQuantityGrams;
  final int? kcalPerServing;
  final double? proteinPerServing;
  final double? carbsPerServing;
  final double? fatPerServing;

  bool get hasPerServing => kcalPerServing != null;
  bool get hasNutritionData => hasPer100g || hasPerServing;

  int get effectiveKcalPer100g => kcalPer100g ?? kcal;
  double get effectiveProteinPer100g => proteinPer100g ?? protein;
  double get effectiveCarbsPer100g => carbsPer100g ?? carbs;
  double get effectiveFatPer100g => fatPer100g ?? fat;

  factory OpenFoodProduct.fromOff(
    Map<String, dynamic> product, {
    String? barcode,
  }) {
    final nutriments = product['nutriments'] as Map<String, dynamic>? ?? {};

    double? readNullable(List<String> keys) {
      for (final key in keys) {
        final value = nutriments[key];
        if (value is num) {
          return value.toDouble();
        }
        if (value is String && value.trim().isNotEmpty) {
          final parsed = double.tryParse(value.trim().replaceAll(',', '.'));
          if (parsed != null) {
            return parsed;
          }
        }
      }
      return null;
    }

    double? kcal100 = readNullable(['energy-kcal_100g']);
    if (kcal100 == null) {
      final kj100 = readNullable(['energy-kj_100g', 'energy_100g']);
      if (kj100 != null) {
        kcal100 = kj100 / 4.184;
      }
    }
    final protein100 = readNullable(['proteins_100g']);
    final carbs100 = readNullable(['carbohydrates_100g']);
    final fat100 = readNullable(['fat_100g']);

    final rawServingSize = (product['serving_size'] as String?)?.trim();
    final servingLabel = rawServingSize != null && rawServingSize.isNotEmpty
        ? rawServingSize
        : null;
    final servingQty = _parseDouble(product['serving_quantity']) ??
        _parseGramsFromServingText(servingLabel);

    double? kcalServing = readNullable(['energy-kcal_serving']);
    if (kcalServing == null) {
      final kjServing = readNullable(['energy-kj_serving', 'energy_serving']);
      if (kjServing != null) {
        kcalServing = kjServing / 4.184;
      }
    }
    var proteinServing = readNullable(['proteins_serving']);
    var carbsServing = readNullable(['carbohydrates_serving']);
    var fatServing = readNullable(['fat_serving']);

    if (servingQty != null && servingQty > 0 && kcal100 != null) {
      final factor = servingQty / 100.0;
      kcalServing ??= kcal100 * factor;
      proteinServing ??= protein100 != null ? protein100 * factor : null;
      carbsServing ??= carbs100 != null ? carbs100 * factor : null;
      fatServing ??= fat100 != null ? fat100 * factor : null;
    }

    final rawName = (product['product_name'] as String?)?.trim();
    final has100 = kcal100 != null;
    final displayKcal = (kcal100 ?? kcalServing ?? 0).round();
    final displayProtein = protein100 ?? proteinServing ?? 0;
    final displayCarbs = carbs100 ?? carbsServing ?? 0;
    final displayFat = fat100 ?? fatServing ?? 0;

    return OpenFoodProduct(
      rawName != null && rawName.isNotEmpty ? rawName : 'Food product',
      displayKcal,
      displayProtein,
      displayCarbs,
      displayFat,
      serving: has100 ? '100 g' : (servingLabel ?? '1 serving'),
      image: product['image_front_small_url'] as String?,
      barcode: barcode ?? (product['code'] as String?)?.trim(),
      hasPer100g: has100,
      kcalPer100g: kcal100?.round(),
      proteinPer100g: protein100,
      carbsPer100g: carbs100,
      fatPer100g: fat100,
      servingSizeLabel: servingLabel ??
          (servingQty != null ? '${servingQty.round()} g' : null),
      servingQuantityGrams: servingQty,
      kcalPerServing: kcalServing?.round(),
      proteinPerServing: proteinServing,
      carbsPerServing: carbsServing,
      fatPerServing: fatServing,
    );
  }

  static double? _parseDouble(Object? raw) {
    if (raw is num) {
      return raw.toDouble();
    }
    if (raw is String && raw.trim().isNotEmpty) {
      return double.tryParse(raw.trim().replaceAll(',', '.'));
    }
    return null;
  }

  static double? _parseGramsFromServingText(String? text) {
    if (text == null || text.isEmpty) {
      return null;
    }
    final match = RegExp(
      r'(\d+(?:[.,]\d+)?)\s*(?:g|ml)\b',
      caseSensitive: false,
    ).firstMatch(text);
    if (match == null) {
      return null;
    }
    return double.tryParse(match.group(1)!.replaceAll(',', '.'));
  }

  FoodResult toFoodResult(double grams) => FoodResult(
        name: name,
        calories: (effectiveKcalPer100g * grams / 100).round(),
        protein: effectiveProteinPer100g * grams / 100,
        carbs: effectiveCarbsPer100g * grams / 100,
        fat: effectiveFatPer100g * grams / 100,
        serving: '${grams.round()} g',
        servingGrams: grams,
      );

  FoodResult toServingFoodResult(double servings) {
    final baseKcal = kcalPerServing ?? effectiveKcalPer100g;
    final baseProtein = proteinPerServing ?? effectiveProteinPer100g;
    final baseCarbs = carbsPerServing ?? effectiveCarbsPer100g;
    final baseFat = fatPerServing ?? effectiveFatPer100g;
    final label = servingSizeLabel ?? serving;
    final countText = servings == servings.roundToDouble()
        ? '${servings.round()}'
        : servings.toStringAsFixed(1);
    return FoodResult(
      name: name,
      calories: (baseKcal * servings).round(),
      protein: baseProtein * servings,
      carbs: baseCarbs * servings,
      fat: baseFat * servings,
      serving: '$countText × $label',
      servingGrams: servingQuantityGrams != null
          ? servingQuantityGrams! * servings
          : null,
    );
  }
}

class OpenFoodFactsService {
  OpenFoodFactsService({http.Client? client})
      : _client = client ?? http.Client();

  final http.Client _client;
  static const _timeout = Duration(seconds: 12);
  static const _headers = <String, String>{
    'User-Agent': 'YakurtLife/1.0 (food tracker)',
  };
  static const _productFields =
      'code,product_name,nutriments,image_front_small_url,serving_size,serving_quantity';

  static const List<OpenFoodProduct> sampleFoods = <OpenFoodProduct>[
    OpenFoodProduct('White rice, cooked', 130, 2.7, 28.2, .3),
    OpenFoodProduct('Chicken breast, cooked', 165, 31, 0, 3.6),
    OpenFoodProduct('Banana', 89, 1.1, 22.8, .3),
    OpenFoodProduct('Olive oil', 884, 0, 0, 100),
    OpenFoodProduct('Broccoli, cooked', 35, 2.4, 7.2, .4),
    OpenFoodProduct('Avocado', 160, 2, 8.5, 14.7),
    OpenFoodProduct('Egg, whole', 143, 12.6, .7, 9.5),
    OpenFoodProduct('Strawberries', 32, .7, 7.7, .3),
  ];

  void close() => _client.close();

  Future<List<OpenFoodProduct>> search(
    String query, {
    required String languageCode,
  }) async {
    final uri = Uri.https('world.openfoodfacts.org', '/cgi/search.pl', {
      'search_terms': query.trim(),
      'search_simple': '1',
      'action': 'process',
      'json': '1',
      'page_size': '30',
      'fields': _productFields,
      'lc': languageCode,
    });
    try {
      final response =
          await _client.get(uri, headers: _headers).timeout(_timeout);
      if (response.statusCode != 200) {
        throw ApiException(
          code: 'server',
          userMessage: ApiException.defaultMessage(languageCode: languageCode),
          debugMessage: 'OpenFoodFacts search failed (${response.statusCode})',
          statusCode: response.statusCode,
        )..logIfDebug();
      }
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final products =
          (json['products'] as List? ?? []).whereType<Map<String, dynamic>>();
      return products
          .map(OpenFoodProduct.fromOff)
          .where((food) => food.name != 'Food product' && food.hasNutritionData)
          .toList();
    } on TimeoutException catch (error) {
      throw ApiException(
        code: 'timeout',
        userMessage: ApiException.timeoutMessage(languageCode: languageCode),
        debugMessage: 'OpenFoodFacts search timeout: $error',
      )..logIfDebug();
    } on SocketException catch (error) {
      throw ApiException(
        code: 'network',
        userMessage: ApiException.networkMessage(languageCode: languageCode),
        debugMessage: 'OpenFoodFacts search socket error: ${error.message}',
      )..logIfDebug();
    }
  }

  Future<BarcodeLookupResult> lookupBarcodeDetailed(
    String code, {
    required String languageCode,
  }) async {
    final trimmed = code.trim();
    final uri = Uri.https(
      'world.openfoodfacts.org',
      '/api/v2/product/${Uri.encodeComponent(trimmed)}.json',
      {'fields': _productFields},
    );
    try {
      final response =
          await _client.get(uri, headers: _headers).timeout(_timeout);
      if (response.statusCode == 404) {
        return BarcodeLookupResult(
          status: BarcodeLookupStatus.notFound,
          barcode: trimmed,
        );
      }
      if (response.statusCode != 200) {
        throw ApiException(
          code: 'server',
          userMessage: ApiException.defaultMessage(languageCode: languageCode),
          debugMessage: 'OpenFoodFacts barcode failed (${response.statusCode})',
          statusCode: response.statusCode,
        )..logIfDebug();
      }
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      if (data['status'] != 1 || data['product'] is! Map<String, dynamic>) {
        return BarcodeLookupResult(
          status: BarcodeLookupStatus.notFound,
          barcode: trimmed,
        );
      }
      final product = OpenFoodProduct.fromOff(
        data['product'] as Map<String, dynamic>,
        barcode: trimmed,
      );
      if (!product.hasNutritionData) {
        return BarcodeLookupResult(
          status: BarcodeLookupStatus.missingNutrition,
          barcode: trimmed,
          product: product,
        );
      }
      return BarcodeLookupResult(
        status: BarcodeLookupStatus.found,
        barcode: trimmed,
        product: product,
      );
    } on TimeoutException catch (error) {
      throw ApiException(
        code: 'timeout',
        userMessage: ApiException.timeoutMessage(languageCode: languageCode),
        debugMessage: 'OpenFoodFacts barcode timeout: $error',
      )..logIfDebug();
    } on SocketException catch (error) {
      throw ApiException(
        code: 'network',
        userMessage: ApiException.networkMessage(languageCode: languageCode),
        debugMessage: 'OpenFoodFacts barcode socket error: ${error.message}',
      )..logIfDebug();
    }
  }

  Future<OpenFoodProduct?> lookupBarcode(
    String code, {
    required String languageCode,
  }) async {
    final result = await lookupBarcodeDetailed(
      code,
      languageCode: languageCode,
    );
    return result.status == BarcodeLookupStatus.found ? result.product : null;
  }
}
