import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import '../models/meal_result_args.dart';
import '../widgets/health_score_card.dart';
import '../widgets/macro_summary_row.dart';
import '../widgets/meal_analysis_image.dart';

class MealResultScreen extends StatelessWidget {
  const MealResultScreen({
    this.args,
    super.key,
  });

  final MealResultArgs? args;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isDark = context.isDarkMode;
    final analysis = args?.analysis;
    final imagePath = args?.imagePath;
    final hasImage = imagePath != null && imagePath.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            size: 20.r,
            color: colors.text,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'AI Analysis Result',
          style: AppTextStyles.font18SemiBold.copyWith(
            color: colors.text,
          ),
        ),
        actions: [
          if (hasImage)
            IconButton(
              tooltip: 'View full image',
              icon: Icon(
                Icons.crop_free_rounded,
                size: 22.r,
                color: colors.text,
              ),
              onPressed: () => showFullscreenMealImage(context, imagePath),
            ),
        ],
      ),
      body: SafeArea(
        child: analysis == null
            ? Center(
                child: Padding(
                  padding: EdgeInsets.all(24.r),
                  child: Text(
                    'No analysis data available.',
                    style: AppTextStyles.font14Regular.copyWith(
                      color: colors.muted,
                    ),
                  ),
                ),
              )
            : LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 20.h),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 28.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            MealAnalysisImage(
                              imagePath: imagePath,
                              height: 176,
                              borderRadius: 18,
                              horizontalInset: 24,
                              showFrameBorder: true,
                            ),
                            SizedBox(height: 18.h),
                            Text(
                              analysis.mealName,
                              style: AppTextStyles.font20Bold.copyWith(
                                color: colors.text,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 6.w,
                              runSpacing: 4.h,
                              children: [
                                Text(
                                  '${formatNutritionValue(analysis.totals.calories)} kcal',
                                  style: AppTextStyles.font14Regular.copyWith(
                                    color: colors.muted,
                                  ),
                                ),
                                if (analysis.healthLabel.trim().isNotEmpty) ...[
                                  Text(
                                    '•',
                                    style: AppTextStyles.font14Regular.copyWith(
                                      color: colors.muted,
                                    ),
                                  ),
                                  Text(
                                    analysis.healthLabel.trim(),
                                    style: AppTextStyles.font14SemiBold.copyWith(
                                      color: isDark
                                          ? colors.primary300
                                          : colors.primary700,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            SizedBox(height: 16.h),
                            MacroSummaryRow(totals: analysis.totals),
                            SizedBox(height: 20.h),
                            Text(
                              'Health Score',
                              style: AppTextStyles.font16SemiBold.copyWith(
                                color: colors.text,
                              ),
                            ),
                            SizedBox(height: 10.h),
                            HealthScoreCard(
                              score: analysis.healthScore,
                              label: analysis.healthLabel,
                              assessment: analysis.healthAssessment,
                            ),
                            if (analysis.advice.isNotEmpty) ...[
                              SizedBox(height: 20.h),
                              Text(
                                'AI Advice',
                                style: AppTextStyles.font16SemiBold.copyWith(
                                  color: colors.text,
                                ),
                              ),
                              SizedBox(height: 10.h),
                              _BulletNotesCard(
                                items: analysis.advice,
                                bulletColor: isDark
                                    ? colors.primary300
                                    : colors.primary700,
                                borderColor: colors.border,
                              ),
                            ],
                            if (analysis.uncertaintyNotes.isNotEmpty) ...[
                              SizedBox(height: 20.h),
                              Text(
                                'Uncertainty Notes',
                                style: AppTextStyles.font16SemiBold.copyWith(
                                  color: colors.text,
                                ),
                              ),
                              SizedBox(height: 10.h),
                              _BulletNotesCard(
                                items: analysis.uncertaintyNotes,
                                bulletColor: colors.warning,
                                borderColor:
                                    colors.warning.withValues(alpha: 0.45),
                              ),
                            ],
                          ],
                        ),
                        SizedBox(height: 24.h),
                        AppButton(
                          label: 'Save Meal',
                          backgroundColor: isDark
                              ? colors.primary700
                              : colors.primary800,
                          textColor: isDark ? colors.text : colors.surface,
                          borderRadius: 28,
                          height: 52,
                          onPressed: () {
                            context.push(
                              Routes.mealDetailsScreen,
                              extra: MealResultArgs(
                                analysis: analysis,
                                imagePath: imagePath,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

class _BulletNotesCard extends StatelessWidget {
  const _BulletNotesCard({
    required this.items,
    required this.bulletColor,
    required this.borderColor,
  });

  final List<String> items;
  final Color bulletColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final visibleItems =
        items.map((item) => item.trim()).where((item) => item.isNotEmpty).toList();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: colors.text.withValues(alpha: 0.03),
            blurRadius: 8.r,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < visibleItems.length; i++) ...[
            if (i > 0) SizedBox(height: 10.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: Container(
                    width: 6.r,
                    height: 6.r,
                    decoration: BoxDecoration(
                      color: bulletColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    visibleItems[i],
                    style: AppTextStyles.font13Regular.copyWith(
                      color: colors.muted,
                      height: 1.45,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
