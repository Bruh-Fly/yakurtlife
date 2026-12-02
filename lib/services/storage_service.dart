import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal_entry.dart';
import 'app_database.dart';

class StorageService {
  StorageService({AppDatabase? db, String accountUid = 'default'})
      : _db = db,
        _accountUid = accountUid;

  static const _mealsKey = 'caloai_meals_v1';
  static const _calorieGoalKey = 'caloai_calorie_goal';
  static const _proteinGoalKey = 'caloai_protein_goal';
  static const _carbsGoalKey = 'caloai_carbs_goal';
  static const _fatGoalKey = 'caloai_fat_goal';

  final AppDatabase? _db;
  String _accountUid;
  String _rewardScope = 'guest';

  bool get usesDrift => _db != null;
  String get accountUid => _accountUid;

  String get _rewardSnapshotKey =>
      'yakurtlife_reward_snapshot_${_rewardScope}_v1';

  void setAccountUid(String uid) {
    _accountUid = uid.isEmpty ? 'default' : uid;
  }

  void setRewardScope(String scope) {
    _rewardScope = scope.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
  }

  Future<Map<String, dynamic>?> loadRewardSnapshot() async {
    final raw =
        (await SharedPreferences.getInstance()).getString(_rewardSnapshotKey);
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
    final db = _db;
    if (db != null) {
      final rows = await (db.select(db.mealRecords)
            ..where(
              (t) =>
                  t.accountUid.equals(_accountUid) &
                  t.syncStatus.isNotValue('pending_delete'),
            )
            ..orderBy([(t) => OrderingTerm.desc(t.timestamp)]))
          .get();
      return rows.map(_fromRecord).toList();
    }
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_mealsKey) ?? [];
    final entries = <MealEntry>[];
    for (final raw in jsonList) {
      try {
        final meal =
            MealEntry.fromJson(jsonDecode(raw) as Map<String, dynamic>);
        if (meal.syncStatus != 'pending_delete') {
          entries.add(meal);
        }
      } catch (_) {
        // Ignore corrupted legacy JSON items during fallback reads.
      }
    }
    return entries;
  }

  Future<void> saveMeal(MealEntry meal) async {
    final db = _db;
    if (db != null) {
      await db.into(db.mealRecords).insertOnConflictUpdate(_toCompanion(meal));
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_mealsKey) ?? [];
    jsonList.add(jsonEncode(meal.toJson()));
    await prefs.setStringList(_mealsKey, jsonList);
  }

  Future<void> replaceMeals(
    List<MealEntry> meals, {
    bool preservePendingDelete = true,
    bool preserveAllPending = false,
  }) async {
    final db = _db;
    if (db != null) {
      await db.transaction(() async {
        final query = db.delete(db.mealRecords)
          ..where((t) {
            final byAccount = t.accountUid.equals(_accountUid);
            if (preserveAllPending) {
              return byAccount &
                  t.syncStatus.isNotIn(const [
                    'pending_create',
                    'pending_update',
                    'pending_delete',
                    'failed_permanent',
                  ]);
            }
            return preservePendingDelete
                ? byAccount & t.syncStatus.isNotValue('pending_delete')
                : byAccount;
          });
        await query.go();
        for (final meal in meals) {
          await db
              .into(db.mealRecords)
              .insertOnConflictUpdate(_toCompanion(meal));
        }
      });
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _mealsKey,
      meals.map((meal) => jsonEncode(meal.toJson())).toList(),
    );
  }

  Future<void> deleteMeal(String id) async {
    final db = _db;
    if (db != null) {
      await (db.delete(db.mealRecords)
            ..where(
              (t) => t.id.equals(id) & t.accountUid.equals(_accountUid),
            ))
          .go();
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_mealsKey) ?? [];
    jsonList.removeWhere((s) {
      try {
        final map = jsonDecode(s) as Map<String, dynamic>;
        return map['id'] == id;
      } catch (_) {
        return false;
      }
    });
    await prefs.setStringList(_mealsKey, jsonList);
  }

  MealEntry _fromRecord(MealRecord row) => MealEntry(
        id: row.id,
        name: row.name,
        calories: row.calories,
        protein: row.protein,
        carbs: row.carbs,
        fat: row.fat,
        serving: row.serving,
        servingGrams: row.servingGrams,
        timestamp: row.timestamp,
        imagePath: row.imagePath,
        mealType: row.mealType,
        mealId: row.remoteMealId,
        itemId: row.remoteItemId,
        syncStatus: row.syncStatus,
      );

  MealRecordsCompanion _toCompanion(MealEntry meal) => MealRecordsCompanion(
        id: Value(meal.id),
        accountUid: Value(_accountUid),
        remoteMealId: Value(meal.mealId),
        remoteItemId: Value(meal.itemId),
        name: Value(meal.name),
        calories: Value(meal.calories),
        protein: Value(meal.protein),
        carbs: Value(meal.carbs),
        fat: Value(meal.fat),
        serving: Value(meal.serving),
        servingGrams: Value(meal.servingGrams),
        mealType: Value(meal.mealType),
        imagePath: Value(meal.imagePath),
        timestamp: Value(meal.timestamp),
        syncStatus: Value(meal.syncStatus),
        updatedAt: Value(DateTime.now()),
      );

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
