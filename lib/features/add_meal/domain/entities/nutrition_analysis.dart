import 'package:equatable/equatable.dart';

class NutritionAnalysis extends Equatable {
  const NutritionAnalysis({
    required this.success,
    required this.isFood,
    required this.mealName,
    required this.foodItems,
    required this.totals,
    this.healthScore = 0,
    this.healthLabel = '',
    this.healthAssessment = '',
    this.advice = const [],
    this.uncertaintyNotes = const [],
  });

  final bool success;
  final bool isFood;
  final String mealName;
  final List<FoodItem> foodItems;
  final NutritionTotals totals;
  final num healthScore;
  final String healthLabel;
  final String healthAssessment;
  final List<String> advice;
  final List<String> uncertaintyNotes;

  @override
  List<Object?> get props => [
        success,
        isFood,
        mealName,
        foodItems,
        totals,
        healthScore,
        healthLabel,
        healthAssessment,
        advice,
        uncertaintyNotes,
      ];
}

class FoodItem extends Equatable {
  const FoodItem({
    required this.name,
    this.calories = 0,
    this.proteinG = 0,
    this.carbsG = 0,
    this.fatG = 0,
    this.portion,
    this.estimatedPortionGrams,
  });

  final String name;
  final num calories;
  final num proteinG;
  final num carbsG;
  final num fatG;
  final String? portion;
  final num? estimatedPortionGrams;

  @override
  List<Object?> get props => [
        name,
        calories,
        proteinG,
        carbsG,
        fatG,
        portion,
        estimatedPortionGrams,
      ];
}

class NutritionTotals extends Equatable {
  const NutritionTotals({
    this.calories = 0,
    this.proteinG = 0,
    this.carbsG = 0,
    this.fatG = 0,
  });

  final num calories;
  final num proteinG;
  final num carbsG;
  final num fatG;

  @override
  List<Object?> get props => [
        calories,
        proteinG,
        carbsG,
        fatG,
      ];
}
