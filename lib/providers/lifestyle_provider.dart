import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../models/user_profile.dart';
import '../services/api_client.dart';
import '../services/app_database.dart';
import '../services/lifestyle_storage.dart';
import '../services/sync_queue_service.dart';

export '../services/lifestyle_storage.dart' show WeightRecordEntry;

class ActivityEntry {
  const ActivityEntry({
    required this.id,
    required this.name,
    required this.minutes,
    required this.calories,
    required this.createdAt,
    this.distanceKm,
    this.note = '',
  });

  final String id;
  final String name;
  final int minutes;
  final int calories;
  final DateTime createdAt;
  final double? distanceKm;
  final String note;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'minutes': minutes,
        'calories': calories,
        'createdAt': createdAt.toIso8601String(),
        'distanceKm': distanceKm,
        'note': note,
      };

  factory ActivityEntry.fromJson(Map<String, dynamic> json) => ActivityEntry(
        id: json['id'] as String,
        name: json['name'] as String,
        minutes: (json['minutes'] as num).toInt(),
        calories: (json['calories'] as num).toInt(),
        createdAt: DateTime.parse(json['createdAt'] as String),
        distanceKm: (json['distanceKm'] as num?)?.toDouble(),
        note: json['note'] as String? ?? '',
      );
}

class FastEntry {
  const FastEntry({required this.startedAt, required this.endedAt});
  final DateTime startedAt;
  final DateTime endedAt;
  Duration get duration => endedAt.difference(startedAt);

  Map<String, dynamic> toJson() => {
        'startedAt': startedAt.toIso8601String(),
        'endedAt': endedAt.toIso8601String(),
      };

  factory FastEntry.fromJson(Map<String, dynamic> json) => FastEntry(
        startedAt: DateTime.parse(json['startedAt'] as String),
        endedAt: DateTime.parse(json['endedAt'] as String),
      );
}

class LifestyleProvider extends ChangeNotifier {
  LifestyleProvider({
    AppDatabase? db,
    String accountUid = 'default',
    ApiClient? api,
    SyncQueueService? syncQueue,
  })  : _driftStore =
            db == null ? null : LifestyleDriftStore(db, accountUid: accountUid),
        _api = api,
        _syncQueue = syncQueue;

  static const _waterGoalKey = 'caloai_life_water_goal';
  static const _waterDateKey = 'caloai_life_water_date';
  static const _waterAmountKey = 'caloai_life_water_amount';
  static const _stepsDateKey = 'caloai_life_steps_date';
  static const _stepsAmountKey = 'caloai_life_steps_amount';
  static const _stepGoalKey = 'caloai_life_steps_goal';
  static const _fastStartKey = 'caloai_life_fast_start';
  static const _fastGoalKey = 'caloai_life_fast_goal';
  static const _fastHistoryKey = 'caloai_life_fast_history';
  static const _favoritesKey = 'caloai_life_favorites';
  static const _shoppingKey = 'caloai_life_shopping';
  static const _shoppingCheckedKey = 'caloai_life_shopping_checked';
  static const _activitiesKey = 'caloai_life_activities';
  static const _weightsKey = 'caloai_life_weights';
  static const _weightNowKey = 'caloai_life_weight_now';
  static const _weightGoalKey = 'caloai_life_weight_goal';
  static const _customActivitiesKey = 'caloai_life_custom_activities';
  static const _recipeWelcomeKey = 'caloai_life_recipe_welcome';
  static const _recipeLevelKey = 'caloai_life_recipe_level';
  static const _recipeDietKey = 'caloai_life_recipe_diet';
  static const _recipeTimeKey = 'caloai_life_recipe_time';
  static const _uuid = Uuid();

  final LifestyleDriftStore? _driftStore;
  final ApiClient? _api;
  final SyncQueueService? _syncQueue;
  String? _activeFastId;

  int waterGoalMl = 2000;
  int waterMl = 0;
  int stepGoal = 10000;
  int steps = 0;
  int fastGoalHours = 16;
  DateTime? fastStartedAt;
  int mood = 0;
  String note = '';
  List<ActivityEntry> activities = [];
  List<FastEntry> fastHistory = [];
  Set<String> favoriteRecipes = {};
  List<String> shoppingList = [];
  Set<String> checkedShoppingItems = {};
  List<WeightRecordEntry> weightEntries = [];
  double currentWeightKg = 70;
  double goalWeightKg = 65;
  double heightCm = 170;
  int ageYears = 30;
  String sex = 'female';
  String activityLevel = 'light';
  String weightGoal = 'lose_weight';
  String goalRate = 'moderate';
  List<String> customActivities = [];
  bool recipesOnboarded = false;
  String cookingLevel = 'beginner';
  String recipeDiet = 'No preference';
  String recipeCookingTime = 'Any time';

