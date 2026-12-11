import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis_dummy.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/macro_summary_row.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_analysis_image.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_advice.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_health_score.dart';
import 'package:skeletonizer/skeletonizer.dart';

class MealResultAlternativeLoading extends StatelessWidget {
  const MealResultAlternativeLoading({
    super.key,
    required this.analysis,
    required this.imageUrl,
  });

  final MealAnalysis? analysis;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final preview = analysis;
    final colors = context.customAppColors;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MealAnalysisImage(
            imagePath: null,
            imageUrl: imageUrl,
            height: 200,
            borderRadius: 18,
            horizontalInset: 24,
            showFrameBorder: true,
          ),
          SizedBox(height: 18.h),
          if (preview?.name.trim().isNotEmpty == true)
            Text(
              preview!.name,
              style: AppTextStyles.font20Bold.copyWith(color: colors.text),
            ),
          SizedBox(height: 20.h),
          Skeletonizer(
            enabled: true,
            ignorePointers: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MacroSummaryRow(macros: MealAnalysisDummy.skeleton.macros),
                SizedBox(height: 20.h),
                MealResultHealthScore(analysis: MealAnalysisDummy.skeleton),
                SizedBox(height: 20.h),
                MealResultAdvice(items: MealAnalysisDummy.skeleton.advice),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
