import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/common/widgets/app_password_field.dart';
import 'package:nutrivision/core/common/widgets/app_text_form_field.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/core/utils/app_validator.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_state.dart';
import 'package:nutrivision/features/auth/presentation/utils/auth_failure_message.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_divider.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_header.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_logo.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_naviagtion_message.dart';
import 'package:nutrivision/features/auth/presentation/widgets/forget_password_button.dart';
import 'package:nutrivision/features/auth/presentation/widgets/google_sign_in_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    context.read<AuthCubit>().login(
          email: _emailController.text,
          password: _passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (previous, current) => switch (current) {
        AuthFailure(action: AuthAction.login || AuthAction.signInWithGoogle) =>
          true,
        AuthSuccess(action: AuthAction.login || AuthAction.signInWithGoogle) =>
          true,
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
            AppSnackBar.showSuccess(context, 'Signed in successfully.');
          default:
            break;
        }
      },
      builder: (context, state) {
        final isBusy = state is AuthLoading;
        final isLoggingIn =
            state is AuthLoading && state.action == AuthAction.login;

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
                        title: 'Welcome Back',
                        subTitle: 'Log in to continue your healthy journey',
                      ),
                      SizedBox(height: 25.h),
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
                        textInputAction: TextInputAction.next,
                        prefixIcon: Icons.email_outlined,
                      ),
                      SizedBox(height: 16.h),
                      AppPasswordField(
                        label: 'Password',
                        hintText: 'enter password',
                        controller: _passwordController,
                        enabled: !isBusy,
                        validator: (value) => AppValidator.validate(
                          min: 7,
                          max: 20,
                          value: value!,
                          type: ValidationType.password,
                        ),
                        textInputAction: TextInputAction.done,
                      ),
                      ForgetPasswordButton(
                        onPressed: isBusy
                            ? null
                            : () => context.push(Routes.forgetPasswordScreen),
                      ),
                      SizedBox(height: 24.25.h),
                      AppButton(
                        onPressed: isBusy ? null : _submit,
                        isLoading: isLoggingIn,
                        label: 'Log In',
                      ),
                      SizedBox(height: 16.h),
                      const AuthDivider(),
                      SizedBox(height: 16.h),
                      const GoogleSignInButton(),
                      SizedBox(height: 27.h),
                      AuthNaviagationMessage(
                        message: "Don't have an account?",
                        actionText: 'Sign Up',
                        onActionPressed: isBusy
                            ? null
                            : () => context.go(Routes.signupScreen),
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
