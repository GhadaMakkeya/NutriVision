import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import '../../data/models/meal_analysis.dart';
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
    final isAlternative = args?.isAlternative ?? false;

    // For alternatives, never show the user's photo: use Pexels via imageQuery.
    final imagePath = isAlternative ? null : args?.imagePath;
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
                              imageQuery: analysis.imageQuery,
                              height: 176,
                              borderRadius: 18,
                              horizontalInset: 24,
                              showFrameBorder: true,
                            ),
                            SizedBox(height: 18.h),
                            Text(
                              analysis.name,
                              style: AppTextStyles.font20Bold.copyWith(
                                color: colors.text,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 8.w,
                              runSpacing: 4.h,
                              children: [
                                Text(
                                  '${formatNutritionValue(analysis.calories)} kcal',
                                  style: AppTextStyles.font14Regular.copyWith(
                                    color: colors.muted,
                                  ),
                                ),
                                if (analysis.healthLabel.trim().isNotEmpty)
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10.w,
                                      vertical: 3.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: (isDark
                                              ? colors.primary700
                                              : colors.primary100)
                                          .withValues(alpha: 0.7),
                                      borderRadius: BorderRadius.circular(20.r),
                                    ),
                                    child: Text(
                                      analysis.healthLabel.trim(),
                                      style:
                                          AppTextStyles.font12SemiBold.copyWith(
                                        color: isDark
                                            ? colors.primary200
                                            : colors.primary800,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            SizedBox(height: 16.h),
                            MacroSummaryRow(macros: analysis.macros),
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
                              label: analysis.healthHeadline,
                              assessment: analysis.healthSummary,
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
                            // Hide alternatives section when viewing an alternative
                            // or when the list is empty.
                            if (!isAlternative &&
                                analysis.alternatives.isNotEmpty) ...[
                              SizedBox(height: 20.h),
                              Text(
                                'Healthy Alternatives',
                                style: AppTextStyles.font16SemiBold.copyWith(
                                  color: colors.text,
                                ),
                              ),
                              SizedBox(height: 10.h),
                              SizedBox(
                                height: 156.h,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: analysis.alternatives.length,
                                  separatorBuilder: (_, _) =>
                                      SizedBox(width: 12.w),
                                  itemBuilder: (context, index) =>
                                      _AlternativeCard(
                                    alternative: analysis.alternatives[index],
                                    originalImagePath: args?.imagePath,
                                  ),
                                ),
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
                                isAlternative: isAlternative,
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

class _AlternativeCard extends StatelessWidget {
  const _AlternativeCard({
    required this.alternative,
    this.originalImagePath,
  });

  final Alternative alternative;

  /// Passed through so the alternative screen can still use the user's photo
  /// if needed (unused here — alternatives always use Pexels — but forwarded
  /// to MealResultArgs for consistency).
  final String? originalImagePath;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;

    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(16.r),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        borderRadius: BorderRadius.circular(16.r),
        onTap: () => context.push(
          Routes.mealResultScreen,
          extra: MealResultArgs(
            analysis: alternative,
            isAlternative: true,
          ),
        ),
        child: Container(
          width: 148.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: colors.border),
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
              PexelsQueryImage(
                query: alternative.imageQuery,
                width: double.infinity,
                height: 86.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      alternative.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.font13SemiBold.copyWith(
                        color: colors.text,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      '${formatNutritionValue(alternative.calories)} kcal',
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
    final visibleItems = items
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();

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
