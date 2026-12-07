import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/generated/l10n.dart';
import 'macro_summary_row.dart';

typedef DetailedNutritionItem = ({
  String label,
  num grams,
  num percent,
  Color color,
  IconData icon,
});

/// Displays macronutrient gram amounts and percentage progress bars.
class DetailedNutritionCard extends StatelessWidget {
  const DetailedNutritionCard({required this.items, super.key});

  final List<DetailedNutritionItem> items;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final strings = S.of(context);

    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: colors.border),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
        child: Column(
          children: [
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) const Divider(height: 1),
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
                          strings.gramsWithPercent(
                            formatNutritionValue(items[i].grams),
                            formatNutritionValue(items[i].percent),
                          ),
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
                        valueColor:
                            AlwaysStoppedAnimation<Color>(items[i].color),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
