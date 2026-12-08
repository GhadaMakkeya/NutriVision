import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/health_score_card.dart';
import 'package:nutrivision/generated/l10n.dart';

class MealResultHealthScore extends StatelessWidget {
  const MealResultHealthScore({super.key, required this.analysis});

  final MealAnalysis analysis;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          S.of(context).healthScoreTitle,
          style: AppTextStyles.font16SemiBold.copyWith(color: colors.text),
        ),
        SizedBox(height: 10.h),
        HealthScoreCard(
          score: analysis.healthScore,
          label: analysis.healthHeadline,
          assessment: analysis.healthSummary,
        ),
      ],
    );
  }
}