  bool get usesDrift => _driftStore != null;
  String get accountUid => _driftStore?.accountUid ?? 'default';
  List<double> get weightHistory =>
      weightEntries.map((entry) => entry.weightKg).toList(growable: false);

  /// Only non-legacy weight entries with a known date are eligible for charts
  /// and backend weight sync.
  List<WeightRecordEntry> get datedWeightEntries => weightEntries
      .where((entry) => !entry.isLegacy && entry.recordedOn != null)
      .toList(growable: false);

  String get todayKey => _dateKey(DateTime.now());
  int get waterCups => (waterMl / 250).floor();
  int get waterCupsGoal => (waterGoalMl / 250).ceil();
  double get waterProgress =>
      waterGoalMl <= 0 ? 0 : (waterMl / waterGoalMl).clamp(0.0, 1.0);
  double get stepProgress =>
      stepGoal <= 0 ? 0 : (steps / stepGoal).clamp(0.0, 1.0);
  int get activityCaloriesToday => activities
      .where((entry) => _dateKey(entry.createdAt) == todayKey)
      .fold(0, (sum, entry) => sum + entry.calories);
  List<ActivityEntry> get todayActivities => activities
      .where((entry) => _dateKey(entry.createdAt) == todayKey)
      .toList()
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  Duration get currentFastDuration => fastStartedAt == null
      ? Duration.zero
      : DateTime.now().difference(fastStartedAt!);

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    waterGoalMl = prefs.getInt(_waterGoalKey) ?? 2000;
    stepGoal = prefs.getInt(_stepGoalKey) ?? 10000;
    fastGoalHours = prefs.getInt(_fastGoalKey) ?? 16;
    currentWeightKg = prefs.getDouble(_weightNowKey) ?? currentWeightKg;
    goalWeightKg = prefs.getDouble(_weightGoalKey) ?? goalWeightKg;
    customActivities = prefs.getStringList(_customActivitiesKey) ?? [];
    recipesOnboarded = prefs.getBool(_recipeWelcomeKey) ?? false;
    cookingLevel = prefs.getString(_recipeLevelKey) ?? 'beginner';
    recipeDiet = prefs.getString(_recipeDietKey) ?? 'No preference';
    recipeCookingTime = prefs.getString(_recipeTimeKey) ?? 'Any time';

    final drift = _driftStore;
    if (drift != null) {
      final snap = await drift.loadToday(todayKey);
      waterMl = snap.waterMl;
      steps = snap.steps;
      mood = snap.mood;
      note = snap.note;
      fastStartedAt = snap.fastStartedAt;
      _activeFastId = snap.activeFastId;
      fastHistory = [
        for (final f in snap.fastHistory)
          FastEntry(startedAt: f.startedAt, endedAt: f.endedAt!),
      ];
      activities = [
        for (final a in snap.activities)
          ActivityEntry(
            id: a.id,
            name: a.name,
            minutes: a.minutes,
            calories: a.calories,
            createdAt: a.createdAt,
            distanceKm: a.distanceKm,
            note: a.note,
          ),
      ];
      weightEntries = snap.weightEntries;
      favoriteRecipes = snap.favoriteRecipes;
      shoppingList = snap.shoppingList;
      checkedShoppingItems = snap.checkedShoppingItems;
      return;
    }

    final today = todayKey;
    waterMl = prefs.getString(_waterDateKey) == today
        ? (prefs.getInt(_waterAmountKey) ?? 0)
        : 0;
    steps = prefs.getString(_stepsDateKey) == today
        ? (prefs.getInt(_stepsAmountKey) ?? 0)
        : 0;

