import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/macro_summary_row.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_health_label.dart';
import 'package:nutrivision/generated/l10n.dart';

class MealResultSummary extends StatelessWidget {
  const MealResultSummary({super.key, required this.analysis});

  final MealAnalysis analysis;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isDark = context.isDarkMode;
    final strings = S.of(context);
    final name = analysis.name.trim().isNotEmpty
        ? analysis.name
        : strings.defaultMealName;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: AppTextStyles.font20Bold.copyWith(color: colors.text),
        ),
        SizedBox(height: 4.h),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8.w,
          runSpacing: 4.h,
          children: [
            Text(
              strings.caloriesWithUnit(formatNutritionValue(analysis.calories)),
              style: AppTextStyles.font14Regular.copyWith(color: colors.muted),
            ),
            if (analysis.healthLabel.trim().isNotEmpty)
              MealResultHealthLabel(
                label: analysis.healthLabel,
                isDark: isDark,
              ),
          ],
        ),
      ],
    );
  }
}