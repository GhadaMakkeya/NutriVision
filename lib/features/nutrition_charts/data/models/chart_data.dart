
import 'package:flutter/material.dart';

class ChartData {
  final double totalCalories;
  final List<ChartBucket> buckets;

  final double proteinPercent;
  final double carbsPercent;
  final double fatPercent;

  const ChartData({
    required this.totalCalories,
    required this.buckets,
    required this.proteinPercent,
    required this.carbsPercent,
    required this.fatPercent,
  });

  factory ChartData.empty() {
    return const ChartData(
      totalCalories: 0,
      buckets: [],
      proteinPercent: 0,
      carbsPercent: 0,
      fatPercent: 0,
    );
  }
}

class ChartBucket {
  final String label;
  final double calories;

  const ChartBucket({
    required this.label,
    required this.calories,
  });
}

class NutrientData {
  final String name;
  final double percentage;
  final Color color;

  const NutrientData({
    required this.name,
    required this.percentage,
    required this.color,
  });
}
enum ChartPeriod {
  week,
  month,
}
