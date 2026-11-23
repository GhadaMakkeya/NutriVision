import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/generated/l10n.dart';

class AuthDivider extends StatelessWidget {
  const AuthDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(color: context.customAppColors.divider, thickness: 1),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: Text(
            S.of(context).or,
            style: AppTextStyles.font14Regular.copyWith(
              color: context.customAppColors.muted,
            ),
          ),
        ),
        Expanded(
          child: Divider(color: context.customAppColors.divider, thickness: 1),
        ),
      ],
    );
  }
}
