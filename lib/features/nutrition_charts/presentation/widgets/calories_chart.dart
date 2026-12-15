import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import '../../data/models/chart_data.dart';
import 'package:nutrivision/generated/l10n.dart';

class CaloriesChart extends StatelessWidget {
  final List<ChartBucket> buckets;

  const CaloriesChart({super.key, required this.buckets});

  String _localizedLabel(String label, S l10n) {
    return switch (label) {
      'Mon' => l10n.chartMondayShort,
      'Tue' => l10n.chartTuesdayShort,
      'Wed' => l10n.chartWednesdayShort,
      'Thu' => l10n.chartThursdayShort,
      'Fri' => l10n.chartFridayShort,
      'Sat' => l10n.chartSaturdayShort,
      'Sun' => l10n.chartSundayShort,
      'W1' => l10n.chartWeekOne,
      'W2' => l10n.chartWeekTwo,
      'W3' => l10n.chartWeekThree,
      'W4' => l10n.chartWeekFour,
      'W5' => l10n.chartWeekFive,
      _ => label,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<CustomAppColors>()!;

    final textTheme = Theme.of(context).textTheme;
    final l10n = S.of(context);

    final maxCalories = buckets.fold<double>(
      0,
      (max, bucket) => bucket.calories > max ? bucket.calories : max,
    );

    return SizedBox(
      height: 55.h,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: buckets.map((bucket) {
          final height = maxCalories == 0
              ? 0.0
              : bucket.calories / maxCalories * 28.h;

          return Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: 5.w,
                      height: height,
                      decoration: BoxDecoration(
                        color: colors.success,
                        borderRadius: BorderRadius.circular(5.r),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  _localizedLabel(bucket.label, l10n),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(color: colors.muted),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
