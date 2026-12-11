import 'meal_analysis.dart';

abstract final class MealAnalysisDummy {
  static const skeleton = MealAnalysis(
    name: 'Grilled chicken with vegetables',
    calories: 520,
    healthLabel: 'Balanced',
    macros: Macros(proteinG: 42, carbsG: 38, fatG: 19),
    macrosPercent: MacrosPercent(protein: 36, carbs: 33, fat: 31),
    healthScore: 8.5,
    healthHeadline: 'A balanced meal',
    healthSummary: 'A nutrient-rich meal with lean protein and vegetables.',
    advice: [
      'Pair this meal with water.',
      'Add a serving of vegetables for extra fiber.',
    ],
  );
}
