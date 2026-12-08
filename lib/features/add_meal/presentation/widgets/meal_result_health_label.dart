import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

class MealResultHealthLabel extends StatelessWidget {
  const MealResultHealthLabel({super.key, required this.label, required this.isDark});

  final String label;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: (isDark ? colors.primary700 : colors.primary100).withValues(
          alpha: 0.7,
        ),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        label.trim(),
        style: AppTextStyles.font12SemiBold.copyWith(
          color: isDark ? colors.primary200 : colors.primary800,
        ),
      ),
    );
  }
}