import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/food_result.dart';
import '../models/meal_entry.dart';
import '../services/storage_service.dart';
import '../services/api_client.dart';
import '../services/auth_service.dart';

class AppProvider extends ChangeNotifier {
  final StorageService _storage = StorageService();
  final ApiClient _api = ApiClient();
  final _uuid = const Uuid();

  List<MealEntry> _meals = [];
  int _calorieGoal = 2000;
  double _proteinGoal = 50.0;
  double _carbsGoal = 250.0;
  double _fatGoal = 65.0;
  int _diamonds = 0;
  int _streakFreezers = 0;
  Set<String> _claimedChests = {};
  Set<String> _shieldedDays = {};
  Set<int> _rewardedStreakMilestones = {};

  // ── Getters ────────────────────────────────────────────────────
  List<MealEntry> get allMeals => _meals;
  int get calorieGoal => _calorieGoal;
  double get proteinGoal => _proteinGoal;
  double get carbsGoal => _carbsGoal;
  double get fatGoal => _fatGoal;
  int get diamonds => _diamonds;
  int get streakFreezers => _streakFreezers;
  Set<DateTime> get loggedDays =>
      _meals.map((meal) => _dateOnly(meal.timestamp.toLocal())).toSet();
  Set<DateTime> get streakDays => {
        ...loggedDays,
        ..._shieldedDays.map(DateTime.tryParse).whereType<DateTime>(),
      };

  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  int get currentStreak {
    final days = streakDays;
    var cursor = _dateOnly(DateTime.now());
    if (!days.contains(cursor))
      cursor = cursor.subtract(const Duration(days: 1));
    var count = 0;
    while (days.contains(cursor)) {
      count++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return count;
  }

  int get longestStreak {
    final dates = streakDays.toList()..sort();
    var best = 0;
    var run = 0;
    DateTime? previous;
    for (final date in dates) {
      run = previous != null && date.difference(previous).inDays == 1
          ? run + 1
          : 1;
      if (run > best) best = run;
      previous = date;
    }
    return best;
  }

  bool chestUnlocked(DateTime date, String period) => _meals.any((meal) =>
      _dateOnly(meal.timestamp.toLocal()) == _dateOnly(date) &&
      _mealPeriod(meal.mealType, meal.timestamp.toLocal()) == period);

  bool chestClaimed(DateTime date, String period) =>
      _claimedChests.contains('${_dateKey(date)}:$period');

  static String _dateKey(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  static String _mealPeriod(String type, DateTime timestamp) {
    switch (type.toLowerCase()) {
      case 'breakfast':
        return 'morning';
      case 'lunch':
      case 'snack':
        return 'midday';
      case 'dinner':
        return 'evening';
      default:
        if (timestamp.hour < 12) return 'morning';
        if (timestamp.hour < 18) return 'midday';
        return 'evening';
    }
  }

  Future<bool> claimChest(DateTime date, String period) async {
    final key = '${_dateKey(date)}:$period';
    if (!chestUnlocked(date, period) || _claimedChests.contains(key))
      return false;
    _claimedChests.add(key);
    _diamonds += 5;
    await _storage.saveClaimedChests(_claimedChests);
    await _storage.saveDiamonds(_diamonds);
    notifyListeners();
    return true;
  }

  Future<bool> buyStreakFreezer() async {
    if (_diamonds < 60 || _streakFreezers >= 2) return false;
    _diamonds -= 60;
    _streakFreezers++;
    await _storage.saveDiamonds(_diamonds);
    await _storage.saveStreakFreezers(_streakFreezers);
    notifyListeners();
    return true;
  }

  Future<void> _loadRewardState() async {
    final account = await AuthService().currentUser;
    _storage.setRewardScope(account?.id ?? 'guest');
    _diamonds = await _storage.getDiamonds();
    _claimedChests = await _storage.getClaimedChests();
    _streakFreezers = await _storage.getStreakFreezers();
    _shieldedDays = await _storage.getShieldedDays();
    _rewardedStreakMilestones = await _storage.getRewardedStreakMilestones();
  }

  Future<void> _awardStreakMilestones() async {
    const rewards = {3: 10, 7: 25, 14: 50, 30: 100, 60: 200, 100: 400};
    var awarded = false;
    for (final entry in rewards.entries) {
      if (currentStreak >= entry.key &&
          _rewardedStreakMilestones.add(entry.key)) {
        _diamonds += entry.value;
        awarded = true;
      }
    }
    if (awarded) {
      await _storage.saveDiamonds(_diamonds);
      await _storage.saveRewardedStreakMilestones(_rewardedStreakMilestones);
    }
  }

  Future<void> _maybeUseStreakFreezer(DateTime loggedAt) async {
    if (_streakFreezers <= 0) return;
    final loggedDay = _dateOnly(loggedAt);
    final yesterday = loggedDay.subtract(const Duration(days: 1));
    final twoDaysAgo = loggedDay.subtract(const Duration(days: 2));
    final actualDays = loggedDays;
    final yesterdayKey = _dateKey(yesterday);
    if (actualDays.contains(loggedDay) &&
        !actualDays.contains(yesterday) &&
        actualDays.contains(twoDaysAgo) &&
        !_shieldedDays.contains(yesterdayKey)) {
      _shieldedDays.add(yesterdayKey);
      _streakFreezers--;
      await _storage.saveShieldedDays(_shieldedDays);
      await _storage.saveStreakFreezers(_streakFreezers);
    }
  }

  List<MealEntry> get todayMeals {
    final now = DateTime.now();
    return _meals
        .where(
          (m) =>
              m.timestamp.year == now.year &&
              m.timestamp.month == now.month &&
              m.timestamp.day == now.day,
        )
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  int get todayCalories => todayMeals.fold(0, (s, m) => s + m.calories);
  double get todayProtein => todayMeals.fold(0.0, (s, m) => s + m.protein);
  double get todayCarbs => todayMeals.fold(0.0, (s, m) => s + m.carbs);
  double get todayFat => todayMeals.fold(0.0, (s, m) => s + m.fat);

  double get calorieProgress => (todayCalories / _calorieGoal).clamp(0.0, 1.0);
  double get proteinProgress => (todayProtein / _proteinGoal).clamp(0.0, 1.0);
  double get carbsProgress => (todayCarbs / _carbsGoal).clamp(0.0, 1.0);
  double get fatProgress => (todayFat / _fatGoal).clamp(0.0, 1.0);

  int get remainingCalories => (_calorieGoal - todayCalories).clamp(0, 9999);

  // ── Init ───────────────────────────────────────────────────────
  Future<void> init() async {
    _meals = await _storage.loadMeals();
    _calorieGoal = await _storage.getCalorieGoal();
    _proteinGoal = await _storage.getProteinGoal();
    _carbsGoal = await _storage.getCarbsGoal();
    _fatGoal = await _storage.getFatGoal();
    await _loadRewardState();
    await _awardStreakMilestones();
    if (await _api.hasStoredSession()) unawaited(refreshMealsFromBackend());
  }

  Future<void> refreshMealsFromBackend() async {
    try {
      final remoteMeals = await _api.loadMeals();
      final remoteMealIds = remoteMeals.map((meal) => meal.mealId).toSet();
      final remoteItemIds = remoteMeals.map((meal) => meal.itemId).toSet();
      final localOnly = _meals.where(
        (meal) =>
            meal.mealId == null &&
            !remoteMealIds.contains(meal.id) &&
            !remoteItemIds.contains(meal.id),
      );
      _meals = [...remoteMeals, ...localOnly]
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
      await _storage.replaceMeals(_meals);
      if (_meals.any(
          (meal) => _dateOnly(meal.timestamp) == _dateOnly(DateTime.now()))) {
        await _maybeUseStreakFreezer(DateTime.now());
      }
      await _awardStreakMilestones();
    } catch (_) {
      // Keep the existing local diary visible while the backend is unavailable.
    }
    notifyListeners();
  }

  /// Starts a clean local view for the authenticated account, preventing a
  /// previous Google account's offline entries from being merged into it.
  Future<void> loadAccountDataFromBackend() async {
    _meals = [];
    await _storage.replaceMeals(_meals);
    await _loadRewardState();
    try {
      _meals = await _api.loadMeals();
      _meals.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      await _storage.replaceMeals(_meals);
      await _awardStreakMilestones();
    } catch (_) {
      // Keep the account's local cache empty rather than show another user's data.
    }
    notifyListeners();
  }

  Future<void> clearForSignOut() async {
    _meals = [];
    await _storage.replaceMeals(_meals);
    _calorieGoal = 2000;
    _proteinGoal = 50;
    _carbsGoal = 250;
    _fatGoal = 65;
    _diamonds = 0;
    _streakFreezers = 0;
    _claimedChests = {};
    _shieldedDays = {};
    _rewardedStreakMilestones = {};
    await _storage.saveCalorieGoal(_calorieGoal);
    await _storage.saveProteinGoal(_proteinGoal);
    await _storage.saveCarbsGoal(_carbsGoal);
    await _storage.saveFatGoal(_fatGoal);
    notifyListeners();
  }

  // ── Meal actions ───────────────────────────────────────────────
  Future<void> logMeal(
    FoodResult result, {
    String? imagePath,
    String mealType = 'other',
  }) async {
    final timestamp = DateTime.now();
    final remote = await _api.logMeal(result, timestamp, mealType: mealType);
    final entry = MealEntry.fromFoodResult(
      result,
      id: remote.itemId,
      itemId: remote.itemId,
      mealId: remote.mealId,
      timestamp: timestamp,
      imagePath: imagePath,
      mealType: mealType,
      servingGrams: result.servingGrams,
    );
    _meals.add(entry);
    await _storage.saveMeal(entry);
    await _maybeUseStreakFreezer(timestamp);
    await _awardStreakMilestones();
    notifyListeners();
  }

  Future<void> logManualMeal({
    required String name,
    required int calories,
    required double protein,
    required double carbs,
    required double fat,
    required String serving,
    String mealType = 'other',
  }) async {
    final timestamp = DateTime.now();
    var id = _uuid.v4();
    String? mealId;
    String? itemId;
    try {
      final remote = await _api.logManualMeal(
        name: name,
        calories: calories,
        protein: protein,
        carbs: carbs,
        fat: fat,
        serving: serving,
        consumedAt: timestamp,
        mealType: mealType,
      );
      id = remote.itemId;
      mealId = remote.mealId;
      itemId = remote.itemId;
    } catch (_) {
      // Manual meal logging remains available offline; local entries merge on sync.
    }
    final entry = MealEntry(
      id: id,
      name: name,
      calories: calories,
      protein: protein,
      carbs: carbs,
      fat: fat,
      serving: serving,
      timestamp: timestamp,
      mealType: mealType,
      mealId: mealId,
      itemId: itemId,
    );
    _meals.add(entry);
    await _storage.saveMeal(entry);
    await _maybeUseStreakFreezer(timestamp);
    await _awardStreakMilestones();
    notifyListeners();
  }

  Future<void> deleteMeal(String id) async {
    final meal = _meals.firstWhere((entry) => entry.id == id);
    await _api.deleteMeal(id, mealId: meal.mealId, itemId: meal.itemId);
    _meals.removeWhere((m) => m.id == id);
    await _storage.deleteMeal(id);
    notifyListeners();
  }

  Future<void> updateMealEntry(MealEntry updated) async {
    await _api.updateMealItem(updated);
    final index = _meals.indexWhere((meal) => meal.id == updated.id);
    if (index == -1) return;
    _meals[index] = updated;
    await _storage.replaceMeals(_meals);
    notifyListeners();
  }

  // ── Goals ──────────────────────────────────────────────────────
  Future<void> updateCalorieGoal(int v) async {
    _calorieGoal = v;
    await _storage.saveCalorieGoal(v);
    await _syncNutritionGoals();
    notifyListeners();
  }

  Future<void> updateMacroGoals({
    required double protein,
    required double carbs,
    required double fat,
  }) async {
    _proteinGoal = protein;
    _carbsGoal = carbs;
    _fatGoal = fat;
    await _storage.saveProteinGoal(protein);
    await _storage.saveCarbsGoal(carbs);
    await _storage.saveFatGoal(fat);
    await _syncNutritionGoals();
    notifyListeners();
  }

  Future<void> _syncNutritionGoals() async {
    try {
      await _api.updateNutritionGoals(
        calories: _calorieGoal,
        protein: _proteinGoal,
        carbs: _carbsGoal,
        fat: _fatGoal,
      );
    } catch (_) {
      // Local goal edits remain usable offline and sync after the next save.
    }
  }

  // ── History helpers ────────────────────────────────────────────
  List<MealEntry> mealsForDate(DateTime date) {
    return _meals
        .where(
          (m) =>
              m.timestamp.year == date.year &&
              m.timestamp.month == date.month &&
              m.timestamp.day == date.day,
        )
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  // Returns a map {dateStr: [meals]} sorted newest first
  Map<DateTime, List<MealEntry>> get mealsGroupedByDate {
    final grouped = <DateTime, List<MealEntry>>{};
    for (final meal in _meals) {
      final key = DateTime(
        meal.timestamp.year,
        meal.timestamp.month,
        meal.timestamp.day,
      );
      grouped.putIfAbsent(key, () => []).add(meal);
    }
    final sorted = Map.fromEntries(
      grouped.entries.toList()..sort((a, b) => b.key.compareTo(a.key)),
    );
    for (final list in sorted.values) {
      list.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    }
    return sorted;
  }
}
