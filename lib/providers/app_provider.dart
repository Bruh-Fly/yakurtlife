import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/food_result.dart';
import '../models/meal_entry.dart';
import '../services/api_client.dart';
import '../services/api_exception.dart';
import '../services/auth_service.dart';
import '../services/meal_image_service.dart';
import '../services/storage_service.dart';
import '../services/sync_queue_service.dart';

class AppProvider extends ChangeNotifier {
  AppProvider({
    StorageService? storage,
    ApiClient? api,
    AuthService? authService,
    MealImageService? imageService,
    SyncQueueService? syncQueue,
  })  : _storage = storage ?? StorageService(),
        _api = api ?? ApiClient(),
        _authService = authService ?? AuthService(),
        _imageService = imageService ?? MealImageService(),
        _syncQueue = syncQueue;

  final StorageService _storage;
  final ApiClient _api;
  final AuthService _authService;
  final MealImageService _imageService;
  final SyncQueueService? _syncQueue;
  final _uuid = const Uuid();

  List<MealEntry> _meals = [];
  int _mealsRevision = 0;
  int _cachedMealsRevision = -1;
  String? _cachedTodayKey;
  List<MealEntry> _cachedTodayMeals = const [];
  int _cachedTodayCalories = 0;
  double _cachedTodayProtein = 0;
  double _cachedTodayCarbs = 0;
  double _cachedTodayFat = 0;
  final Map<String, List<MealEntry>> _mealsByDateCache = {};
  int _calorieGoal = 2000;
  double _proteinGoal = 50.0;
  double _carbsGoal = 250.0;
  double _fatGoal = 65.0;
  int _diamonds = 0;
  int _streakFreezers = 0;
  Set<String> _claimedChests = {};
  Set<String> _shieldedDays = {};
  Set<String> _rewardActivityDates = {};
  Map<String, List<String>> _rewardChestPeriods = {};
  bool _hasServerRewardState = false;
  bool _isGuestMode = false;

