import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nutrivision/core/constants/app_assets.dart';
import 'package:nutrivision/core/localization/language_switcher.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/generated/l10n.dart';

class AuthLogo extends StatelessWidget {
  const AuthLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: double.infinity,
          child: Align(
            alignment: AlignmentDirectional.centerEnd,
            child: const LanguageSwitcher(),
          ),
        ),
        SvgPicture.asset(
          isDark ? AppAssets.imagesLeafLogoDark : AppAssets.imagesLeafLogo,
          fit: BoxFit.cover,
        ),
        SizedBox(height: 13.h),
        Text(S.of(context).appName, style: AppTextStyles.font24Bold),
      ],
    );
  }
}
