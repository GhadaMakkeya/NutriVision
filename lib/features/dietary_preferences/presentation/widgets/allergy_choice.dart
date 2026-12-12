import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nutrivision/core/constants/app_assets.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

class AllergyChoice extends StatelessWidget {
  const AllergyChoice({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isDarkMode = context.isDarkMode;
    final selectedBackground = isDarkMode
        ? colors.primary800
        : colors.primary100;
    final selectedAccent = isDarkMode ? colors.primary300 : colors.primary700;
    return Material(
      color: selected ? selectedBackground : colors.surface,
      borderRadius: BorderRadius.circular(24.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: selected ? selectedAccent : colors.divider,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: AppTextStyles.font14Regular.copyWith(color: colors.text),
              ),
              SizedBox(width: 9.w),
              SvgPicture.asset(
                selected
                    ? AppAssets.imagesFirstTimeSetupIndicatorSelected
                    : AppAssets.imagesFirstTimeSetupIndicatorUnselected,
                width: 18.r,
                height: 18.r,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
