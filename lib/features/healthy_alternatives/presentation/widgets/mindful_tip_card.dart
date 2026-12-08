import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

class MindfulTipCard extends StatelessWidget {
  const MindfulTipCard({super.key, required this.title, required this.tip});

  final String title;
  final String tip;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    return Container(
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: colors.primary100,
        borderRadius: BorderRadius.circular(22.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(9.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.primary500,
            ),
            child: Icon(Icons.eco_outlined, color: colors.surface, size: 23.r),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.font16Bold.copyWith(color: colors.text),
                ),
                SizedBox(height: 4.h),
                Text(
                  tip,
                  style: AppTextStyles.font14Regular.copyWith(
                    color: colors.text,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
