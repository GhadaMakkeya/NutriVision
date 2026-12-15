import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:nutrivision/features/home/presentation/widgets/macro_column.dart';
import 'calorie_ring_indicator.dart';

class MacroDisplayData {
  const MacroDisplayData({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;
}

class TodaysCaloriesCard extends StatelessWidget {
  const TodaysCaloriesCard({
    super.key,
    required this.title,
    required this.caloriesText,
    required this.kcalLabel,
    required this.targetSummaryText,
    required this.progress,
    required this.macros,
    this.leadingGraphic,
    this.onTap,
  });

  final String title;
  final String caloriesText;
  final String kcalLabel;
  final String targetSummaryText;
  final double progress;
  final List<MacroDisplayData> macros;
  final Widget? leadingGraphic;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<CustomAppColors>()!;

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18.r),
        child: Padding(
          padding: EdgeInsets.all(18.r),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: colors.text,
                    size: 22.r,
                  ),
                ],
              ),
              SizedBox(height: 18.h),
              CalorieRingIndicator(
                progress: progress,
                valueText: caloriesText,
                unitText: kcalLabel,
              ),
              SizedBox(height: 14.h),
              Text(
                targetSummaryText,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.muted,
                ),
              ),
              SizedBox(height: 16.h),
              const Divider(height: 1),
              SizedBox(height: 16.h),
              IntrinsicHeight(
                child: Row(
                  children: [
                    for (var i = 0; i < macros.length; i++) ...[
                      Expanded(
                        child: MacroColumn(
                          label: macros[i].label,
                          value: macros[i].value,
                          valueColor: macros[i].valueColor,
                        ),
                      ),
                      if (i < macros.length - 1)
                        VerticalDivider(width: 1, color: colors.divider),
                    ],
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
