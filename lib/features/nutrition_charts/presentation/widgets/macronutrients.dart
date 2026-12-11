import 'package:flutter/material.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import '../../data/models/chart_data.dart';
import 'macronutrients_painter.dart';
import 'package:nutrivision/generated/l10n.dart';

class Macronutrients extends StatelessWidget {
  final ChartData data;

  const Macronutrients({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<CustomAppColors>()!;

    final textTheme = Theme.of(context).textTheme;
    final l10n = S.of(context);

    final nutrients = [
      NutrientData(
        name: l10n.protein,
        percentage: data.proteinPercent,
        color: colors.protein,
      ),
      NutrientData(
        name: l10n.carbs,
        percentage: data.carbsPercent,
        color: colors.carbs,
      ),
      NutrientData(
        name: l10n.fat,
        percentage: data.fatPercent,
        color: colors.fat,
      ),
    ];

    return Row(
      children: [
        SizedBox(
          width: 90,
          height: 90,
          child: CustomPaint(
            painter: MacronutrientsPainter(
              proteinPercent: data.proteinPercent,
              carbsPercent: data.carbsPercent,
              fatPercent: data.fatPercent,
              proteinColor: colors.protein,
              carbsColor: colors.carbs,
              fatColor: colors.fat,
              backgroundColor: colors.divider,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            children: nutrients.map((nutrient) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: nutrient.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        nutrient.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.muted,
                        ),
                      ),
                    ),
                    Text(
                      '${nutrient.percentage.round()}%',
                      style: textTheme.bodySmall?.copyWith(color: colors.text),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
