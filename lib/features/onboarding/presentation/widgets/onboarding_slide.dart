import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/onboarding/data/model/onboarding_model.dart';
import 'package:nutrivision/features/onboarding/presentation/widgets/onboarding_progress_indicator.dart';

class OnboardingSlide extends StatelessWidget {
  const OnboardingSlide({
    required this.model,
    required this.currentPage,
    super.key,
  });

  final OnboardingModel model;
  final int currentPage;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isDark = context.isDarkMode;

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = math
            .max(0.0, constraints.maxWidth - 48.w)
            .toDouble();
        final imageSize = math
            .min(320.w, math.min(availableWidth, constraints.maxHeight * 0.44))
            .toDouble();

        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox.square(
                    dimension: imageSize,
                    child: Image.asset(
                      model.imageAsset,
                      fit: BoxFit.contain,
                      semanticLabel: model.title,
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        model.title,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.font32Bold.copyWith(
                          color: isDark ? colors.primary200 : colors.primary700,
                          letterSpacing: -0.7.sp,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: 290.w),
                        child: Text(
                          model.description,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.font16Regular.copyWith(
                            color: colors.muted,
                          ),
                        ),
                      ),
                    ],
                  ),
                  OnboardingProgressIndicator(currentPage: currentPage),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
