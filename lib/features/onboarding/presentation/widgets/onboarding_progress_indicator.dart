import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/onboarding/data/model/onboarding_model.dart';

class OnboardingProgressIndicator extends StatelessWidget {
  const OnboardingProgressIndicator({required this.currentPage, super.key});

  final int currentPage;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isDark = context.isDarkMode;

    return DotsIndicator(
      dotsCount: OnboardingModel.pages.length,
      position: currentPage.toDouble(),
      animate: true,
      animationDuration: const Duration(milliseconds: 250),
      decorator: DotsDecorator(
        color: colors.muted,
        activeColor: isDark ? colors.primary200 : colors.primary700,
        size: Size.square(8.r),
        activeSize: Size(24.w, 8.r),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999.r),
        ),
        spacing: EdgeInsets.symmetric(horizontal: 4.w),
      ),
    );
  }
}
