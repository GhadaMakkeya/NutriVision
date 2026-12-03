import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/generated/l10n.dart';
import '../../data/models/meal_analysis.dart';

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
    required this.macros,
    this.useTintedSurface = false,
    super.key,
  });

  final Macros macros;
  final bool useTintedSurface;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isDark = context.isDarkMode;
    final strings = S.of(context);
    final cardColor = useTintedSurface
        ? (isDark
            ? colors.surface
            : colors.secondary100.withValues(alpha: 0.6))
        : null;

    return Row(
      children: [
        Expanded(
          child: _MacroCard(
            value: strings.gramsWithUnit(formatNutritionValue(macros.proteinG)),
            label: strings.proteinLabel,
            cardColor: cardColor,
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: _MacroCard(
            value: strings.gramsWithUnit(formatNutritionValue(macros.carbsG)),
            label: strings.carbsLabel,
            cardColor: cardColor,
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: _MacroCard(
            value: strings.gramsWithUnit(formatNutritionValue(macros.fatG)),
            label: strings.fatLabel,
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
    this.cardColor,
  });

  final String value;
  final String label;
  final Color? cardColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;

    return Card(
      color: cardColor,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: colors.border),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 14.h),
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
      ),
    );
  }
}
