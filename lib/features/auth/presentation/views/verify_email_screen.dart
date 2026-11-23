import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/core/localization/failure_localization.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_state.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_header.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_logo.dart';
import 'package:nutrivision/generated/l10n.dart';

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final user = context.read<AuthCubit>().currentUser;
      if (user != null && !user.emailVerified) {
        context.read<AuthCubit>().verifyEmail();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (previous, current) => switch (current) {
        AuthFailure(action: AuthAction.login) => true,
        AuthFailure(
          action: AuthAction.verifyEmail ||
              AuthAction.reloadUser ||
              AuthAction.logout,
        ) =>
          true,
        AuthSuccess(action: AuthAction.register) => true,
        AuthSuccess(action: AuthAction.verifyEmail || AuthAction.reloadUser) =>
          true,
        _ => false,
      },
      listener: (context, state) {
        switch (state) {
          case AuthFailure(action: AuthAction.login, :final failure):
            if (failure.code == FailureCode.emailNotVerified) {
              context.read<AuthCubit>().verifyEmail();
            }
          case AuthFailure(:final failure):
            AppSnackBar.showError(
              context,
              failure.code.localizedMessage(S.of(context)),
            );
          case AuthSuccess(action: AuthAction.register):
            context.read<AuthCubit>().verifyEmail();
          case AuthSuccess(action: AuthAction.verifyEmail):
            AppSnackBar.showInfo(context, S.of(context).verificationEmailSent);
          case AuthSuccess(action: AuthAction.reloadUser):
            final isVerified =
                context.read<AuthCubit>().currentUser?.emailVerified ?? false;
            if (isVerified) {
              AppSnackBar.showSuccess(context, S.of(context).yourEmailVerified);
            } else {
              AppSnackBar.showInfo(context, S.of(context).emailNotVerifiedYet);
            }
          default:
            break;
        }
      },
      builder: (context, state) {
        final strings = S.of(context);
        final user = context.read<AuthCubit>().currentUser;
        final isLoading = state is AuthLoading;
        final isChecking =
            state is AuthLoading && state.action == AuthAction.reloadUser;
        final isResending =
            state is AuthLoading && state.action == AuthAction.verifyEmail;
        final isVerified = user?.emailVerified ?? false;

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 28.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 16.h),
                    const AuthLogo(),
                    SizedBox(height: 16.h),
                    AuthHeader(
                      title: strings.verifyEmailTitle,
                      subTitle: strings.verifyEmailSubtitle,
                    ),
                    SizedBox(height: 24.h),
                    Card(
                      child: Padding(
                        padding: EdgeInsets.all(24.r),
                        child: Text(
                          user?.email ?? strings.emailUnavailable,
                          style: AppTextStyles.font14SemiBold,
                          textDirection: user?.email == null
                              ? null
                              : TextDirection.ltr,
                        ),
                      ),
                    ),
                    SizedBox(height: 18.h),
                    AppButton(
                      onPressed: isLoading
                          ? null
                          : () => context.read<AuthCubit>().reloadUser(),
                      isLoading: isChecking,
                      label: strings.verifiedEmailAction,
                    ),
                    SizedBox(height: 12.h),
                    AppButton(
                      onPressed: isLoading || isVerified
                          ? null
                          : () => context.read<AuthCubit>().verifyEmail(),
                      isLoading: isResending,
                      variant: AppButtonVariant.secondary,
                      label: isVerified
                          ? strings.emailVerified
                          : strings.resendVerificationLink,
                    ),
                    TextButton.icon(
                      onPressed: isLoading
                          ? null
                          : () => context.read<AuthCubit>().logout(),
                      icon: const Icon(Icons.logout),
                      label: Text(strings.useAnotherAccount),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
