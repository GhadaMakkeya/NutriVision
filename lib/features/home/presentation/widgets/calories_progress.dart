import 'dart:math';
import 'package:flutter/material.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

class CaloriesProgress extends StatelessWidget {
  const CaloriesProgress({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    double consumedCalories = 1420;
    double totalCalories = 2000;

    double progress = consumedCalories / totalCalories;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 130,
          height: 130,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Transform.rotate(
                angle: -pi / 2,
                child: SizedBox(
                  width: 130,
                  height: 130,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 11,
                    strokeCap: StrokeCap.round,
                    backgroundColor: colors.divider,
                    valueColor: AlwaysStoppedAnimation(colors.primary300),
                  ),
                ),
              ),

              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '1,420',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: context.isDarkMode ? colors.text : Colors.white,
                    ),
                  ),
                  Text(
                    'kcal',
                    style: TextStyle(
                      fontSize: 12,
                      color: context.isDarkMode
                          ? colors.muted
                          : colors.primary100,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        Text(
          'of 2,000 kcal',
          style: TextStyle(
            fontSize: 12,
            color: context.isDarkMode ? colors.muted : colors.primary100,
          ),
        ),
      ],
    );
  }
}
