import 'dart:convert';

import '../../domain/entities/nutrition_analysis.dart';

class NutritionAnalysisModel extends NutritionAnalysis {
  const NutritionAnalysisModel({
    required super.success,
    required super.isFood,
    required super.mealName,
    required super.foodItems,
    required super.totals,
    super.healthScore,
    super.healthLabel,
    super.healthAssessment,
    super.advice,
    super.uncertaintyNotes,
  });

  factory NutritionAnalysisModel.fromRawData(dynamic rawData) {
    if (rawData == null) {
      throw const FormatException('Response data is null');
    }

    dynamic data = rawData;

    // Handle String response wrapped in Markdown json fences or raw JSON
    if (data is String) {
      var cleaned = data.trim();
      if (cleaned.startsWith('```json')) {
        cleaned = cleaned.substring(7);
      } else if (cleaned.startsWith('```')) {
        cleaned = cleaned.substring(3);
      }
      if (cleaned.endsWith('```')) {
        cleaned = cleaned.substring(0, cleaned.length - 3);
      }
      data = jsonDecode(cleaned.trim());
    }

    // Handle List with a single Map
    if (data is List) {
      if (data.isEmpty || data.first is! Map) {
        throw const FormatException('Expected non-empty list of maps');
      }
      data = data.first;
    }

    if (data is! Map) {
      throw const FormatException('Invalid JSON data format, expected Map');
    }

    final json = Map<String, dynamic>.from(data);

    // Required fields: success == true, meal_name, totals
    final success = json['success'];
    if (success != true) {
      throw const FormatException('Response success is not true');
    }

    final mealName = json['meal_name']?.toString();
    if (mealName == null || mealName.trim().isEmpty) {
      throw const FormatException('Missing required field: meal_name');
    }

    final totalsRaw = json['totals'];
    if (totalsRaw == null || totalsRaw is! Map) {
      throw const FormatException('Missing or invalid required field: totals');
    }

    final isFood = json['is_food'] is bool ? (json['is_food'] as bool) : true;

    final totals = NutritionTotalsModel.fromJson(
      Map<String, dynamic>.from(totalsRaw),
    );

    final rawFoodItems = json['food_items'];
    final foodItems = (rawFoodItems is List)
        ? rawFoodItems
            .whereType<Map>()
            .map((e) => FoodItemModel.fromJson(Map<String, dynamic>.from(e)))
            .toList()
        : <FoodItemModel>[];

    final adviceRaw = json['advice'];
    final advice = (adviceRaw is List)
        ? adviceRaw.map((e) => e.toString()).toList()
        : <String>[];

    final uncertaintyRaw = json['uncertainty_notes'];
    final uncertaintyNotes = (uncertaintyRaw is List)
        ? uncertaintyRaw.map((e) => e.toString()).toList()
        : <String>[];

    return NutritionAnalysisModel(
      success: true,
      isFood: isFood,
      mealName: mealName,
      foodItems: foodItems,
      totals: totals,
      healthScore: _parseNum(json['health_score']),
      healthLabel: json['health_label']?.toString() ?? '',
      healthAssessment: json['health_assessment']?.toString() ?? '',
      advice: advice,
      uncertaintyNotes: uncertaintyNotes,
    );
  }

  static num _parseNum(dynamic value, [num fallback = 0]) {
    if (value == null) return fallback;
    if (value is num) return value;
    if (value is String) {
      final parsed = num.tryParse(value);
      if (parsed != null) return parsed;
    }
    return fallback;
  }
}

class FoodItemModel extends FoodItem {
  const FoodItemModel({
    required super.name,
    super.calories,
    super.proteinG,
    super.carbsG,
    super.fatG,
    super.portion,
    super.estimatedPortionGrams,
  });

  factory FoodItemModel.fromJson(Map<String, dynamic> json) {
    num? portionGrams;
    final rawPortionGrams = json['estimated_portion_grams'];
    if (rawPortionGrams != null) {
      if (rawPortionGrams is num) {
        portionGrams = rawPortionGrams;
      } else if (rawPortionGrams is String) {
        portionGrams = num.tryParse(rawPortionGrams);
      }
    }

    return FoodItemModel(
      name: json['name']?.toString() ?? '',
      calories: NutritionAnalysisModel._parseNum(json['calories']),
      proteinG: NutritionAnalysisModel._parseNum(json['protein_g']),
      carbsG: NutritionAnalysisModel._parseNum(json['carbs_g']),
      fatG: NutritionAnalysisModel._parseNum(json['fat_g']),
      portion: json['portion']?.toString(),
      estimatedPortionGrams: portionGrams,
    );
  }
}

class NutritionTotalsModel extends NutritionTotals {
  const NutritionTotalsModel({
    super.calories,
    super.proteinG,
    super.carbsG,
    super.fatG,
  });

  factory NutritionTotalsModel.fromJson(Map<String, dynamic> json) {
    return NutritionTotalsModel(
      calories: NutritionAnalysisModel._parseNum(json['calories']),
      proteinG: NutritionAnalysisModel._parseNum(json['protein_g']),
      carbsG: NutritionAnalysisModel._parseNum(json['carbs_g']),
      fatG: NutritionAnalysisModel._parseNum(json['fat_g']),
    );
  }
}
