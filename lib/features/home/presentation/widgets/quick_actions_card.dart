import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';

class QuickActionCard extends StatelessWidget {
  const QuickActionCard({
    super.key,
    required this.label,
    required this.icon,
    this.height = 112,
    this.iconSize = 22,
    this.iconColor,
    this.iconBackgroundColor,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final double height;
  final double iconSize;
  final Color? iconColor;
  final Color? iconBackgroundColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<CustomAppColors>()!;
    final isDark = theme.brightness == Brightness.dark;

    final resolvedIconColor =
        iconColor ?? (isDark ? colors.success : colors.primary700);
    final resolvedBgColor =
        iconBackgroundColor ??
        (isDark ? const Color(0xFF23402C) : colors.primary100);

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18.r),
        child: SizedBox(
          height: height.h,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 14.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 44.r,
                  height: 44.r,
                  decoration: BoxDecoration(
                    color: resolvedBgColor,
                    borderRadius: BorderRadius.circular(13.r),
                  ),
                  child: Icon(icon, color: resolvedIconColor, size: iconSize),
                ),
                SizedBox(height: 10.h),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colors.text,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
