import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/common/widgets/app_text_form_field.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/core/utils/app_validator.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_state.dart';
import 'package:nutrivision/features/auth/presentation/utils/auth_failure_message.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_header.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_logo.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    context.read<AuthCubit>().sendResetPassword(
          email: _emailController.text,
        );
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
              AuthFailureMessage.from(failure),
            );
          case AuthSuccess():
            AppSnackBar.showSuccess(
              context,
              'If this email is registered, a reset link has been sent.',
            );
          default:
            break;
        }
      },
      builder: (context, state) {
        final isBusy = state is AuthLoading;
        final isSending = state is AuthLoading &&
            state.action == AuthAction.sendResetPassword;

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 28.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 16.h),
                      const AuthLogo(),
                      SizedBox(height: 16.h),
                      const AuthHeader(
                        title: 'Forgot password?',
                        subTitle:
                            'Enter the email linked to your account. We’ll send you a link to reset your password.',
                      ),
                      SizedBox(height: 24.h),
                      AppTextFormField(
                        label: 'Email Address',
                        hintText: 'you@example.com',
                        controller: _emailController,
                        enabled: !isBusy,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) => AppValidator.validate(
                          value: value!,
                          type: ValidationType.email,
                        ),
                        textInputAction: TextInputAction.done,
                        prefixIcon: Icons.email_outlined,
                      ),
                      SizedBox(height: 18.h),
                      AppButton(
                        onPressed: isBusy ? null : _submit,
                        isLoading: isSending,
                        label: 'Send reset link',
                      ),
                      SizedBox(height: 24.h),
                      GestureDetector(
                        onTap: isBusy ? null : () => context.pop(),
                        child: Text(
                          textAlign: TextAlign.center,
                          'Back to log in',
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
