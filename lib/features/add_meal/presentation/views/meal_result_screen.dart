import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/core/localization/failure_localization.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/domain/repos/add_meal_repository.dart';
import 'package:nutrivision/generated/l10n.dart';
import '../models/meal_result_args.dart';
import '../widgets/alternative_meal_card.dart';
import '../widgets/bullet_notes_card.dart';
import '../widgets/health_score_card.dart';
import '../widgets/macro_summary_row.dart';
import '../widgets/meal_analysis_image.dart';

class MealResultScreen extends StatefulWidget {
  const MealResultScreen({this.args, super.key});

  final MealResultArgs? args;

  @override
  State<MealResultScreen> createState() => _MealResultScreenState();
}

class _MealResultScreenState extends State<MealResultScreen> {
  MealAnalysis? _analysis;
  AppFailure? _alternativeFailure;
  bool _isAnalyzingAlternative = false;

  @override
  void initState() {
    super.initState();
    _analysis = widget.args?.analysis;

    if (widget.args?.isAlternative ?? false) {
      _isAnalyzingAlternative = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _analyzeAlternative();
      });
    }
  }

  Future<void> _analyzeAlternative() async {
    final alternativeName = widget.args?.analysis.name.trim();
    if (alternativeName == null || alternativeName.isEmpty) {
      setState(() {
        _isAnalyzingAlternative = false;
        _alternativeFailure = const AppFailure(code: FailureCode.invalidInput);
      });
      return;
    }

    setState(() {
      _isAnalyzingAlternative = true;
      _alternativeFailure = null;
    });

    try {
      final result = await getIt<AddMealRepository>().analyzeMeal(
        description: alternativeName,
      );
      if (!mounted) return;

      result.when(
        onSuccess: (analysis) => setState(() {
          _analysis = analysis;
          _isAnalyzingAlternative = false;
          _alternativeFailure = null;
        }),
        onError: (failure) => setState(() {
          _isAnalyzingAlternative = false;
          _alternativeFailure = failure;
        }),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isAnalyzingAlternative = false;
        _alternativeFailure = const AppFailure(code: FailureCode.unknown);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isDark = context.isDarkMode;
    final strings = S.of(context);
    final args = widget.args;
    final analysis = _analysis;
    final isAlternative = args?.isAlternative ?? false;

    // Alternatives use their workflow photo URL; original image analysis keeps
    // showing the photo the user selected.
    final imagePath = isAlternative ? null : args?.imagePath;
    final argumentImageUrl = args?.imageUrl?.trim();
    final analysisImageUrl = analysis?.imageUrl.trim();
    final imageUrl = isAlternative
        ? (argumentImageUrl?.isNotEmpty == true
              ? argumentImageUrl
              : analysisImageUrl)
        : (analysisImageUrl?.isNotEmpty == true
              ? analysisImageUrl
              : argumentImageUrl);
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
        child: _isAnalyzingAlternative
            ? _buildAlternativeLoading(context)
            : _alternativeFailure != null
            ? _buildAlternativeFailure(context, _alternativeFailure!)
            : analysis == null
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
                              imageUrl: imageUrl,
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
                                      color:
                                          (isDark
                                                  ? colors.primary700
                                                  : colors.primary100)
                                              .withValues(alpha: 0.7),
                                      borderRadius: BorderRadius.circular(20.r),
                                    ),
                                    child: Text(
                                      analysis.healthLabel.trim(),
                                      style: AppTextStyles.font12SemiBold
                                          .copyWith(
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
                                      for (
                                        var i = 0;
                                        i < analysis.alternatives.length;
                                        i++
                                      ) ...[
                                        if (i > 0) SizedBox(width: 12.w),
                                        AlternativeMealCard(
                                          alternative: analysis.alternatives[i],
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
                        AppButton(
                          label: strings.saveMeal,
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
                                imageUrl: imageUrl,
                                imageSourceUrl:
                                    analysis.imageSourceUrl.isNotEmpty
                                    ? analysis.imageSourceUrl
                                    : args?.imageSourceUrl,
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

  Widget _buildAlternativeFailure(BuildContext context, AppFailure failure) {
    final colors = context.customAppColors;
    final strings = S.of(context);
    final message =
        failure.customMessage ?? failure.code.localizedMessage(strings);

    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.font14Regular.copyWith(color: colors.muted),
            ),
            SizedBox(height: 12.h),
            TextButton.icon(
              onPressed: _analyzeAlternative,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(strings.retry),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlternativeLoading(BuildContext context) {
    final colors = context.customAppColors;
    final strings = S.of(context);
    final args = widget.args;
    final analysis = args?.analysis;
    if (analysis == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final imageUrl = args?.imageUrl?.trim().isNotEmpty == true
        ? args!.imageUrl
        : analysis.imageUrl;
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
          Text(
            analysis.name,
            style: AppTextStyles.font20Bold.copyWith(color: colors.text),
          ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox.square(
                dimension: 18.r,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: colors.primary700,
                ),
              ),
              SizedBox(width: 10.w),
              Flexible(
                child: Text(
                  strings.analyzingAlternative,
                  style: AppTextStyles.font14Regular.copyWith(
                    color: colors.muted,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
