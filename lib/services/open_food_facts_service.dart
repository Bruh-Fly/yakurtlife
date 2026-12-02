import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/food_result.dart';
import 'api_exception.dart';

class OpenFoodProduct {
  const OpenFoodProduct(
    this.name,
    this.kcal,
    this.protein,
    this.carbs,
    this.fat, {
    this.serving = '100 g',
    this.image,
  });

  final String name;
  final String serving;
  final int kcal;
  final double protein;
  final double carbs;
  final double fat;
  final String? image;

  factory OpenFoodProduct.fromOff(Map<String, dynamic> product) {
    final nutriments = product['nutriments'] as Map<String, dynamic>? ?? {};
    double readValue(List<String> keys) {
      for (final key in keys) {
        final value = nutriments[key];
        if (value is num) {
          return value.toDouble();
        }
        final parsed = double.tryParse('$value');
        if (parsed != null) {
          return parsed;
        }
      }
      return 0;
    }

    final rawName = (product['product_name'] as String?)?.trim();
    return OpenFoodProduct(
      rawName != null && rawName.isNotEmpty ? rawName : 'Food product',
      readValue(['energy-kcal_100g', 'energy-kcal_value']).round(),
      readValue(['proteins_100g']),
      readValue(['carbohydrates_100g']),
      readValue(['fat_100g']),
      serving: '100 g',
      image: product['image_front_small_url'] as String?,
    );
  }

  FoodResult toFoodResult(double grams) => FoodResult(
        name: name,
        calories: (kcal * grams / 100).round(),
        protein: protein * grams / 100,
        carbs: carbs * grams / 100,
        fat: fat * grams / 100,
        serving: '${grams.round()} g',
        servingGrams: grams,
      );
}

class OpenFoodFactsService {
  OpenFoodFactsService({http.Client? client})
      : _client = client ?? http.Client();

  final http.Client _client;
  static const _timeout = Duration(seconds: 12);
  static const _headers = <String, String>{
    'User-Agent': 'YakurtLife/1.0 (food tracker)',
  };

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
      'fields': 'product_name,nutriments,image_front_small_url',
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
          .where((food) => food.name != 'Food product')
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

  Future<OpenFoodProduct?> lookupBarcode(
    String code, {
    required String languageCode,
  }) async {
    final uri = Uri.https(
      'world.openfoodfacts.org',
      '/api/v2/product/${Uri.encodeComponent(code.trim())}.json',
      {'fields': 'product_name,nutriments,image_front_small_url'},
    );
    try {
      final response =
          await _client.get(uri, headers: _headers).timeout(_timeout);
      if (response.statusCode != 200) {
        return null;
      }
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      if (data['status'] != 1 || data['product'] is! Map<String, dynamic>) {
        return null;
      }
      return OpenFoodProduct.fromOff(data['product'] as Map<String, dynamic>);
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
}
