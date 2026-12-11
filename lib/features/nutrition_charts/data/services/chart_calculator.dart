import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';
import '../models/chart_data.dart';

class ChartCalculator {
  static ChartData calculate({
    required List<SavedMeal> meals,
    required ChartPeriod period,
    DateTime? referenceDate,
  }) {
    final now = referenceDate ?? DateTime.now();

    final startDate = _getStartDate(now, period);
    final endDate = _getEndDate(startDate, period);

    final filteredMeals = meals.where((meal) {
      final date = meal.createdAt;

      return date != null &&
          !date.isBefore(startDate) &&
          date.isBefore(endDate);
    }).toList();

    final totalCalories = filteredMeals.fold<double>(
      0,
      (total, meal) =>
          total + meal.analysis.calories.toDouble(),
    );

    double protein = 0;
    double carbs = 0;
    double fat = 0;

    for (final meal in filteredMeals) {
      final macros = meal.analysis.macros;

      protein += macros.proteinG.toDouble();
      carbs += macros.carbsG.toDouble();
      fat += macros.fatG.toDouble();
    }

    final proteinCalories = protein * 4;
    final carbsCalories = carbs * 4;
    final fatCalories = fat * 9;

    final macroTotal =
        proteinCalories + carbsCalories + fatCalories;

    double percentage(double value) {
      return macroTotal == 0 ? 0 : value / macroTotal * 100;
    }

    return ChartData(
      totalCalories: totalCalories,
      buckets: _createBuckets(
        meals: filteredMeals,
        startDate: startDate,
        period: period,
      ),
      proteinPercent: percentage(proteinCalories),
      carbsPercent: percentage(carbsCalories),
      fatPercent: percentage(fatCalories),
    );
  }

  static DateTime _getStartDate(
    DateTime date,
    ChartPeriod period,
  ) {
    switch (period) {
      case ChartPeriod.week:
        final today = DateTime(date.year, date.month, date.day);
        return today.subtract(
          Duration(days: today.weekday - 1),
        );

      case ChartPeriod.month:
        return DateTime(date.year, date.month, 1);

    }
  }

  static DateTime _getEndDate(
    DateTime start,
    ChartPeriod period,
  ) {
    switch (period) {
      case ChartPeriod.week:
        return start.add(const Duration(days: 7));

      case ChartPeriod.month:
        return DateTime(start.year, start.month + 1, 1);
    }
  }

  static List<ChartBucket> _createBuckets({
    required List<SavedMeal> meals,
    required DateTime startDate,
    required ChartPeriod period,
  }) {
    final count = switch (period) {
      ChartPeriod.week => 7,
      ChartPeriod.month => 5,
    };

    final labels = switch (period) {
      ChartPeriod.week => [
          'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun',
        ],
      ChartPeriod.month => [
          'W1', 'W2', 'W3', 'W4', 'W5',
        ],
    };

    return List.generate(count, (index) {
      late DateTime bucketStart;
      late DateTime bucketEnd;

      switch (period) {
        case ChartPeriod.week:
          bucketStart = startDate.add(Duration(days: index));
          bucketEnd = bucketStart.add(const Duration(days: 1));

        case ChartPeriod.month:
          bucketStart = startDate.add(
            Duration(days: index * 7),
          );
          bucketEnd = bucketStart.add(
            const Duration(days: 7),
          );

          final monthEnd = DateTime(
            startDate.year,
            startDate.month + 1,
            1,
          );

          if (bucketEnd.isAfter(monthEnd)) {
            bucketEnd = monthEnd;
          }
          bucketEnd = DateTime(
            startDate.year,
            index + 2,
            1,
          );
      }

      final calories = meals.where((meal) {
        final date = meal.createdAt;

        return date != null &&
            !date.isBefore(bucketStart) &&
            date.isBefore(bucketEnd);
      }).fold<double>(
        0,
        (total, meal) =>
            total + meal.analysis.calories.toDouble(),
      );

      return ChartBucket(
        label: labels[index],
        calories: calories,
      );
    });
  }
}