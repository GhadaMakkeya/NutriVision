import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/localization/language_switcher.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/generated/l10n.dart';

class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({required this.onSkip, super.key});

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(24.w, 8.h, 24.w, 0),
      child: Row(
        children: [
          const LanguageSwitcher(),
          const Spacer(),
          TextButton(
            onPressed: onSkip,
            style: TextButton.styleFrom(
              foregroundColor: context.customAppColors.muted,
              minimumSize: Size(48.w, 36.h),
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              textStyle: AppTextStyles.font14SemiBold,
            ),
            child: Text(S.of(context).skip),
          ),
        ],
      ),
    );
  }
}
