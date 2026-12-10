import 'package:flutter/material.dart';

import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';
import 'package:nutrivision/features/nutrition_charts/data/models/chart_data.dart';
import 'package:nutrivision/features/nutrition_charts/data/services/chart_calculator.dart';
import 'package:nutrivision/features/nutrition_charts/presentation/widgets/calories_chart.dart';
import 'package:nutrivision/features/nutrition_charts/presentation/widgets/macronutrients.dart';
import 'package:nutrivision/features/nutrition_charts/presentation/widgets/period_selector.dart';

class NutritionCharts extends StatefulWidget {
  final String userId;
  final FirestoreService firestoreService;

  const NutritionCharts({
    super.key,
    required this.userId,
    required this.firestoreService,
  });

  @override
  State<NutritionCharts> createState() =>
      _NutritionChartsState();
}

class _NutritionChartsState extends State<NutritionCharts> {
  late Stream<List<SavedMeal>> _mealsStream;

  ChartPeriod selectedPeriod = ChartPeriod.week;

  @override
  void initState() {
    super.initState();
    _initializeMealsStream();
  }

  void _initializeMealsStream() {
    _mealsStream = widget.firestoreService.watchMeals(
      widget.userId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<CustomAppColors>()!;

    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: _buildAppBar(colors, textTheme),
      body: SafeArea(
        child: StreamBuilder<List<SavedMeal>>(
          stream: _mealsStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState ==
                    ConnectionState.waiting &&
                !snapshot.hasData) {
              return Center(
                child: CircularProgressIndicator(
                  color: colors.success,
                ),
              );
            }

            if (snapshot.hasError) {
              return _buildError(colors);
            }

            final meals = snapshot.data ?? [];

            final chartData = ChartCalculator.calculate(
              meals: meals,
              period: selectedPeriod,
            );

            return _buildContent(
              chartData,
              colors,
              textTheme,
            );
          },
        ),
      ),
    );
  }

  // AppBar

  PreferredSizeWidget _buildAppBar(
    CustomAppColors colors,
    TextTheme textTheme,
  ) {
    return AppBar(
      automaticallyImplyLeading: false,
      centerTitle: false,
      titleSpacing: 8,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(
          Icons.arrow_back_ios_new,
          size: 20,
        ),
      ),
      title: Text(
        'Nutrition Charts',
        style: textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: colors.text,
        ),
      ),
    );
  }

  // Main Content

  Widget _buildContent(
    ChartData data,
    CustomAppColors colors,
    TextTheme textTheme,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PeriodSelector(
            selectedIndex: selectedPeriod.index,
            onChanged: (index) {
              setState(() {
                selectedPeriod = ChartPeriod.values[index];
              });
            },
          ),

          const SizedBox(height: 20),

          Text(
            'Total Calories',
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.text,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            '${data.totalCalories.round()} kcal',
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.success,
            ),
          ),

          const SizedBox(height: 18),

          CaloriesChart(
            buckets: data.buckets,
          ),

          const SizedBox(height: 24),

          Text(
            'Macronutrients',
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.text,
            ),
          ),

          const SizedBox(height: 16),

          Macronutrients(data: data),
        ],
      ),
    );
  }

  // Error State

  Widget _buildError(CustomAppColors colors) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          'Failed to load nutrition charts.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: colors.error,
          ),
        ),
      ),
    );
  }
}