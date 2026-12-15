import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';
import 'package:nutrivision/features/nutrition_charts/data/models/chart_data.dart';
import 'package:nutrivision/features/nutrition_charts/data/services/chart_calculator.dart';
import 'package:nutrivision/features/nutrition_charts/presentation/widgets/calories_chart.dart';
import 'package:nutrivision/features/nutrition_charts/presentation/widgets/macronutrients.dart';
import 'package:nutrivision/features/nutrition_charts/presentation/widgets/period_selector.dart';
import 'package:nutrivision/features/nutrition_charts/presentation/widgets/section_title.dart';
import 'package:nutrivision/generated/l10n.dart';

class ChartsBody extends StatelessWidget {
  const ChartsBody({
    super.key,
    required this.meals,
    required this.period,
    required this.onPeriodChanged,
  });

  final List<SavedMeal> meals;
  final ChartPeriod period;
  final ValueChanged<int> onPeriodChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<CustomAppColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = S.of(context);

    final ChartData data = ChartCalculator.calculate(
      meals: meals,
      period: period,
    );

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PeriodSelector(
            selectedIndex: period.index,
            onChanged: onPeriodChanged,
          ),
          SizedBox(height: 20.h),
          SectionTitle(l10n.totalCalories),
          SizedBox(height: 8.h),
          Text(
            '${data.totalCalories.round()} ${l10n.kcal}',
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.success,
            ),
          ),
          SizedBox(height: 18.h),
          CaloriesChart(buckets: data.buckets),
          SizedBox(height: 24.h),
          SectionTitle(l10n.macronutrients),
          SizedBox(height: 16.h),
          Macronutrients(data: data),
        ],
      ),
    );
  }
}
