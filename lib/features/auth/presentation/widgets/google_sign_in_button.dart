import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/constants/app_assets.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppButton(
      onPressed: () {
        // Handle Google login action
      },
      label: 'Continue with Google',
      svgIcon: SvgPicture.asset(AppAssets.imagesGoogleLogo),
      borderRadius: 12,
      variant: AppButtonVariant.secondary,
      textColor: context.customAppColors.text,
    );
  }
}