import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/alternative_meal_card.dart';
import 'package:nutrivision/generated/l10n.dart';

class MealResultAlternatives extends StatelessWidget {
  const MealResultAlternatives({super.key, required this.alternatives});

  final List<Alternative> alternatives;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          S.of(context).healthyAlternativesTitle,
          style: AppTextStyles.font16SemiBold.copyWith(color: colors.text),
        ),
        SizedBox(height: 10.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < alternatives.length; i++) ...[
                  if (i > 0) SizedBox(width: 12.w),
                  AlternativeMealCard(alternative: alternatives[i]),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