  // ── Getters ────────────────────────────────────────────────────
  List<MealEntry> get allMeals => _meals;
  int get mealsRevision => _mealsRevision;
  String get accountUid => _storage.accountUid;
  bool get isGuestMode =>
      _isGuestMode || _storage.accountUid == AuthService.guestUid;
  int get calorieGoal => _calorieGoal;
  double get proteinGoal => _proteinGoal;
  double get carbsGoal => _carbsGoal;
  double get fatGoal => _fatGoal;
  int get diamonds => _diamonds;
  int get streakFreezers => _streakFreezers;
  Set<DateTime> get loggedDays => _hasServerRewardState
      ? _rewardActivityDates.map(DateTime.parse).map(_dateOnly).toSet()
      : _meals.map((meal) => _dateOnly(meal.timestamp.toLocal())).toSet();
  Set<DateTime> get streakDays => {
        ...loggedDays,
        ..._shieldedDays.map(DateTime.tryParse).whereType<DateTime>(),
      };

  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  int get currentStreak {
    final days = streakDays;
    var cursor = _dateOnly(DateTime.now());
    if (!days.contains(cursor)) {
      cursor = cursor.subtract(const Duration(days: 1));
    }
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

  bool chestUnlocked(DateTime date, String period) => _hasServerRewardState
      ? (_rewardChestPeriods[_dateKey(date)] ?? const <String>[])
          .contains(period)
      : _meals.any((meal) =>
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
    if (isGuestMode) {
      return false;
    }
    _applyRewardSnapshot(await _api.claimRewardChest(date, period));
    notifyListeners();
    return true;
  }

  Future<bool> buyStreakFreezer() async {
    if (isGuestMode) {
      return false;
    }
    _applyRewardSnapshot(await _api.buyStreakShield());
    notifyListeners();
    return true;
  }

  Future<void> _loadRewardState() async {
    _hasServerRewardState = false;
    _diamonds = 0;
    _streakFreezers = 0;
    _claimedChests = {};
    _shieldedDays = {};
    _rewardActivityDates = {};
    _rewardChestPeriods = {};
    if (isGuestMode) {
      _storage.setRewardScope(AuthService.guestUid);
      return;
    }
    final account = await _authService.currentUser;
    _storage.setRewardScope(account?.id ?? AuthService.guestUid);
    if (account != null) {
      final cached = await _storage.loadRewardSnapshot();
      if (cached != null) _applyRewardSnapshot(cached, persist: false);
    }
  }

  void _applyRewardSnapshot(Map<String, dynamic> snapshot,
      {bool persist = true}) {
    _diamonds = (snapshot['diamonds'] as num?)?.toInt() ?? 0;
    _streakFreezers = (snapshot['streak_shields'] as num?)?.toInt() ?? 0;
    _rewardActivityDates = (snapshot['activity_dates'] as List<dynamic>? ?? [])
        .map((value) => value.toString())
        .toSet();
    _shieldedDays = (snapshot['shielded_dates'] as List<dynamic>? ?? [])
        .map((value) => value.toString())
        .toSet();
    _claimedChests = (snapshot['claimed_chests'] as List<dynamic>? ?? [])
        .map((value) => value.toString())
        .toSet();
    _rewardChestPeriods =
        (snapshot['chest_periods'] as Map<String, dynamic>? ?? {})
            .map((key, value) => MapEntry(
                  key,
                  (value as List<dynamic>)
                      .map((period) => period.toString())
                      .toList(),
                ));
    _hasServerRewardState = true;
    if (persist) unawaited(_storage.saveRewardSnapshot(snapshot));
  }

  Future<void> refreshRewards() async {
    if (isGuestMode || !await _api.hasStoredSession()) return;
    try {
      _applyRewardSnapshot(await _api.getRewards());
      notifyListeners();
    } catch (_) {
      // Keep the account-scoped cached snapshot available when offline.
    }
  }

  void _invalidateMealsCache() {
    _mealsRevision++;
    _cachedMealsRevision = -1;
    _mealsByDateCache.clear();
  }

  void _ensureTodayCache() {
    final nowKey = _dateKey(DateTime.now());
    if (_cachedMealsRevision == _mealsRevision && _cachedTodayKey == nowKey) {
      return;
    }
    final list = mealsForDate(DateTime.now());
    var calories = 0;
    var protein = 0.0;
    var carbs = 0.0;
    var fat = 0.0;
    for (final meal in list) {
      calories += meal.calories;
      protein += meal.protein;
      carbs += meal.carbs;
      fat += meal.fat;
    }
    _cachedMealsRevision = _mealsRevision;
    _cachedTodayKey = nowKey;
    _cachedTodayMeals = list;
    _cachedTodayCalories = calories;
    _cachedTodayProtein = protein;
    _cachedTodayCarbs = carbs;
    _cachedTodayFat = fat;
  }

  List<MealEntry> get todayMeals {
    _ensureTodayCache();
    return _cachedTodayMeals;
  }

  int get todayCalories {
    _ensureTodayCache();
    return _cachedTodayCalories;
  }

  double get todayProtein {
    _ensureTodayCache();
    return _cachedTodayProtein;
  }

  double get todayCarbs {
    _ensureTodayCache();
    return _cachedTodayCarbs;
  }

  double get todayFat {
    _ensureTodayCache();
    return _cachedTodayFat;
  }

  double get calorieProgress =>
      _calorieGoal <= 0 ? 0.0 : (todayCalories / _calorieGoal).clamp(0.0, 1.0);
  double get proteinProgress =>
      _proteinGoal <= 0 ? 0.0 : (todayProtein / _proteinGoal).clamp(0.0, 1.0);
  double get carbsProgress =>
      _carbsGoal <= 0 ? 0.0 : (todayCarbs / _carbsGoal).clamp(0.0, 1.0);
  double get fatProgress =>
      _fatGoal <= 0 ? 0.0 : (todayFat / _fatGoal).clamp(0.0, 1.0);

  int get remainingCalories => (_calorieGoal - todayCalories).clamp(0, 9999);

  // ── Init ───────────────────────────────────────────────────────
  Future<void> init() async {
    _meals = await _storage.loadMeals();
    _invalidateMealsCache();
    try {
      final migration = await _imageService.migrateLegacyMealImages(_meals);
      if (migration.changed) {
        _meals = migration.meals;
        _invalidateMealsCache();
        await _storage.replaceMeals(_meals);
      }
    } catch (_) {
      // Keep existing meal records untouched if image migration is unavailable.
    }
    _calorieGoal = await _storage.getCalorieGoal();
    _proteinGoal = await _storage.getProteinGoal();
    _carbsGoal = await _storage.getCarbsGoal();
    _fatGoal = await _storage.getFatGoal();
    await _loadRewardState();
    if (!isGuestMode && await _api.hasStoredSession()) {
      unawaited(refreshMealsFromBackend());
      unawaited(refreshRewards());
    }
  }

  void setGuestMode(bool value) {
    if (_isGuestMode == value) {
      return;
    }
    _isGuestMode = value;
    notifyListeners();
  }

  Future<void> setAccountUid(String uid) async {
    _isGuestMode = uid == AuthService.guestUid;
    _storage.setAccountUid(uid);
    _meals = await _storage.loadMeals();
    _invalidateMealsCache();
    notifyListeners();
  }

  Future<void> reloadFromLocal() async {
    _meals = await _storage.loadMeals();
    _invalidateMealsCache();
    notifyListeners();
  }

  Future<void> refreshMealsFromBackend() async {
    if (isGuestMode) {
      return;
    }
    try {
      await _syncQueue?.flush();
      final remoteMeals = await _api.loadMeals();
      final remoteMealIds = remoteMeals.map((meal) => meal.mealId).toSet();
      final remoteItemIds = remoteMeals.map((meal) => meal.itemId).toSet();
      final currentLocal = await _storage.loadMeals();
      final localOnly = currentLocal.where(
        (meal) =>
            (meal.mealId == null || meal.isPendingSync || meal.isSyncFailed) &&
            !remoteMealIds.contains(meal.id) &&
            !remoteItemIds.contains(meal.id),
      );
      final overriddenRemoteItemIds = currentLocal
          .where((meal) => meal.isPendingSync || meal.isSyncFailed)
          .map((meal) => meal.itemId)
          .whereType<String>()
          .toSet();
      final filteredRemote = remoteMeals
          .where((meal) => !overriddenRemoteItemIds.contains(meal.itemId))
          .toList();
      _meals = [...filteredRemote, ...localOnly]
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
      _invalidateMealsCache();
      await _storage.replaceMeals(_meals);
      await refreshRewards();
    } catch (_) {
      // Keep the existing local diary visible while the backend is unavailable.
    }
    notifyListeners();
  }

  /// Starts a clean local view for the authenticated account, preventing a
  /// previous Google account's offline entries from being merged into it while
  /// preserving this account's own pending offline sync entries.
  Future<void> loadAccountDataFromBackend() async {
    _meals = await _storage.loadMeals();
    _invalidateMealsCache();
    await _loadRewardState();
    await refreshMealsFromBackend();
  }

  Future<void> clearForSignOut({bool preservePendingInStorage = false}) async {
    _meals = [];
    _invalidateMealsCache();
    await _storage.replaceMeals(
      _meals,
      preservePendingDelete: preservePendingInStorage,
      preserveAllPending: preservePendingInStorage,
    );
    _calorieGoal = 2000;
    _proteinGoal = 50;
    _carbsGoal = 250;
    _fatGoal = 65;
    _diamonds = 0;
    _streakFreezers = 0;
    _claimedChests = {};
    _shieldedDays = {};
    _rewardActivityDates = {};
    _rewardChestPeriods = {};
    _hasServerRewardState = false;
    await _storage.saveCalorieGoal(_calorieGoal);
    await _storage.saveProteinGoal(_proteinGoal);
    await _storage.saveCarbsGoal(_carbsGoal);
    await _storage.saveFatGoal(_fatGoal);
    notifyListeners();
  }

  // ── Meal actions ───────────────────────────────────────────────
  bool _isTransientSyncError(Object error) =>
      error is ApiException &&
      (error.code == 'network' ||
          error.code == 'timeout' ||
          error.code == 'server' ||
          error.code == 'rate_limited');

  Future<void> logMeal(
    FoodResult result, {
    String? imagePath,
    String mealType = 'other',
  }) async {
    final timestamp = DateTime.now();
    final clientId = _uuid.v4();
    String? savedImagePath = imagePath;
    if (imagePath != null) {
      savedImagePath =
          await _imageService.persistMealImage(imagePath) ?? imagePath;
    }

    var id = clientId;
    String? mealId;
    String? itemId;
    var syncStatus = isGuestMode ? 'local_only' : 'synced';

    if (!isGuestMode) {
      try {
        final remote = await _api.logMeal(
          result,
          timestamp,
          mealType: mealType,
          clientId: clientId,
        );
        id = remote.itemId;
        mealId = remote.mealId;
        itemId = remote.itemId;
      } catch (error) {
        final queue = _syncQueue;
        if (queue != null && _isTransientSyncError(error)) {
          syncStatus = 'pending_create';
        } else {
          rethrow;
        }
      }
    }

    final entry = MealEntry.fromFoodResult(
      result,
      id: id,
      itemId: itemId,
      mealId: mealId,
      timestamp: timestamp,
      imagePath: savedImagePath,
      mealType: mealType,
      servingGrams: result.servingGrams,
      syncStatus: syncStatus,
    );
    _meals.add(entry);
    _invalidateMealsCache();
    await _storage.saveMeal(entry);
    if (!isGuestMode && syncStatus == 'pending_create') {
      final queued =
          await _syncQueue?.enqueueMealCreate(entry, clientId: clientId) ??
              false;
      if (!queued) {
        final localEntry = entry.copyWith(syncStatus: 'local_only');
        final idx = _meals.indexWhere((m) => m.id == entry.id);
        if (idx != -1) {
          _meals[idx] = localEntry;
          _invalidateMealsCache();
        }
        await _storage.saveMeal(localEntry);
      }
    } else if (!isGuestMode) {
      await refreshRewards();
    }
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
    final clientId = _uuid.v4();
    var id = clientId;
    String? mealId;
    String? itemId;
    var syncStatus = isGuestMode ? 'local_only' : 'synced';
    if (!isGuestMode) {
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
          clientId: clientId,
        );
        id = remote.itemId;
        mealId = remote.mealId;
        itemId = remote.itemId;
      } catch (_) {
        syncStatus = _syncQueue != null ? 'pending_create' : 'local_only';
      }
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
      syncStatus: syncStatus,
    );
    _meals.add(entry);
    _invalidateMealsCache();
    await _storage.saveMeal(entry);
    if (!isGuestMode && syncStatus == 'pending_create') {
      final queued =
          await _syncQueue?.enqueueMealCreate(entry, clientId: clientId) ??
              false;
      if (!queued) {
        final localEntry = entry.copyWith(syncStatus: 'local_only');
        final idx = _meals.indexWhere((m) => m.id == entry.id);
        if (idx != -1) {
          _meals[idx] = localEntry;
          _invalidateMealsCache();
        }
        await _storage.saveMeal(localEntry);
      }
    } else if (!isGuestMode) {
      await refreshRewards();
    }
    notifyListeners();
  }

  Future<void> deleteMeal(String id) async {
    final index = _meals.indexWhere((entry) => entry.id == id);
    if (index == -1) {
      return;
    }
    final meal = _meals[index];
    if (isGuestMode) {
      _meals.removeAt(index);
      _invalidateMealsCache();
      await _storage.deleteMeal(id);
      await _imageService.deleteManagedImage(meal.imagePath);
      notifyListeners();
      return;
    }
    final queue = _syncQueue;
    if (meal.mealId == null && meal.itemId == null && queue != null) {
      // Unsynced local meal: cancel queued create and delete local row/image.
      _meals.removeAt(index);
      _invalidateMealsCache();
      final queued = await queue.enqueueMealDelete(meal);
      if (!queued) {
        await _storage.deleteMeal(id);
        await _imageService.deleteManagedImage(meal.imagePath);
      }
      notifyListeners();
      return;
    }

    try {
      await _api.deleteMeal(id, mealId: meal.mealId, itemId: meal.itemId);
      _meals.removeAt(index);
      _invalidateMealsCache();
      await _storage.deleteMeal(id);
      await _imageService.deleteManagedImage(meal.imagePath);
      notifyListeners();
    } catch (error) {
      if (queue != null && _isTransientSyncError(error)) {
        // Hide immediately from UI (`pending_delete`), keep local image until
        // server confirms deletion.
        final queued = await queue.enqueueMealDelete(meal);
        if (queued) {
          _meals.removeAt(index);
          _invalidateMealsCache();
          notifyListeners();
          return;
        }
      }
      rethrow;
    }
  }

  Future<void> updateMealEntry(MealEntry updated) async {
    final index = _meals.indexWhere((meal) => meal.id == updated.id);
    if (index == -1) {
      return;
    }
    if (isGuestMode) {
      final local = updated.copyWith(syncStatus: 'local_only');
      _meals[index] = local;
      _invalidateMealsCache();
      await _storage.saveMeal(local);
      notifyListeners();
      return;
    }
    final queue = _syncQueue;
    var next = updated;
    if (updated.mealId == null && updated.itemId == null && queue != null) {
      next = updated.copyWith(syncStatus: 'pending_create');
      _meals[index] = next;
      _invalidateMealsCache();
      await _storage.saveMeal(next);
      await queue.enqueueMealUpdate(next);
      notifyListeners();
      return;
    }
    try {
      await _api.updateMealItem(updated);
      next = updated.copyWith(syncStatus: 'synced');
    } catch (error) {
      if (queue != null && _isTransientSyncError(error)) {
        next = updated.copyWith(syncStatus: 'pending_update');
        final queued = await queue.enqueueMealUpdate(next);
        if (!queued) {
          rethrow;
        }
      } else {
        rethrow;
      }
    }
    _meals[index] = next;
    _invalidateMealsCache();
    await _storage.saveMeal(next);
    notifyListeners();
  }

  // ── Goals ──────────────────────────────────────────────────────
  Future<void> updateCalorieGoal(int v, {bool syncToBackend = true}) async {
    _calorieGoal = v;
    await _storage.saveCalorieGoal(v);
    if (syncToBackend && !isGuestMode) {
      await _syncNutritionGoals();
    }
    notifyListeners();
  }

  Future<void> updateMacroGoals({
    required double protein,
    required double carbs,
    required double fat,
    bool syncToBackend = true,
  }) async {
    _proteinGoal = protein;
    _carbsGoal = carbs;
    _fatGoal = fat;
    await _storage.saveProteinGoal(protein);
    await _storage.saveCarbsGoal(carbs);
    await _storage.saveFatGoal(fat);
    if (syncToBackend && !isGuestMode) {
      await _syncNutritionGoals();
    }
    notifyListeners();
  }

  Future<void> _syncNutritionGoals() async {
    if (isGuestMode) {
      return;
    }
    try {
      await _api.updateNutritionGoals(
        calories: _calorieGoal,
        protein: _proteinGoal,
        carbs: _carbsGoal,
        fat: _fatGoal,
      );
    } catch (_) {
      await _syncQueue?.enqueueNutritionGoalsUpdate(
        calories: _calorieGoal,
        protein: _proteinGoal,
        carbs: _carbsGoal,
        fat: _fatGoal,
      );
    }
  }

  // ── History helpers ────────────────────────────────────────────
  List<MealEntry> mealsForDate(DateTime date) {
    final key = _dateKey(date);
    final cached = _mealsByDateCache[key];
    if (cached != null) {
      return cached;
    }
    final computed = List<MealEntry>.unmodifiable(
      _meals
          .where(
            (m) =>
                m.timestamp.year == date.year &&
                m.timestamp.month == date.month &&
                m.timestamp.day == date.day,
          )
          .toList()
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp)),
    );
    _mealsByDateCache[key] = computed;
    return computed;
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
