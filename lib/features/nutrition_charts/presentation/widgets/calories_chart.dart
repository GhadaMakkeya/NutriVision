import 'package:flutter/material.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import '../../data/models/chart_data.dart';

class CaloriesChart extends StatelessWidget {
  final List<ChartBucket> buckets;

  const CaloriesChart({
    super.key,
    required this.buckets,
  });

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<CustomAppColors>()!;

    final textTheme = Theme.of(context).textTheme;

    final maxCalories = buckets.fold<double>(
      0,
      (max, bucket) =>
          bucket.calories > max ? bucket.calories : max,
    );

    return SizedBox(
      height: 55,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: buckets.map((bucket) {
          final height = maxCalories == 0
              ? 0.0
              : bucket.calories / maxCalories * 28;

          return Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: 5,
                      height: height,
                      decoration: BoxDecoration(
                        color: colors.success,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  bucket.label,
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 9,
                    color: colors.muted,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}