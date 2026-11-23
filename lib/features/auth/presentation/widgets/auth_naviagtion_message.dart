import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

class AuthNaviagationMessage extends StatelessWidget {
  final String message;
  final String actionText;
  final VoidCallback? onActionPressed;
  const AuthNaviagationMessage({
    super.key, required this.message, required this.actionText, this.onActionPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4.w,
      children: [
        Text(
          message,
          style: AppTextStyles.font14Regular.copyWith(
            color: context.customAppColors.muted,
          ),
        ),
        GestureDetector(
          onTap: onActionPressed,
          child: Text(
            actionText,
            style: AppTextStyles.font14SemiBold.copyWith(
              decoration: TextDecoration.underline,
              decorationColor: context.customAppColors.primary700,
              decorationThickness: 1.5,
              color: context.customAppColors.primary700,
            ),
          ),
        ),
      ],
    );
  }
}
