import 'package:flutter/material.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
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
    final isDark = theme.brightness == Brightness.dark;
    final softCircleBg =
        isDark ? const Color(0xFF23402C) : colors.primary100;

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: colors.text,
                    size: 22,
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  leadingGraphic ??
                      Container(
                        width: 86,
                        height: 86,
                        decoration: BoxDecoration(
                          color: softCircleBg,
                          shape: BoxShape.circle,
                        ),
                      ),
                  CalorieRingIndicator(
                    progress: progress,
                    valueText: caloriesText,
                    unitText: kcalLabel,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                targetSummaryText,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.muted,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 16),
              const Divider(height: 1),
              const SizedBox(height: 16),
              IntrinsicHeight(
                child: Row(
                  children: [
                    for (var i = 0; i < macros.length; i++) ...[
                      Expanded(
                        child: _MacroColumn(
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

class _MacroColumn extends StatelessWidget {
  const _MacroColumn({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<CustomAppColors>()!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(color: colors.muted),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: valueColor ?? colors.text,
          ),
        ),
      ],
    );
  }
}