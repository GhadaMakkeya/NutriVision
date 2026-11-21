import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

class ForgetPasswordButton extends StatelessWidget {
  final VoidCallback? onPressed;
  const ForgetPasswordButton({
    super.key, this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: EdgeInsets.only(top: 7.h),
        child: Text(
          textAlign: TextAlign.right,
          'Forgot Password?',
          style: AppTextStyles.font14Regular.copyWith(
            color: context.customAppColors.primary700,
          ),
        ),
      ),
    );
  }
}