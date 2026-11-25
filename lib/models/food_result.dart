class FoodResult {
  final String? analysisId;
  final String name;
  final int calories;
  final double protein;
  final double carbs;
  final double fat;
  final String serving;
  final String? description;
  final double? servingGrams;

  const FoodResult({
    this.analysisId,
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.serving,
    this.description,
    this.servingGrams,
  });

  FoodResult copyWith({
    String? name,
    int? calories,
    double? protein,
    double? carbs,
    double? fat,
    String? serving,
    String? description,
    double? servingGrams,
  }) =>
      FoodResult(
        analysisId: analysisId,
        name: name ?? this.name,
        calories: calories ?? this.calories,
        protein: protein ?? this.protein,
        carbs: carbs ?? this.carbs,
        fat: fat ?? this.fat,
        serving: serving ?? this.serving,
        description: description ?? this.description,
        servingGrams: servingGrams ?? this.servingGrams,
      );

  factory FoodResult.fromJson(Map<String, dynamic> json) {
    return FoodResult(
      analysisId: json['analysis_id'] as String?,
      name: json['name'] as String? ?? 'Món ăn không xác định',
      // FastAPI/Pydantic can serialize Decimal values as JSON strings. Accept
      // both strings and numbers so one response format difference cannot
      // break the camera flow after the image has already been analyzed.
      calories: _asDouble(json['calories'])?.round() ?? 0,
      protein: _asDouble(json['protein']) ?? 0.0,
      carbs: _asDouble(json['carbs']) ?? 0.0,
      fat: _asDouble(json['fat']) ?? 0.0,
      serving: json['serving'] as String? ?? '1 khẩu phần',
      description: json['description'] as String?,
      servingGrams: _asDouble(json['serving_grams']),
    );
  }

  static double? _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value.trim());
    return null;
  }

  Map<String, dynamic> toJson() => {
        'analysis_id': analysisId,
        'name': name,
        'calories': calories,
        'protein': protein,
        'carbs': carbs,
        'fat': fat,
        'serving': serving,
        'description': description,
        'serving_grams': servingGrams,
      };

  // Calories from each macro (for percentage display)
  double get caloriesFromProtein => protein * 4;
  double get caloriesFromCarbs => carbs * 4;
  double get caloriesFromFat => fat * 9;

  double get proteinPercent =>
      calories > 0 ? (caloriesFromProtein / calories).clamp(0.0, 1.0) : 0;
  double get carbsPercent =>
      calories > 0 ? (caloriesFromCarbs / calories).clamp(0.0, 1.0) : 0;
  double get fatPercent =>
      calories > 0 ? (caloriesFromFat / calories).clamp(0.0, 1.0) : 0;
}
