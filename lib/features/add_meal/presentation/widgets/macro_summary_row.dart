import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import '../../domain/entities/nutrition_analysis.dart';

/// Formats numeric nutrition values cleanly without unnecessary trailing `.0`.
String formatNutritionValue(num value) {
  if (value % 1 == 0) {
    return value.toInt().toString();
  }
  return value.toStringAsFixed(1);
}

/// Three compact cards displaying Protein, Carbs, and Fat in grams.
class MacroSummaryRow extends StatelessWidget {
  const MacroSummaryRow({
    required this.totals,
    this.useTintedSurface = false,
    super.key,
  });

  final NutritionTotals totals;
  final bool useTintedSurface;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isDark = context.isDarkMode;
    final cardColor = useTintedSurface
        ? (isDark
            ? colors.surface
            : colors.secondary100.withValues(alpha: 0.6))
        : colors.surface;

    return Row(
      children: [
        Expanded(
          child: _MacroCard(
            value: '${formatNutritionValue(totals.proteinG)}g',
            label: 'Protein',
            cardColor: cardColor,
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: _MacroCard(
            value: '${formatNutritionValue(totals.carbsG)}g',
            label: 'Carbs',
            cardColor: cardColor,
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: _MacroCard(
            value: '${formatNutritionValue(totals.fatG)}g',
            label: 'Fat',
            cardColor: cardColor,
          ),
        ),
      ],
    );
  }
}

class _MacroCard extends StatelessWidget {
  const _MacroCard({
    required this.value,
    required this.label,
    required this.cardColor,
  });

  final String value;
  final String label;
  final Color cardColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14.r),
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
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.font18Bold.copyWith(
              color: colors.text,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.font12Regular.copyWith(
              color: colors.muted,
            ),
          ),
        ],
      ),
    );
  }
}
