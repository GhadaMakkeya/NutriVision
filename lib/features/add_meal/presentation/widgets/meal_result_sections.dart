import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/macro_summary_row.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_analysis_image.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_advice.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_alternatives.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_health_score.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_summary.dart';

class MealResultSections extends StatelessWidget {
  const MealResultSections({super.key, 
    required this.analysis,
    required this.imagePath,
    required this.imageUrl,
    required this.isAlternative,
  });

  final MealAnalysis analysis;
  final String? imagePath;
  final String? imageUrl;
  final bool isAlternative;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MealAnalysisImage(
          imagePath: imagePath,
          imageUrl: imageUrl,
          height: 176,
          borderRadius: 18,
          horizontalInset: 24,
          showFrameBorder: true,
        ),
        SizedBox(height: 18.h),
        MealResultSummary(analysis: analysis),
        SizedBox(height: 16.h),
        MacroSummaryRow(macros: analysis.macros),
        SizedBox(height: 20.h),
        MealResultHealthScore(analysis: analysis),
        if (analysis.advice.isNotEmpty) ...[
          SizedBox(height: 20.h),
          MealResultAdvice(items: analysis.advice),
        ],
        if (!isAlternative && analysis.alternatives.isNotEmpty) ...[
          SizedBox(height: 20.h),
          MealResultAlternatives(alternatives: analysis.alternatives),
        ],
      ],
    );
  }
}