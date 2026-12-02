import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../models/food_result.dart';
import '../models/meal_entry.dart';
import '../models/user_profile.dart';
import 'api_exception.dart';

abstract class TokenStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

class SecureTokenStore implements TokenStore {
  const SecureTokenStore([
    FlutterSecureStorage storage = const FlutterSecureStorage(),
  ]) : _storage = storage;

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

class ApiClient {
  static final ApiClient _instance = ApiClient._internal();

  factory ApiClient() => _instance;

  ApiClient._internal({
    http.Client? client,
    TokenStore? tokenStore,
    String? baseUrl,
  })  : _client = client ?? http.Client(),
        _tokenStore = tokenStore ?? const SecureTokenStore(),
        _baseUrlOverride = baseUrl;

  @visibleForTesting
  ApiClient.forTesting({
    required http.Client client,
    required TokenStore tokenStore,
    String baseUrl = 'https://test.local',
    this.onSessionExpired,
  })  : _client = client,
        _tokenStore = tokenStore,
        _baseUrlOverride = baseUrl;

  static const _envBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:8000',
  );
  static const _accessKey = 'caloai_access_token';
  static const _refreshKey = 'caloai_refresh_token';
  // Render's free instance can take around a minute to wake after inactivity.
  static const _requestTimeout = Duration(seconds: 90);

  final http.Client _client;
  final TokenStore _tokenStore;
  final String? _baseUrlOverride;
  VoidCallback? onSessionExpired;
  Future<bool>? _refreshInFlight;
  bool _sessionExpiredNotified = false;

  String get _baseUrl => _baseUrlOverride ?? _envBaseUrl;

  Future<bool> hasStoredSession() async =>
      await _tokenStore.read(_refreshKey) != null;

  Future<void> signInWithGoogle(String idToken) async {
    final response = await _sendJson(
      'POST',
      '/api/v1/auth/google',
      body: {'id_token': idToken},
      authenticated: false,
    );
    await _saveTokens(_decode(response) as Map<String, dynamic>);
    _sessionExpiredNotified = false;
  }

  Future<void> signOut() async {
    final refresh = await _tokenStore.read(_refreshKey);
    if (refresh != null) {
      try {
        await _sendJson(
          'POST',
          '/api/v1/auth/logout',
          body: {'refresh_token': refresh},
        );
      } catch (_) {
        // Local sign-out must still complete when the server is unavailable.
      }
    }
    await _tokenStore.delete(_accessKey);
    await _tokenStore.delete(_refreshKey);
    _sessionExpiredNotified = false;
  }

