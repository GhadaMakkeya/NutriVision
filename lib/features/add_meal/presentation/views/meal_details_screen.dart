import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import '../models/meal_result_args.dart';
import '../widgets/macro_summary_row.dart';
import '../widgets/meal_analysis_image.dart';

class MealDetailsScreen extends StatefulWidget {
  const MealDetailsScreen({
    this.args,
    super.key,
  });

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
    final analysis = widget.args?.analysis;
    final imagePath = widget.args?.imagePath;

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
          'Meal Details',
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
                    'No meal details available.',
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
                              height: 195,
                              borderRadius: 16,
                            ),
                            SizedBox(height: 18.h),
                            Text(
                              analysis.name,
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
                              'Detailed Nutrition',
                              style: AppTextStyles.font16SemiBold.copyWith(
                                color: colors.text,
                              ),
                            ),
                            SizedBox(height: 10.h),
                            _DetailedNutritionCard(
                              items: [
                                (
                                  label: 'Protein',
                                  grams: analysis.macros.proteinG,
                                  percent: analysis.macrosPercent.protein,
                                  color: colors.protein,
                                  icon: Icons.adjust_rounded,
                                ),
                                (
                                  label: 'Carbs',
                                  grams: analysis.macros.carbsG,
                                  percent: analysis.macrosPercent.carbs,
                                  color: colors.carbs,
                                  icon: Icons.adjust_rounded,
                                ),
                                (
                                  label: 'Fat',
                                  grams: analysis.macros.fatG,
                                  percent: analysis.macrosPercent.fat,
                                  color: colors.fat,
                                  icon: Icons.adjust_rounded,
                                ),
                              ],
                            ),
                            SizedBox(height: 22.h),
                            Text(
                              'Notes',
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
                              style: AppTextStyles.font14Regular.copyWith(
                                color: colors.text,
                                letterSpacing: 0,
                              ),
                              decoration: InputDecoration(
                                hintText: 'Add a note (optional)...',
                                hintStyle: AppTextStyles.font14Regular.copyWith(
                                  color: colors.muted,
                                  letterSpacing: 0,
                                ),
                                filled: true,
                                fillColor: colors.surface,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 14.h,
                                ),
                                border: _noteBorder(colors.border),
                                enabledBorder: _noteBorder(colors.border),
                                focusedBorder: _noteBorder(
                                  colors.primary600,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 24.h),
                        IgnorePointer(
                          child: AppButton(
                            label: 'Save Changes',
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

  OutlineInputBorder _noteBorder(Color color, {double width = 1}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: color, width: width),
      );
}

class _DetailedNutritionCard extends StatelessWidget {
  const _DetailedNutritionCard({required this.items});

  final List<
      ({
        String label,
        num grams,
        num percent,
        Color color,
        IconData icon,
      })> items;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: colors.surface,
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
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) Divider(height: 1, thickness: 1, color: colors.divider),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Icon(
                        items[i].icon,
                        size: 18.r,
                        color: items[i].color,
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Text(
                          items[i].label,
                          style: AppTextStyles.font14Medium.copyWith(
                            color: colors.text,
                          ),
                        ),
                      ),
                      Text(
                        '${formatNutritionValue(items[i].grams)}g'
                        ' (${formatNutritionValue(items[i].percent)}%)',
                        style: AppTextStyles.font14SemiBold.copyWith(
                          color: colors.text,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6.r),
                    child: LinearProgressIndicator(
                      value: (items[i].percent / 100).clamp(0.0, 1.0),
                      minHeight: 6.h,
                      backgroundColor: colors.divider,
                      valueColor: AlwaysStoppedAnimation<Color>(items[i].color),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
