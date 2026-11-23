import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/constants/app_assets.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_state.dart';
import 'package:nutrivision/generated/l10n.dart';

class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final isBusy = state is AuthLoading;
        final isSigningIn =
            state is AuthLoading && state.action == AuthAction.signInWithGoogle;

        return AppButton(
          onPressed: isBusy
              ? null
              : () => context.read<AuthCubit>().signInWithGoogle(),
          isLoading: isSigningIn,
          label: S.of(context).continueWithGoogle,
          svgIcon: SvgPicture.asset(AppAssets.imagesGoogleLogo),
          borderRadius: 12,
          variant: AppButtonVariant.secondary,
          textColor: context.customAppColors.text,
        );
      },
    );
  }
}
