import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/localization/failure_localization.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/generated/l10n.dart';
import '../cubit/save_meal_cubit.dart';
import '../cubit/save_meal_state.dart';
import '../models/meal_result_args.dart';
import '../widgets/alternative_meal_card.dart';
import '../widgets/bullet_notes_card.dart';
import '../widgets/health_score_card.dart';
import '../widgets/macro_summary_row.dart';
import '../widgets/meal_analysis_image.dart';

class MealResultScreen extends StatelessWidget {
  const MealResultScreen({
    this.args,
    super.key,
  });

  final MealResultArgs? args;

  static MealResultArgs? _cachedArgs;

  @override
  Widget build(BuildContext context) {
    if (args != null) {
      _cachedArgs = args;
    }
    final effectiveArgs = args ?? _cachedArgs;
    final colors = context.customAppColors;
    final isDark = context.isDarkMode;
    final strings = S.of(context);
    final analysis = effectiveArgs?.analysis;
    final isAlternative = effectiveArgs?.isAlternative ?? false;

    // For alternatives, never show the user's photo: use Pexels via imageQuery.
    final imagePath = isAlternative ? null : effectiveArgs?.imagePath;
    final hasImage = imagePath != null && imagePath.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(strings.aiAnalysisResultTitle),
        actions: [
          if (hasImage)
            IconButton(
              tooltip: strings.viewFullImage,
              icon: Icon(Icons.crop_free_rounded, size: 22.r),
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
                    strings.noAnalysisData,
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
                              analysis.name.trim().isNotEmpty
                                  ? analysis.name
                                  : strings.defaultMealName,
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
                                  strings.caloriesWithUnit(
                                    formatNutritionValue(analysis.calories),
                                  ),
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
                              strings.healthScoreTitle,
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
                                strings.aiAdviceTitle,
                                style: AppTextStyles.font16SemiBold.copyWith(
                                  color: colors.text,
                                ),
                              ),
                              SizedBox(height: 10.h),
                              BulletNotesCard(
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
                                strings.healthyAlternativesTitle,
                                style: AppTextStyles.font16SemiBold.copyWith(
                                  color: colors.text,
                                ),
                              ),
                              SizedBox(height: 10.h),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: IntrinsicHeight(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      for (var i = 0;
                                          i < analysis.alternatives.length;
                                          i++) ...[
                                        if (i > 0) SizedBox(width: 12.w),
                                        AlternativeMealCard(
                                          alternative:
                                              analysis.alternatives[i],
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        SizedBox(height: 24.h),
                        BlocProvider<SaveMealCubit>(
                          create: (_) => getIt<SaveMealCubit>(),
                          child: BlocConsumer<SaveMealCubit, SaveMealState>(
                            listener: (context, state) {
                              if (state is SaveMealSuccess) {
                                AppSnackBar.showSuccess(
                                  context,
                                  strings.mealSavedSuccess,
                                );
                              } else if (state is SaveMealFailure) {
                                AppSnackBar.showError(
                                  context,
                                  state.failure.customMessage ??
                                      state.failure.code
                                          .localizedMessage(strings),
                                );
                              }
                            },
                            builder: (context, state) {
                              final isSaving = state is SaveMealLoading;
                              final isSaved = state is SaveMealSuccess;
                              return AppButton(
                                label: isSaved
                                    ? strings.mealSaved
                                    : strings.saveMeal,
                                isLoading: isSaving,
                                backgroundColor: isDark
                                    ? colors.primary700
                                    : colors.primary800,
                                textColor: isDark ? colors.text : colors.surface,
                                borderRadius: 28,
                                height: 52,
                                onPressed: isSaving || isSaved
                                    ? null
                                    : () => context
                                        .read<SaveMealCubit>()
                                        .saveMeal(
                                          analysis: analysis,
                                          imagePath: imagePath,
                                        ),
                              );
                            },
                          ),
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
