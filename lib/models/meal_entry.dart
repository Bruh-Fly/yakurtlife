import 'food_result.dart';

class MealEntry {
  final String id;
  final String name;
  final int calories;
  final double protein;
  final double carbs;
  final double fat;
  final String serving;
  final DateTime timestamp;
  final String? imagePath;
  final String mealType;
  final String? mealId;
  final String? itemId;
  final double? servingGrams;
  final String syncStatus;

  const MealEntry({
    required this.id,
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.serving,
    required this.timestamp,
    this.imagePath,
    this.mealType = 'other',
    this.mealId,
    this.itemId,
    this.servingGrams,
    this.syncStatus = 'synced',
  });

  bool get isPendingSync =>
      syncStatus == 'pending_create' ||
      syncStatus == 'pending_update' ||
      syncStatus == 'pending_delete';

  bool get isSyncFailed => syncStatus == 'failed_permanent';

  MealEntry copyWith({
    String? id,
    String? name,
    int? calories,
    double? protein,
    double? carbs,
    double? fat,
    String? serving,
    DateTime? timestamp,
    String? imagePath,
    String? mealType,
    String? mealId,
    String? itemId,
    double? servingGrams,
    String? syncStatus,
  }) =>
      MealEntry(
        id: id ?? this.id,
        name: name ?? this.name,
        calories: calories ?? this.calories,
        protein: protein ?? this.protein,
        carbs: carbs ?? this.carbs,
        fat: fat ?? this.fat,
        serving: serving ?? this.serving,
        timestamp: timestamp ?? this.timestamp,
        imagePath: imagePath ?? this.imagePath,
        mealType: mealType ?? this.mealType,
        mealId: mealId ?? this.mealId,
        itemId: itemId ?? this.itemId,
        servingGrams: servingGrams ?? this.servingGrams,
        syncStatus: syncStatus ?? this.syncStatus,
      );

  factory MealEntry.fromFoodResult(
    FoodResult result, {
    required String id,
    required DateTime timestamp,
    String? imagePath,
    String mealType = 'other',
    String? mealId,
    String? itemId,
    double? servingGrams,
    String syncStatus = 'synced',
  }) {
    return MealEntry(
      id: id,
      name: result.name,
      calories: result.calories,
      protein: result.protein,
      carbs: result.carbs,
      fat: result.fat,
      serving: result.serving,
      timestamp: timestamp,
      imagePath: imagePath,
      mealType: mealType,
      mealId: mealId,
      itemId: itemId,
      servingGrams: servingGrams,
      syncStatus: syncStatus,
    );
  }

  factory MealEntry.fromJson(Map<String, dynamic> json) {
    return MealEntry(
      id: json['id'] as String,
      name: json['name'] as String,
      calories: (json['calories'] as num).toInt(),
      protein: (json['protein'] as num).toDouble(),
      carbs: (json['carbs'] as num).toDouble(),
      fat: (json['fat'] as num).toDouble(),
      serving: json['serving'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      imagePath: json['imagePath'] as String?,
      mealType: json['mealType'] as String? ?? 'other',
      mealId: json['mealId'] as String?,
      itemId: json['itemId'] as String?,
      servingGrams: (json['servingGrams'] as num?)?.toDouble(),
      syncStatus: json['syncStatus'] as String? ??
          (json['mealId'] != null ? 'synced' : 'local_only'),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'calories': calories,
        'protein': protein,
        'carbs': carbs,
        'fat': fat,
        'serving': serving,
        'timestamp': timestamp.toIso8601String(),
        'imagePath': imagePath,
        'mealType': mealType,
        'mealId': mealId,
        'itemId': itemId,
        'servingGrams': servingGrams,
        'syncStatus': syncStatus,
      };
}
