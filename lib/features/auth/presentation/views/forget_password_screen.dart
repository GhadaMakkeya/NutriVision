import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/common/widgets/app_text_form_field.dart';
import 'package:nutrivision/core/localization/failure_localization.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/core/utils/app_validator.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_state.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_header.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_logo.dart';
import 'package:nutrivision/generated/l10n.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void submit() {
    if (!formKey.currentState!.validate()) return;

    context.read<AuthCubit>().sendResetPassword(email: emailController.text);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (previous, current) => switch (current) {
        AuthFailure(action: AuthAction.sendResetPassword) => true,
        AuthSuccess(action: AuthAction.sendResetPassword) => true,
        _ => false,
      },
      listener: (context, state) {
        switch (state) {
          case AuthFailure(:final failure):
            AppSnackBar.showError(
              context,
              failure.code.localizedMessage(S.of(context)),
            );
          case AuthSuccess(action: AuthAction.sendResetPassword):
            emailController.clear();
            AppSnackBar.showSuccess(context, S.of(context).resetLinkSent);
          default:
            break;
        }
      },
      builder: (context, state) {
        final strings = S.of(context);
        final isLoading = state is AuthLoading;
        final isSending =
            state is AuthLoading &&
            state.action == AuthAction.sendResetPassword;

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 28.w),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 16.h),
                      const AuthLogo(),
                      SizedBox(height: 16.h),
                      AuthHeader(
                        title: strings.forgotPasswordTitle,
                        subTitle: strings.forgotPasswordSubtitle,
                      ),
                      SizedBox(height: 24.h),
                      AppTextFormField(
                        label: strings.emailAddress,
                        hintText: strings.emailHint,
                        controller: emailController,
                        enabled: !isLoading,
                        keyboardType: TextInputType.emailAddress,
                        textDirection: TextDirection.ltr,
                        validator: (value) => AppValidator.validate(
                          value: value ?? '',
                          type: ValidationType.email,
                          strings: strings,
                        ),
                        textInputAction: TextInputAction.done,
                        prefixIcon: Icons.email_outlined,
                      ),
                      SizedBox(height: 18.h),
                      AppButton(
                        onPressed: isLoading ? null : submit,
                        isLoading: isSending,
                        label: strings.sendResetLink,
                      ),
                      SizedBox(height: 24.h),
                      GestureDetector(
                        onTap: isLoading ? null : () => context.pop(),
                        child: Text(
                          textAlign: TextAlign.center,
                          strings.backToLogin,
                          style: AppTextStyles.font14SemiBold.copyWith(
                            color: context.customAppColors.primary700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
