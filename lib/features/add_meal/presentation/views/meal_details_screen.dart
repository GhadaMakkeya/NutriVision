import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/generated/l10n.dart';
import '../models/meal_result_args.dart';
import '../widgets/detailed_nutrition_card.dart';
import '../widgets/macro_summary_row.dart';
import '../widgets/meal_analysis_image.dart';

class MealDetailsScreen extends StatefulWidget {
  const MealDetailsScreen({this.args, super.key});

  final MealResultArgs? args;

  @override
  State<MealDetailsScreen> createState() => _MealDetailsScreenState();
}

class _MealDetailsScreenState extends State<MealDetailsScreen> {
  late final TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _notesController = TextEditingController();
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isDark = context.isDarkMode;
    final strings = S.of(context);
    final analysis = widget.args?.analysis;
    final isAlternative = widget.args?.isAlternative ?? false;
    final imagePath = isAlternative ? null : widget.args?.imagePath;
    final argumentImageUrl = widget.args?.imageUrl?.trim();
    final analysisImageUrl = analysis?.imageUrl.trim();
    final imageUrl = isAlternative
        ? (argumentImageUrl?.isNotEmpty == true
              ? argumentImageUrl
              : analysisImageUrl)
        : (analysisImageUrl?.isNotEmpty == true
              ? analysisImageUrl
              : argumentImageUrl);
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(
          strings.mealDetailsTitle,
          style: AppTextStyles.font18SemiBold.copyWith(
            color: isDark ? colors.primary300 : colors.primary800,
          ),
        ),
      ),
      body: SafeArea(
        child: analysis == null
            ? Center(
                child: Padding(
                  padding: EdgeInsets.all(24.r),
                  child: Text(
                    strings.noMealDetails,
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
                              height: 195,
                              borderRadius: 16,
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
                            SizedBox(height: 14.h),
                            MacroSummaryRow(
                              macros: analysis.macros,
                              useTintedSurface: true,
                            ),
                            SizedBox(height: 22.h),
                            Text(
                              strings.detailedNutritionTitle,
                              style: AppTextStyles.font16SemiBold.copyWith(
                                color: colors.text,
                              ),
                            ),
                            SizedBox(height: 10.h),
                            DetailedNutritionCard(
                              items: [
                                (
                                  label: strings.proteinLabel,
                                  grams: analysis.macros.proteinG,
                                  percent: analysis.macrosPercent.protein,
                                  color: colors.protein,
                                  icon: Icons.adjust_rounded,
                                ),
                                (
                                  label: strings.carbsLabel,
                                  grams: analysis.macros.carbsG,
                                  percent: analysis.macrosPercent.carbs,
                                  color: colors.carbs,
                                  icon: Icons.adjust_rounded,
                                ),
                                (
                                  label: strings.fatLabel,
                                  grams: analysis.macros.fatG,
                                  percent: analysis.macrosPercent.fat,
                                  color: colors.fat,
                                  icon: Icons.adjust_rounded,
                                ),
                              ],
                            ),
                            SizedBox(height: 22.h),
                            Text(
                              strings.notesLabel,
                              style: AppTextStyles.font16SemiBold.copyWith(
                                color: colors.text,
                              ),
                            ),
                            SizedBox(height: 10.h),
                            TextField(
                              controller: _notesController,
                              minLines: 3,
                              maxLines: 5,
                              keyboardType: TextInputType.multiline,
                              textInputAction: TextInputAction.newline,
                              decoration: InputDecoration(
                                hintText: strings.notesHint,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 24.h),
                        IgnorePointer(
                          child: AppButton(
                            label: strings.saveChanges,
                            backgroundColor: isDark
                                ? colors.primary700
                                : colors.primary800,
                            textColor: isDark ? colors.text : colors.surface,
                            borderRadius: 28,
                            height: 52,
                            onPressed: () {},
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
