class MealAnalysisResult {
  const MealAnalysisResult({
    required this.mealName,
    required this.calories,
    required this.protein,
    required this.carbohydrates,
    required this.fats,
    required this.fiber,
    required this.sugar,
    required this.sodium,
    required this.nutritionalAdvice,
  });

  final String mealName;
  final double calories;
  final double protein;
  final double carbohydrates;
  final double fats;
  final double fiber;
  final double sugar;
  final double sodium;
  final String nutritionalAdvice;

  factory MealAnalysisResult.fromJson(Map<String, dynamic> json) {
    return MealAnalysisResult(
      mealName: _requiredString(json, const ['meal_name', 'mealName']),
      calories: _requiredNumber(json, const ['calories']),
      protein: _requiredNumber(json, const ['protein_g', 'protein']),
      carbohydrates: _requiredNumber(
        json,
        const ['carbohydrates_g', 'carbohydrates', 'carbs'],
      ),
      fats: _requiredNumber(json, const ['fats_g', 'fats', 'fat']),
      fiber: _requiredNumber(json, const ['fiber_g', 'fiber']),
      sugar: _requiredNumber(json, const ['sugar_g', 'sugar']),
      sodium: _requiredNumber(json, const ['sodium_mg', 'sodium']),
      nutritionalAdvice: _requiredString(
        json,
        const ['nutritional_advice', 'advice'],
      ),
    );
  }

  static String _requiredString(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key];
      if (value is String && value.trim().isNotEmpty) return value.trim();
    }
    throw FormatException('Missing or invalid ${keys.first} in meal analysis.');
  }

  static double _requiredNumber(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key];
      if (value is num) return value.toDouble();
      if (value is String) {
        final parsed = double.tryParse(value);
        if (parsed != null) return parsed;
      }
    }
    throw FormatException('Missing or invalid ${keys.first} in meal analysis.');
  }
}
