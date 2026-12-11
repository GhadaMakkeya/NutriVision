
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';

class MacroColumn extends StatelessWidget {
  const MacroColumn({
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
