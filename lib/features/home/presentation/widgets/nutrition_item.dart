import 'package:flutter/material.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

class NutritionItem extends StatelessWidget {
  final String title;
  final String value;

  const NutritionItem({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;

    return Expanded(
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 11,
              color: context.isDarkMode ? colors.muted : colors.primary100,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: context.isDarkMode ? colors.text : Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
