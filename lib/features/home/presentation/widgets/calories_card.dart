import 'package:flutter/material.dart';
import 'package:nutrivision/features/home/presentation/widgets/calories_progress.dart';
import 'package:nutrivision/features/home/presentation/widgets/nutrition_item.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

class CaloriesCard extends StatelessWidget {
  const CaloriesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.isDarkMode ? colors.surface : colors.primary900,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.divider),
      ),

      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Today's Calories",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: context.isDarkMode ? colors.text : Colors.white,
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: context.isDarkMode ? colors.text : Colors.white,
              ),
            ],
          ),

          const SizedBox(height: 20),

          const Center(child: CaloriesProgress()),

          const SizedBox(height: 20),

          Divider(
            color: context.isDarkMode
                ? colors.divider
                : Colors.white.withValues(alpha: 0.18),
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              NutritionItem(title: 'Protein', value: '52g'),

              _divider(context),

              NutritionItem(title: 'Carbs', value: '180g'),

              _divider(context),

              NutritionItem(title: 'Fat', value: '45g'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _divider(BuildContext context) {
    final colors = context.customAppColors;
    return Container(
      height: 35,
      width: 1,
      color: context.isDarkMode
          ? colors.divider
          : Colors.white.withValues(alpha: 0.18),
    );
  }
}
