import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/generated/l10n.dart';

class MealContextBanner extends StatelessWidget {
  const MealContextBanner({super.key, required this.meal});

  final MealAnalysis meal;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final strings = S.of(context);
    final name = meal.name.trim().isEmpty ? strings.defaultMealName : meal.name;

    return Container(
      width: double.infinity,
      margin: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 4.h),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: colors.primary100.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          Icon(Icons.restaurant_rounded, color: colors.primary700),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              '$name · ${strings.caloriesWithUnit(meal.calories.toString())}',
              style: AppTextStyles.font13SemiBold.copyWith(color: colors.text),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

