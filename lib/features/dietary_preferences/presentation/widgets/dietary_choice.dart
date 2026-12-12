import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nutrivision/core/constants/app_assets.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

class DietaryChoice extends StatelessWidget {
  const DietaryChoice({
    super.key,
    required this.label,
    required this.icon,
    this.iconAsset,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final String? iconAsset;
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
      borderRadius: BorderRadius.circular(18.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(
              color: selected ? selectedAccent : colors.divider,
            ),
          ),
          child: Row(
            children: [
              if (iconAsset case final assetPath?)
                SvgPicture.asset(
                  assetPath,
                  width: 23.r,
                  height: 23.r,
                  colorFilter: ColorFilter.mode(
                    selected ? selectedAccent : colors.primary700,
                    BlendMode.srcIn,
                  ),
                )
              else
                Icon(
                  icon,
                  color: selected ? selectedAccent : colors.muted,
                  size: 23.r,
                ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.font14Medium.copyWith(
                    color: colors.text,
                  ),
                ),
              ),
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
