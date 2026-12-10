import 'package:flutter/material.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';

class PeriodSelector extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const PeriodSelector({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });

  static const periods = ['Week', 'Month'];

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<CustomAppColors>()!;

    final textTheme = Theme.of(context).textTheme;

    return Container(
      height: 38,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: List.generate(periods.length, (index) {
          final selected = selectedIndex == index;

          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected
                      ? colors.background
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Text(
                  periods[index],
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 11,
                    fontWeight: selected
                        ? FontWeight.w600
                        : FontWeight.normal,
                    color: colors.text,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}