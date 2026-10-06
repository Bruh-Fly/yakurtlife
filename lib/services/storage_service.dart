import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal_entry.dart';

class StorageService {
  static const _mealsKey = 'caloai_meals_v1';
  static const _calorieGoalKey = 'caloai_calorie_goal';
  static const _proteinGoalKey = 'caloai_protein_goal';
  static const _carbsGoalKey = 'caloai_carbs_goal';
  static const _fatGoalKey = 'caloai_fat_goal';
  String _rewardScope = 'guest';
  String get _diamondsKey => 'yakurtlife_diamonds_${_rewardScope}_v1';
  String get _claimedChestsKey =>
      'yakurtlife_claimed_chests_${_rewardScope}_v1';
  String get _streakFreezersKey =>
      'yakurtlife_streak_freezers_${_rewardScope}_v1';
  String get _shieldedDaysKey => 'yakurtlife_shielded_days_${_rewardScope}_v1';
  String get _rewardedStreakMilestonesKey =>
      'yakurtlife_streak_rewards_${_rewardScope}_v1';
  String get _rewardSnapshotKey => 'yakurtlife_reward_snapshot_${_rewardScope}_v1';

  void setRewardScope(String scope) {
    _rewardScope = scope.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
  }

  Future<int> getDiamonds() async =>
      (await SharedPreferences.getInstance()).getInt(_diamondsKey) ?? 0;
  Future<void> saveDiamonds(int value) async =>
      (await SharedPreferences.getInstance()).setInt(_diamondsKey, value);
  Future<Set<String>> getClaimedChests() async =>
      (await SharedPreferences.getInstance())
          .getStringList(_claimedChestsKey)
          ?.toSet() ??
      {};
  Future<void> saveClaimedChests(Set<String> values) async =>
      (await SharedPreferences.getInstance())
          .setStringList(_claimedChestsKey, values.toList());
  Future<int> getStreakFreezers() async =>
      (await SharedPreferences.getInstance()).getInt(_streakFreezersKey) ?? 0;
  Future<void> saveStreakFreezers(int value) async =>
      (await SharedPreferences.getInstance()).setInt(_streakFreezersKey, value);
  Future<Set<String>> getShieldedDays() async =>
      (await SharedPreferences.getInstance())
          .getStringList(_shieldedDaysKey)
          ?.toSet() ??
      {};
  Future<void> saveShieldedDays(Set<String> values) async =>
      (await SharedPreferences.getInstance())
          .setStringList(_shieldedDaysKey, values.toList());
  Future<Set<int>> getRewardedStreakMilestones() async =>
      (await SharedPreferences.getInstance())
          .getStringList(_rewardedStreakMilestonesKey)
          ?.map(int.tryParse)
          .whereType<int>()
          .toSet() ??
      {};
  Future<void> saveRewardedStreakMilestones(Set<int> values) async =>
      (await SharedPreferences.getInstance()).setStringList(
        _rewardedStreakMilestonesKey,
        values.map((value) => value.toString()).toList(),
      );

  Future<Map<String, dynamic>?> loadRewardSnapshot() async {
    final raw = (await SharedPreferences.getInstance()).getString(_rewardSnapshotKey);
    if (raw == null) return null;
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  Future<void> saveRewardSnapshot(Map<String, dynamic> snapshot) async =>
      (await SharedPreferences.getInstance()).setString(
        _rewardSnapshotKey,
        jsonEncode(snapshot),
      );

  // ── Meals ──────────────────────────────────────────────────────
  Future<List<MealEntry>> loadMeals() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_mealsKey) ?? [];
    return jsonList
        .map((s) => MealEntry.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveMeal(MealEntry meal) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_mealsKey) ?? [];
    jsonList.add(jsonEncode(meal.toJson()));
    await prefs.setStringList(_mealsKey, jsonList);
  }

  Future<void> replaceMeals(List<MealEntry> meals) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _mealsKey,
      meals.map((meal) => jsonEncode(meal.toJson())).toList(),
    );
  }

  Future<void> deleteMeal(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_mealsKey) ?? [];
    jsonList.removeWhere((s) {
      final map = jsonDecode(s) as Map<String, dynamic>;
      return map['id'] == id;
    });
    await prefs.setStringList(_mealsKey, jsonList);
  }

  // ── Goals ──────────────────────────────────────────────────────
  Future<int> getCalorieGoal() async =>
      (await SharedPreferences.getInstance()).getInt(_calorieGoalKey) ?? 2000;
  Future<double> getProteinGoal() async =>
      (await SharedPreferences.getInstance()).getDouble(_proteinGoalKey) ??
      50.0;
  Future<double> getCarbsGoal() async =>
      (await SharedPreferences.getInstance()).getDouble(_carbsGoalKey) ?? 250.0;
  Future<double> getFatGoal() async =>
      (await SharedPreferences.getInstance()).getDouble(_fatGoalKey) ?? 65.0;

  Future<void> saveCalorieGoal(int v) async =>
      (await SharedPreferences.getInstance()).setInt(_calorieGoalKey, v);
  Future<void> saveProteinGoal(double v) async =>
      (await SharedPreferences.getInstance()).setDouble(_proteinGoalKey, v);
  Future<void> saveCarbsGoal(double v) async =>
      (await SharedPreferences.getInstance()).setDouble(_carbsGoalKey, v);
  Future<void> saveFatGoal(double v) async =>
      (await SharedPreferences.getInstance()).setDouble(_fatGoalKey, v);
}