  Future<Map<String, dynamic>> getUsage() async {
    final response = await _send('GET', '/api/v1/me/usage');
    return _decode(response) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getRewards() async {
    final response = await _send('GET', '/api/v1/me/rewards');
    return _decode(response) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> claimRewardChest(
      DateTime date, String period) async {
    final response = await _sendJson(
      'POST',
      '/api/v1/me/rewards/chests/$period/claim',
      body: {'date': _dateKey(date)},
    );
    return _decode(response) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> buyStreakShield() async {
    final response =
        await _sendJson('POST', '/api/v1/me/rewards/streak-shields', body: {});
    return _decode(response) as Map<String, dynamic>;
  }

  static String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  Future<Map<String, dynamic>> getSubscription() async {
    final response = await _send('GET', '/api/v1/me/subscription');
    return _decode(response) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> verifyGooglePlaySubscription({
    required String productId,
    required String purchaseToken,
  }) async {
    final response = await _sendJson(
      'POST',
      '/api/v1/me/subscription/google-play/verify',
      body: {'product_id': productId, 'purchase_token': purchaseToken},
    );
    return _decode(response) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getAdminCapabilities() async {
    final response = await _send('GET', '/api/v1/me/admin-capabilities');
    return _decode(response) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getAdminOverview() async {
    final response = await _send('GET', '/api/v1/admin/overview');
    return _decode(response) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getAdminFeedbackMetrics() async {
    final response = await _send(
      'GET',
      '/api/v1/admin/metrics/food-analysis-feedback',
    );
    return _decode(response) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getAdminUsers({String query = ''}) async {
    final suffix = query.trim().isEmpty
        ? ''
        : '?query=${Uri.encodeQueryComponent(query.trim())}';
    final response = await _send('GET', '/api/v1/admin/users$suffix');
    return _decode(response) as Map<String, dynamic>;
  }

  Future<void> updateAdminUserRole(String userId, String role) async {
    final response = await _sendJson(
      'PATCH',
      '/api/v1/admin/users/$userId/role',
      body: {'role': role},
    );
    _decode(response);
  }

  Future<void> updateAdminUserStatus(String userId, bool isActive) async {
    final response = await _sendJson(
      'PATCH',
      '/api/v1/admin/users/$userId/status',
      body: {'is_active': isActive},
    );
    _decode(response);
  }

  Future<Map<String, dynamic>> getAdminAuditEvents() async {
    final response = await _send('GET', '/api/v1/admin/audit-events');
    return _decode(response) as Map<String, dynamic>;
  }

  Future<void> deleteAccount() async {
    final response = await _send('DELETE', '/api/v1/me/account');
    _decode(response);
    await _tokenStore.delete(_accessKey);
    await _tokenStore.delete(_refreshKey);
    _sessionExpiredNotified = false;
  }

  Future<void> resetAccountData() async {
    final response = await _sendJson('POST', '/api/v1/me/reset', body: {});
    if (response.statusCode != 204) _decode(response);
  }

  Future<UserProfile?> loadProfile() async {
    final response = await _send('GET', '/api/v1/me/profile');
    if (response.statusCode == 404) return null;
    final json = _decode(response) as Map<String, dynamic>;
    return _profileFromApi(json);
  }

  Future<void> saveProfile(UserProfile profile) async {
    final body = {
      'name': profile.name,
      'first_name': profile.firstName,
      'last_name': profile.lastName,
      'city': profile.city,
      'birth_date': profile.birthDate?.toIso8601String().split('T').first,
      'food_country': profile.foodCountry,
      'unit_system': profile.unitSystem,
      'steps_goal': profile.stepsGoal,
      'goal': profile.goal,
      'goal_rate': profile.rate,
      'sex': profile.sex,
      'age': profile.age,
      'height': profile.height,
      'weight': profile.weight,
      'target_weight': profile.targetWeight,
      'activity': profile.activity,
      'diet': profile.diet,
      'meals_per_day': profile.mealsPerDay,
      'exercise': profile.exercise,
      'sleep': profile.sleep,
      'daily_calories': profile.dailyCalories,
      'protein_goal': profile.proteinGoal,
      'carbs_goal': profile.carbsGoal,
      'fat_goal': profile.fatGoal,
      'photo_url': profile.photoUrl,
    };
    await _sendJson('PUT', '/api/v1/me/profile', body: body);
  }

  Future<void> updateNutritionGoals({
    required int calories,
    required double protein,
    required double carbs,
    required double fat,
  }) async {
    await _sendJson(
      'PATCH',
      '/api/v1/me/goals',
      body: {
        'daily_calories': calories,
        'protein_goal': protein,
        'carbs_goal': carbs,
        'fat_goal': fat,
      },
    );
  }

  Future<FoodResult> analyzeFood(File image, {String language = 'vi'}) async {
    Future<http.Response> send(String? authToken) async {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$_baseUrl/api/v1/food/analyze'),
      )
        ..headers['Accept-Language'] = language
        ..files.add(await http.MultipartFile.fromPath('image', image.path));
      if (authToken != null) {
        request.headers['Authorization'] = 'Bearer $authToken';
      }
      return http.Response.fromStream(
        await _client.send(request).timeout(const Duration(seconds: 60)),
      );
    }

    try {
      final token = await _tokenStore.read(_accessKey);
      var response = await send(token);
      if (response.statusCode == 401) {
        if (await _refreshAccessToken()) {
          response = await send(await _tokenStore.read(_accessKey));
        } else {
          throw ApiException(
            code: 'unauthorized',
            userMessage:
                ApiException.unauthorizedMessage(languageCode: language),
            debugMessage: 'Access token refresh failed during analyzeFood',
            statusCode: 401,
          )..logIfDebug();
        }
      }
      if (response.statusCode == 429) {
        throw ApiException(
          code: 'rate_limited',
          userMessage: ApiException.rateLimitedMessage(languageCode: language),
          debugMessage: 'Food analysis rate limit reached (429)',
          statusCode: 429,
        )..logIfDebug();
      }
      final json = _decode(response) as Map<String, dynamic>;
      return FoodResult.fromJson(json);
    } on TimeoutException catch (error) {
      throw ApiException(
        code: 'timeout',
        userMessage: ApiException.timeoutMessage(languageCode: language),
        debugMessage: 'analyzeFood timeout after 60s ($_baseUrl): $error',
      )..logIfDebug();
    } on SocketException catch (error) {
      throw ApiException(
        code: 'network',
        userMessage: ApiException.networkMessage(languageCode: language),
        debugMessage: 'analyzeFood socket error ($_baseUrl): ${error.message}',
      )..logIfDebug();
    }
  }

  Future<Map<String, dynamic>> generateRecipesFromIngredients(
    File image, {
    String language = 'vi',
  }) async {
    Future<http.Response> send(String? authToken) async {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$_baseUrl/api/v1/recipes/from-ingredients'),
      )
        ..headers['Accept-Language'] = language
        ..files.add(await http.MultipartFile.fromPath('image', image.path));
      if (authToken != null) {
        request.headers['Authorization'] = 'Bearer $authToken';
      }
      return http.Response.fromStream(
        await _client.send(request).timeout(const Duration(seconds: 60)),
      );
    }

    try {
      final token = await _tokenStore.read(_accessKey);
      var response = await send(token);
      if (response.statusCode == 401) {
        if (await _refreshAccessToken()) {
          response = await send(await _tokenStore.read(_accessKey));
        } else {
          throw ApiException(
            code: 'unauthorized',
            userMessage:
                ApiException.unauthorizedMessage(languageCode: language),
            debugMessage:
                'Access token refresh failed during generateRecipesFromIngredients',
            statusCode: 401,
          )..logIfDebug();
        }
      }
      return _decode(response) as Map<String, dynamic>;
    } on TimeoutException catch (error) {
      throw ApiException(
        code: 'timeout',
        userMessage: ApiException.timeoutMessage(languageCode: language),
        debugMessage:
            'generateRecipesFromIngredients timeout ($_baseUrl): $error',
      )..logIfDebug();
    } on SocketException catch (error) {
      throw ApiException(
        code: 'network',
        userMessage: ApiException.networkMessage(languageCode: language),
        debugMessage:
            'generateRecipesFromIngredients socket error ($_baseUrl): ${error.message}',
      )..logIfDebug();
    }
  }

  Future<({String mealId, String itemId})> logMeal(
    FoodResult result,
    DateTime consumedAt, {
    String mealType = 'other',
    String? clientId,
  }) async {
    final body = <String, dynamic>{
      if (clientId != null) 'client_id': clientId,
      'consumed_at': consumedAt.toUtc().toIso8601String(),
      'nutrition_date':
          '${consumedAt.year.toString().padLeft(4, '0')}-${consumedAt.month.toString().padLeft(2, '0')}-${consumedAt.day.toString().padLeft(2, '0')}',
      'meal_type': mealType,
      'analysis_id': result.analysisId,
      'items': [
        {
          'analysis_id': result.analysisId,
          'name': result.name,
          'serving': result.serving,
          'serving_grams': result.servingGrams ?? _servingGrams(result.serving),
          'calories': result.calories,
          'protein': result.protein,
          'carbs': result.carbs,
          'fat': result.fat,
        },
      ],
    };
    final json = _decode(
      await _sendJson(
        'POST',
        '/api/v1/me/meals',
        body: body,
        extraHeaders: clientId == null ? null : {'Idempotency-Key': clientId},
      ),
    ) as Map<String, dynamic>;
    return (
      mealId: json['id'] as String,
      itemId: (json['item_ids'] as List<dynamic>).first as String,
    );
  }

  Future<({String mealId, String itemId})> logManualMeal({
    required String name,
    required int calories,
    required double protein,
    required double carbs,
    required double fat,
    required String serving,
    required DateTime consumedAt,
    required String mealType,
    double? servingGrams,
    String? clientId,
  }) async {
    final date =
        '${consumedAt.year.toString().padLeft(4, '0')}-${consumedAt.month.toString().padLeft(2, '0')}-${consumedAt.day.toString().padLeft(2, '0')}';
    final json = _decode(
      await _sendJson(
        'POST',
        '/api/v1/me/meals',
        body: {
          if (clientId != null) 'client_id': clientId,
          'consumed_at': consumedAt.toUtc().toIso8601String(),
          'nutrition_date': date,
          'meal_type': mealType,
          'items': [
            {
              'name': name,
              'serving': serving,
              'serving_grams': servingGrams ?? _servingGrams(serving),
              'calories': calories,
              'protein': protein,
              'carbs': carbs,
              'fat': fat,
            },
          ],
        },
        extraHeaders: clientId == null ? null : {'Idempotency-Key': clientId},
      ),
    ) as Map<String, dynamic>;
    return (
      mealId: json['id'] as String,
      itemId: (json['item_ids'] as List<dynamic>).first as String,
    );
  }

  Future<({String id, DateTime recordedOn, double weightKg, String? note})>
      addWeightEntry({
    required DateTime recordedOn,
    required double weightKg,
    String? note,
    String? clientId,
  }) async {
    final date = _dateKey(recordedOn);
    final json = _decode(
      await _sendJson(
        'POST',
        '/api/v1/me/weight',
        body: {
          if (clientId != null) 'client_id': clientId,
          'recorded_on': date,
          'weight_kg': weightKg,
          'note': note,
        },
        extraHeaders: clientId == null ? null : {'Idempotency-Key': clientId},
      ),
    ) as Map<String, dynamic>;
    return (
      id: json['id'].toString(),
      recordedOn: DateTime.parse(json['recorded_on'] as String),
      weightKg: _number(json['weight_kg']),
      note: json['note'] as String?,
    );
  }

  Future<
      List<
          ({
            String id,
            DateTime recordedOn,
            double weightKg,
            String? note
          })>> listWeightEntries() async {
    final response = await _send('GET', '/api/v1/me/weight');
    final list = _decode(response) as List<dynamic>;
    return [
      for (final raw in list)
        if (raw is Map<String, dynamic>)
          (
            id: raw['id'].toString(),
            recordedOn: DateTime.parse(raw['recorded_on'] as String),
            weightKg: _number(raw['weight_kg']),
            note: raw['note'] as String?,
          ),
    ];
  }

  Future<void> updateMealItem(MealEntry meal) async {
    if (meal.mealId == null || meal.itemId == null) return;
    await _sendJson(
      'PATCH',
      '/api/v1/me/meals/${meal.mealId}/items/${meal.itemId}',
      body: {
        'name': meal.name,
        'serving': meal.serving,
        'serving_grams': meal.servingGrams,
        'calories': meal.calories,
        'protein': meal.protein,
        'carbs': meal.carbs,
        'fat': meal.fat,
      },
    );
  }

  Future<void> submitFoodAnalysisFeedback({
    required String analysisId,
    required bool accurate,
    String? reason,
  }) async {
    await _sendJson(
      'POST',
      '/api/v1/me/food/analyses/$analysisId/feedback',
      body: {'accurate': accurate, 'reason': reason},
    );
  }

  Future<void> deleteMeal(String id, {String? mealId, String? itemId}) async {
    final path = mealId != null && itemId != null
        ? '/api/v1/me/meals/$mealId/items/$itemId'
        : '/api/v1/me/meals/$id';
    final response = await _send('DELETE', path);
    if (response.statusCode == 404) return;
    _decode(response);
  }

  Future<List<MealEntry>> loadMeals() async {
    final response = await _send('GET', '/api/v1/me/meals');
    final list = _decode(response) as List<dynamic>;
    final meals = list.map((value) {
      final meal = value as Map<String, dynamic>;
      final items = meal['items'] as List<dynamic>;
      final timestamp = DateTime.parse(meal['timestamp'] as String).toLocal();
      final entries = <MealEntry>[];
      for (final itemValue in items) {
        final item = itemValue as Map<String, dynamic>;
        final itemId = item['id'] as String;
        entries.add(
          MealEntry(
            id: itemId,
            itemId: itemId,
            mealId: meal['id'] as String,
            name: item['name'] as String,
            calories: _number(item['calories']).round(),
            protein: _number(item['protein']),
            carbs: _number(item['carbs']),
            fat: _number(item['fat']),
            serving: item['serving'] as String? ?? '1 serving',
            servingGrams: _optionalNumber(item['serving_grams']),
            timestamp: timestamp,
            mealType: meal['meal_type'] as String? ?? 'other',
          ),
        );
      }
      return entries;
    }).toList();
    return meals.expand((items) => items).toList();
  }

  Future<Map<String, dynamic>> translateRecipe(
    Map<String, dynamic> recipe,
  ) async {
    final response = await _sendJson(
      'POST',
      '/api/v1/recipes/translate',
      body: recipe,
    );
    return _decode(response) as Map<String, dynamic>;
  }

  Future<List<dynamic>> translateRecipeTitles({
    required String language,
    required List<Map<String, dynamic>> recipes,
  }) async {
    final response = await _sendJson(
      'POST',
      '/api/v1/recipes/translate-titles',
      body: {'language': language, 'recipes': recipes},
    );
    final json = _decode(response) as Map<String, dynamic>;
    return json['recipes'] as List<dynamic>;
  }

  static double? _servingGrams(String serving) {
    final match = RegExp(
      r'\((\d+(?:[.,]\d+)?)\s*g\)',
      caseSensitive: false,
    ).firstMatch(serving);
    if (match == null) return null;
    return double.tryParse(match.group(1)!.replaceAll(',', '.'));
  }

  static double _number(Object? value) => _optionalNumber(value) ?? 0;

  static double? _optionalNumber(Object? value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value.trim());
    return null;
  }

  Future<http.Response> _sendJson(
    String method,
    String path, {
    required Map<String, dynamic> body,
    bool authenticated = true,
    Map<String, String>? extraHeaders,
  }) async {
    return _send(
      method,
      path,
      body: jsonEncode(body),
      authenticated: authenticated,
      extraHeaders: extraHeaders,
    );
  }

  Future<http.Response> _send(
    String method,
    String path, {
    String? body,
    bool authenticated = true,
    Map<String, String>? extraHeaders,
  }) async {
    Future<http.Response> sendOnce({String? token}) {
      final headers = <String, String>{
        'Content-Type': 'application/json',
        if (extraHeaders != null) ...extraHeaders,
      };
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
      final uri = Uri.parse('$_baseUrl$path');
      switch (method) {
        case 'GET':
          return _client.get(uri, headers: headers).timeout(_requestTimeout);
        case 'DELETE':
          return _client.delete(uri, headers: headers).timeout(_requestTimeout);
        case 'PUT':
          return _client
              .put(uri, headers: headers, body: body)
              .timeout(_requestTimeout);
        case 'PATCH':
          return _client
              .patch(uri, headers: headers, body: body)
              .timeout(_requestTimeout);
        default:
          return _client
              .post(uri, headers: headers, body: body)
              .timeout(_requestTimeout);
      }
    }

    try {
      var token = authenticated ? await _tokenStore.read(_accessKey) : null;
      var response = await sendOnce(token: token);
      if (authenticated && response.statusCode == 401) {
        if (await _refreshAccessToken()) {
          token = await _tokenStore.read(_accessKey);
          response = await sendOnce(token: token);
        } else {
          throw ApiException(
            code: 'unauthorized',
            userMessage: ApiException.unauthorizedMessage(),
            debugMessage: 'Access token refresh failed for $method $path',
            statusCode: 401,
          )..logIfDebug();
        }
      }
      return response;
    } on TimeoutException catch (error) {
      throw ApiException(
        code: 'timeout',
        userMessage: ApiException.timeoutMessage(),
        debugMessage:
            'Request timeout after ${_requestTimeout.inSeconds}s ($_baseUrl$path): $error',
      )..logIfDebug();
    } on SocketException catch (error) {
      throw ApiException(
        code: 'network',
        userMessage: ApiException.networkMessage(),
        debugMessage: 'Socket error reaching $_baseUrl$path: ${error.message}',
      )..logIfDebug();
    }
  }

  Future<bool> _refreshAccessToken() {
    final inFlight = _refreshInFlight;
    if (inFlight != null) {
      return inFlight;
    }
    final future = _performRefreshAccessToken();
    _refreshInFlight = future;
    return future.whenComplete(() {
      if (identical(_refreshInFlight, future)) {
        _refreshInFlight = null;
      }
    });
  }

  Future<bool> _performRefreshAccessToken() async {
    final refresh = await _tokenStore.read(_refreshKey);
    if (refresh == null || refresh.isEmpty) {
      await _notifySessionExpiredOnce();
      return false;
    }
    try {
      final response = await _sendJson(
        'POST',
        '/api/v1/auth/refresh',
        body: {'refresh_token': refresh},
        authenticated: false,
      );
      if (response.statusCode != 200) {
        await _notifySessionExpiredOnce();
        return false;
      }
      await _saveTokens(_decode(response) as Map<String, dynamic>);
      _sessionExpiredNotified = false;
      return true;
    } catch (error) {
      if (error is ApiException) {
        error.logIfDebug();
      }
      await _notifySessionExpiredOnce();
      return false;
    }
  }

  Future<void> _notifySessionExpiredOnce() async {
    await _tokenStore.delete(_accessKey);
    await _tokenStore.delete(_refreshKey);
    if (_sessionExpiredNotified) {
      return;
    }
    _sessionExpiredNotified = true;
    onSessionExpired?.call();
  }

  Future<void> _saveTokens(Map<String, dynamic> json) async {
    await _tokenStore.write(
      _accessKey,
      json['access_token'] as String,
    );
    await _tokenStore.write(
      _refreshKey,
      json['refresh_token'] as String,
    );
  }

  dynamic _decode(http.Response response) {
    dynamic json;
    try {
      json = jsonDecode(response.body);
    } on FormatException {
      json = null;
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      final detail =
          json is Map<String, dynamic> ? json['detail']?.toString() : null;
      final status = response.statusCode;
      final code = status == 401
          ? 'unauthorized'
          : status == 429
              ? 'rate_limited'
              : status >= 500
                  ? 'server'
                  : 'bad_response';
      final userMessage = switch (code) {
        'unauthorized' => ApiException.unauthorizedMessage(),
        'rate_limited' => ApiException.rateLimitedMessage(),
        _ => ApiException.defaultMessage(),
      };
      throw ApiException(
        code: code,
        userMessage: userMessage,
        debugMessage: detail ?? 'Backend request failed ($status)',
        statusCode: status,
      )..logIfDebug();
    }
    return json;
  }

  double _profileNumber(
    Map<String, dynamic> json,
    String key, {
    double fallback = 0,
  }) {
    final value = json[key];
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? fallback;
    return fallback;
  }

  int _profileInt(Map<String, dynamic> json, String key, {int fallback = 0}) {
    final value = json[key];
    if (value is num) return value.toInt();
    if (value is String) {
      return double.tryParse(value)?.toInt() ?? fallback;
    }
    return fallback;
  }

  UserProfile _profileFromApi(Map<String, dynamic> json) => UserProfile(
        uid: json['uid'].toString(),
        name: json['name'] as String,
        goal: json['goal'] as String,
        rate: json['goal_rate'] as String? ?? 'moderate',
        sex: json['sex'] as String,
        age: _profileInt(json, 'age'),
        height: _profileNumber(json, 'height'),
        weight: _profileNumber(json, 'weight'),
        targetWeight: _profileNumber(json, 'target_weight'),
        activity: json['activity'] as String,
        diet: json['diet'] as String,
        mealsPerDay: _profileInt(json, 'meals_per_day', fallback: 3),
        exercise: json['exercise'] as String,
        sleep: json['sleep'] as String,
        dailyCalories: _profileInt(json, 'daily_calories', fallback: 2000),
        proteinGoal: _profileNumber(json, 'protein_goal'),
        carbsGoal: _profileNumber(json, 'carbs_goal'),
        fatGoal: _profileNumber(json, 'fat_goal'),
        email: json['email'] as String,
        photoUrl: json['photo_url'] as String?,
        createdAt: DateTime.parse(json['created_at'] as String),
        firstName: json['first_name'] as String? ?? '',
        lastName: json['last_name'] as String? ?? '',
        city: json['city'] as String? ?? '',
        birthDate: json['birth_date'] == null
            ? null
            : DateTime.tryParse(json['birth_date'] as String),
        foodCountry: json['food_country'] as String? ?? 'Vietnamese',
        unitSystem: json['unit_system'] as String? ?? 'metric',
        stepsGoal: _profileInt(json, 'steps_goal', fallback: 10000),
      );
}
