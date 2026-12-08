import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/generated/l10n.dart';
import '../../data/models/meal_analysis.dart';
import '../models/meal_result_args.dart';
import 'macro_summary_row.dart';
import 'meal_analysis_image.dart';

/// Compact horizontal card for a healthy alternative meal that opens its full
/// analysis details on tap.
class AlternativeMealCard extends StatelessWidget {
  const AlternativeMealCard({required this.alternative, super.key});

  final Alternative alternative;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final strings = S.of(context);
    final title = alternative.name.trim().isNotEmpty
        ? alternative.name
        : strings.defaultMealName;

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: colors.border),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: InkWell(
        onTap: () => context.push(
          Routes.mealResultScreen,
          extra: MealResultArgs(
            analysis: alternative,
            imageUrl: alternative.imageUrl,
            imageAuthor: alternative.imageAuthor,
            imageAuthorUrl: alternative.imageAuthorUrl,
            imageSourceUrl: alternative.imageSourceUrl,
            isAlternative: true,
          ),
        ),
        child: SizedBox(
          width: 148.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FoodPhotoImage(
                imageUrl: alternative.imageUrl,
                width: double.infinity,
                height: 86.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.font13SemiBold.copyWith(
                        color: colors.text,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      strings.caloriesWithUnit(
                        formatNutritionValue(alternative.calories),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.font12Regular.copyWith(
                        color: colors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