    final noteJson = prefs.getString('caloai_life_note_$today');
    if (noteJson != null) {
      try {
        final decoded = jsonDecode(noteJson) as Map<String, dynamic>;
        mood = (decoded['mood'] as num?)?.toInt() ?? 0;
        note = decoded['note'] as String? ?? '';
      } catch (_) {}
    }
    final fastStart = prefs.getString(_fastStartKey);
    fastStartedAt = fastStart == null ? null : DateTime.tryParse(fastStart);
    favoriteRecipes = (prefs.getStringList(_favoritesKey) ?? []).toSet();
    shoppingList = prefs.getStringList(_shoppingKey) ?? [];
    checkedShoppingItems =
        (prefs.getStringList(_shoppingCheckedKey) ?? []).toSet();
    activities = _readJsonList(
      prefs.getStringList(_activitiesKey),
      ActivityEntry.fromJson,
    );
    fastHistory = _readJsonList(
      prefs.getStringList(_fastHistoryKey),
      FastEntry.fromJson,
    );
    final weights = prefs.getStringList(_weightsKey) ?? [];
    weightEntries = [
      for (var i = 0; i < weights.length; i++)
        if (double.tryParse(weights[i]) != null)
          WeightRecordEntry(
            id: 'legacy_weight_$i',
            weightKg: double.parse(weights[i]),
            recordedOn: null,
            isLegacy: true,
          ),
    ];
  }

  Future<void> setAccountUid(String uid) async {
    _driftStore?.setAccountUid(uid);
    await init();
    notifyListeners();
  }

  Future<void> clearForSignOut({bool preservePendingInStorage = false}) async {
    final drift = _driftStore;
    if (drift != null) {
      await drift.clearAccountData(
        preservePendingWeights: preservePendingInStorage,
      );
    } else {
      final prefs = await SharedPreferences.getInstance();
      for (final key in prefs.getKeys().where(
            (key) =>
                key.startsWith('caloai_life_') ||
                key.startsWith('caloai_life_note_'),
          )) {
        await prefs.remove(key);
      }
    }
    final prefs = await SharedPreferences.getInstance();
    for (final key in const [
      _waterGoalKey,
      _stepGoalKey,
      _fastGoalKey,
      _weightNowKey,
      _weightGoalKey,
      _customActivitiesKey,
      _recipeWelcomeKey,
      _recipeLevelKey,
      _recipeDietKey,
      _recipeTimeKey,
    ]) {
      await prefs.remove(key);
    }
    waterGoalMl = 2000;
    waterMl = 0;
    stepGoal = 10000;
    steps = 0;
    fastGoalHours = 16;
    fastStartedAt = null;
    _activeFastId = null;
    mood = 0;
    note = '';
    activities = [];
    fastHistory = [];
    favoriteRecipes = {};
    shoppingList = [];
    checkedShoppingItems = {};
    weightEntries = [];
    currentWeightKg = 70;
    goalWeightKg = 65;
    customActivities = [];
    recipesOnboarded = false;
    cookingLevel = 'beginner';
    recipeDiet = 'No preference';
    recipeCookingTime = 'Any time';
    notifyListeners();
  }

  Future<void> _persistDaily() async {
    final drift = _driftStore;
    if (drift != null) {
      await drift.upsertDaily(
        dateKey: todayKey,
        waterMl: waterMl,
        steps: steps,
        mood: mood,
        note: note,
      );
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_waterDateKey, todayKey);
    await prefs.setInt(_waterAmountKey, waterMl);
    await prefs.setString(_stepsDateKey, todayKey);
    await prefs.setInt(_stepsAmountKey, steps);
    await prefs.setString(
      'caloai_life_note_$todayKey',
      jsonEncode({'mood': mood, 'note': note}),
    );
  }

  Future<void> addWater([int amountMl = 250]) async {
    waterMl = (waterMl + amountMl.clamp(50, 1000)).clamp(0, 10000);
    await _persistDaily();
    notifyListeners();
  }

  Future<void> undoWater([int amountMl = 250]) async {
    waterMl = (waterMl - amountMl).clamp(0, 10000);
    await _persistDaily();
    notifyListeners();
  }

  Future<void> setWaterGoal(int amountMl) async {
    waterGoalMl = amountMl.clamp(500, 6000);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_waterGoalKey, waterGoalMl);
    notifyListeners();
  }

  Future<void> addSteps(int amount) async {
    steps = (steps + amount).clamp(0, 100000);
    await _persistDaily();
    notifyListeners();
  }

  Future<void> setSteps(int amount) async {
    steps = amount.clamp(0, 100000);
    await _persistDaily();
    notifyListeners();
  }

  Future<void> setStepGoal(int amount) async {
    stepGoal = amount.clamp(1000, 50000);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_stepGoalKey, stepGoal);
    notifyListeners();
  }

  Future<void> addActivity({
    required String name,
    required int minutes,
    required int calories,
    int stepsToAdd = 0,
    double? distanceKm,
    String note = '',
  }) async {
    final entry = ActivityEntry(
      id: _uuid.v4(),
      name: name,
      minutes: minutes,
      calories: calories,
      createdAt: DateTime.now(),
      distanceKm: distanceKm,
      note: note.trim(),
    );
    activities.insert(0, entry);
    if (stepsToAdd > 0) {
      steps = (steps + stepsToAdd).clamp(0, 100000);
    }
    final drift = _driftStore;
    if (drift != null) {
      await drift.insertActivity(
        id: entry.id,
        name: entry.name,
        minutes: entry.minutes,
        calories: entry.calories,
        createdAt: entry.createdAt,
        distanceKm: entry.distanceKm,
        note: entry.note,
      );
      await _persistDaily();
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
        _activitiesKey,
        activities
            .take(100)
            .map((value) => jsonEncode(value.toJson()))
            .toList(),
      );
      await _persistDaily();
    }
    notifyListeners();
  }

  Future<void> saveNote({required int mood, required String note}) async {
    this.mood = mood;
    this.note = note.trim();
    await _persistDaily();
    notifyListeners();
  }

  Future<void> setFastGoalHours(int hours) async {
    fastGoalHours = hours.clamp(8, 20);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_fastGoalKey, fastGoalHours);
    notifyListeners();
  }

  Future<void> startFast({int? hours}) async {
    if (hours != null) {
      fastGoalHours = hours.clamp(8, 20);
    }
    final started = DateTime.now();
    fastStartedAt = started;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_fastGoalKey, fastGoalHours);
    final drift = _driftStore;
    if (drift != null) {
      _activeFastId = 'fast_${started.toUtc().millisecondsSinceEpoch}';
      await drift.startFast(
        id: _activeFastId!,
        startedAt: started,
        goalHours: fastGoalHours,
      );
    } else {
      await prefs.setString(_fastStartKey, started.toIso8601String());
    }
    notifyListeners();
  }

  Future<FastEntry?> endFast() async {
    final started = fastStartedAt;
    if (started == null) {
      return null;
    }
    final ended = DateTime.now();
    final entry = FastEntry(startedAt: started, endedAt: ended);
    fastHistory.insert(0, entry);
    fastStartedAt = null;
    final drift = _driftStore;
    if (drift != null) {
      final id =
          _activeFastId ?? 'fast_${started.toUtc().millisecondsSinceEpoch}';
      _activeFastId = null;
      await drift.endFast(
        id: id,
        startedAt: started,
        endedAt: ended,
        goalHours: fastGoalHours,
      );
    } else {
      fastHistory = fastHistory.take(30).toList();
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_fastStartKey);
      await prefs.setStringList(
        _fastHistoryKey,
        fastHistory.map((value) => jsonEncode(value.toJson())).toList(),
      );
    }
    notifyListeners();
    return entry;
  }

  Future<void> toggleFavorite(String recipeId) async {
    final added = favoriteRecipes.add(recipeId);
    if (!added) {
      favoriteRecipes.remove(recipeId);
    }
    final drift = _driftStore;
    if (drift != null) {
      await drift.setFavorite(recipeId, added);
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_favoritesKey, favoriteRecipes.toList());
    }
    notifyListeners();
  }

  Future<void> addShoppingItems(Iterable<String> items) async {
    final added = <String>[];
    for (final item in items) {
      if (!shoppingList.contains(item)) {
        shoppingList.add(item);
        added.add(item);
      }
    }
    final drift = _driftStore;
    if (drift != null) {
      await drift.addShoppingItems(added);
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_shoppingKey, shoppingList);
    }
    notifyListeners();
  }

  Future<void> toggleShoppingItem(String item, bool checked) async {
    if (checked) {
      checkedShoppingItems.add(item);
    } else {
      checkedShoppingItems.remove(item);
    }
    final drift = _driftStore;
    if (drift != null) {
      await drift.setShoppingChecked(item, checked);
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
        _shoppingCheckedKey,
        checkedShoppingItems.toList(),
      );
    }
    notifyListeners();
  }

  Future<void> removeCheckedShoppingItems() async {
    shoppingList.removeWhere(checkedShoppingItems.contains);
    checkedShoppingItems.clear();
    final drift = _driftStore;
    if (drift != null) {
      await drift.removeCheckedShoppingItems();
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_shoppingKey, shoppingList);
      await prefs.remove(_shoppingCheckedKey);
    }
    notifyListeners();
  }

  Future<void> removeShoppingItem(String item) async {
    shoppingList.remove(item);
    checkedShoppingItems.remove(item);
    final drift = _driftStore;
    if (drift != null) {
      await drift.removeShoppingItem(item);
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_shoppingKey, shoppingList);
      await prefs.setStringList(
        _shoppingCheckedKey,
        checkedShoppingItems.toList(),
      );
    }
    notifyListeners();
  }

  Future<void> clearShoppingList() async {
    shoppingList.clear();
    checkedShoppingItems.clear();
    final drift = _driftStore;
    if (drift != null) {
      await drift.clearShoppingList();
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_shoppingKey);
      await prefs.remove(_shoppingCheckedKey);
    }
    notifyListeners();
  }

  Future<void> addWeight(double value, {String? note}) async {
    final now = DateTime.now();
    final entry = WeightRecordEntry(
      id: _uuid.v4(),
      weightKg: value,
      recordedOn: DateTime(now.year, now.month, now.day),
      isLegacy: false,
      note: note,
    );
    weightEntries.insert(0, entry);
    currentWeightKg = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_weightNowKey, currentWeightKg);
    final drift = _driftStore;
    if (drift != null) {
      final isGuest = accountUid == SyncQueueService.guestUid;
      final queue = isGuest ? null : _syncQueue;
      final queued =
          queue != null ? await queue.enqueueWeightCreate(entry) : false;
      await drift.insertWeight(
        entry,
        syncStatus: queued ? 'pending_create' : 'local_only',
      );
      if (queued) {
        await _syncQueue?.flush();
      }
    } else {
      weightEntries = weightEntries.take(60).toList();
      await prefs.setStringList(
        _weightsKey,
        weightEntries.map((v) => '${v.weightKg}').toList(),
      );
    }
    notifyListeners();
  }

  Future<void> refreshWeightsFromBackend() async {
    final api = _api;
    final drift = _driftStore;
    if (api == null ||
        drift == null ||
        accountUid == SyncQueueService.guestUid) {
      return;
    }
    if (!await api.hasStoredSession()) {
      return;
    }
    try {
      await _syncQueue?.flush();
      final remote = await api.listWeightEntries();
      await drift.mergeRemoteWeights(remote);
      final snap = await drift.loadToday(todayKey);
      weightEntries = snap.weightEntries;
      if (weightEntries.isNotEmpty) {
        final latestDated = datedWeightEntries.firstOrNull;
        if (latestDated != null) {
          currentWeightKg = latestDated.weightKg;
          final prefs = await SharedPreferences.getInstance();
          await prefs.setDouble(_weightNowKey, currentWeightKg);
        }
      }
      notifyListeners();
    } catch (_) {
      // Keep local weights visible when offline.
    }
  }

  Future<void> adjustWeight(double delta) =>
      addWeight((currentWeightKg + delta).clamp(25.0, 350.0));

  Future<void> setWeightGoal(double value) async {
    goalWeightKg = value.clamp(25.0, 350.0);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_weightGoalKey, goalWeightKg);
    notifyListeners();
  }

  Future<void> configureMeasurements({
    required double weight,
    required double targetWeight,
    required double height,
    required int age,
    required String sex,
    required String activity,
    required String goal,
    required String rate,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    currentWeightKg = prefs.getDouble(_weightNowKey) ?? weight;
    goalWeightKg = prefs.getDouble(_weightGoalKey) ?? targetWeight;
    heightCm = height;
    ageYears = age;
    this.sex = sex;
    activityLevel = activity;
    weightGoal = goal;
    goalRate = rate;
    await prefs.setDouble(_weightNowKey, currentWeightKg);
    await prefs.setDouble(_weightGoalKey, goalWeightKg);
    notifyListeners();
  }

  int get recalculatedCalorieTarget => UserProfile.calculateTDEE(
        sex: sex,
        weight: currentWeightKg,
        height: heightCm,
        age: ageYears,
        activity: activityLevel,
        goal: weightGoal,
        rate: goalRate,
      );

  Future<void> addCustomActivity(String name) async {
    final normalized = name.trim();
    if (normalized.isEmpty ||
        customActivities
            .any((v) => v.toLowerCase() == normalized.toLowerCase())) {
      return;
    }
    customActivities = [...customActivities, normalized]
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_customActivitiesKey, customActivities);
    notifyListeners();
  }

  Future<void> finishRecipeOnboarding(
    String level, {
    String diet = 'No preference',
    String time = 'Any time',
  }) async {
    cookingLevel = level;
    recipeDiet = diet;
    recipeCookingTime = time;
    recipesOnboarded = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_recipeWelcomeKey, true);
    await prefs.setString(_recipeLevelKey, level);
    await prefs.setString(_recipeDietKey, diet);
    await prefs.setString(_recipeTimeKey, time);
    notifyListeners();
  }

  static String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  static List<T> _readJsonList<T>(
    List<String>? values,
    T Function(Map<String, dynamic>) parse,
  ) {
    if (values == null) {
      return [];
    }
    return values
        .map((value) {
          try {
            return parse(jsonDecode(value) as Map<String, dynamic>);
          } catch (_) {
            return null;
          }
        })
        .whereType<T>()
        .toList();
  }
}
