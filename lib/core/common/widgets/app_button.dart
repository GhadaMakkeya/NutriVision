import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import '../../theme/app_texts/app_text_styles.dart';

enum AppButtonVariant { primary, secondary }

class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.svgIcon,
    this.backgroundColor,
    this.textColor,
    this.isLoading = false,
    this.width = double.infinity,
    this.height = 50,
    this.borderRadius = 24,
    super.key,
  }) : assert(icon == null || svgIcon == null);

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;
  final Widget? svgIcon;
  final Color? backgroundColor;
  final Color? textColor;
  final bool isLoading;
  final double width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isPrimary = variant == AppButtonVariant.primary;
    final responsiveBorderRadius = BorderRadius.circular(borderRadius.r);
    final foregroundColor = isPrimary
        ? (isDark ? colors.background : colors.text)
        : (isDark ? colors.primary100 : colors.primary700);

    final effectiveBackgroundColor =
        backgroundColor ?? (isPrimary ? colors.primary500 : colors.surface);

    return SizedBox(
      width: width,
      height: height.h,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: effectiveBackgroundColor,
          disabledBackgroundColor: isPrimary
              ? effectiveBackgroundColor.withValues(alpha: 0.55)
              : colors.surface,
          foregroundColor: foregroundColor,
          side: isPrimary ? BorderSide.none : BorderSide(color: colors.border),
          shape: RoundedRectangleBorder(borderRadius: responsiveBorderRadius),
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          alignment: Alignment.center,
          textStyle: AppTextStyles.font14SemiBold.copyWith(fontSize: 15.sp),
          elevation: 0,
        ),
        child: isLoading
            ? SizedBox.square(
                dimension: 20.r,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: foregroundColor,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null || svgIcon != null) ...[
                    if (icon != null)
                      Icon(icon, size: 18.r)
                    else
                      SizedBox.square(dimension: 18.r, child: svgIcon),
                    SizedBox(width: 8.w),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: textColor ?? foregroundColor),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
