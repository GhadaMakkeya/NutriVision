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
import 'package:nutrivision/features/auth/presentation/widgets/google_sign_in_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    context.read<AuthCubit>().register(
          displayName: _nameController.text,
          email: _emailController.text,
          password: _passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (previous, current) => switch (current) {
        AuthFailure(
          action: AuthAction.register || AuthAction.signInWithGoogle,
        ) => true,
        AuthSuccess(
          action: AuthAction.register || AuthAction.signInWithGoogle,
        ) => true,
        _ => false,
      },
      listener: (context, state) {
        switch (state) {
          case AuthFailure(:final failure):
            AppSnackBar.showError(
              context,
              AuthFailureMessage.from(failure),
            );
          case AuthSuccess(action: AuthAction.register):
            context.go(Routes.verifyEmailScreen);
          case AuthSuccess(action: AuthAction.signInWithGoogle):
            AppSnackBar.showSuccess(context, 'Signed in successfully.');
          default:
            break;
        }
      },
      builder: (context, state) {
        final isBusy = state is AuthLoading;
        final isRegistering =
            state is AuthLoading && state.action == AuthAction.register;

        return Scaffold(
          appBar: AppBar(),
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
                        title: 'Create Account',
                        subTitle: 'Start your journey to a healthier you',
                      ),
                      SizedBox(height: 25.h),
                      AppTextFormField(
                        label: 'Full Name',
                        hintText: 'Enter your name',
                        controller: _nameController,
                        enabled: !isBusy,
                        keyboardType: TextInputType.name,
                        validator: (value) => AppValidator.validate(
                          value: value!,
                          type: ValidationType.fullname,
                        ),
                        textInputAction: TextInputAction.next,
                        prefixIcon: Icons.person_outline,
                      ),
                      SizedBox(height: 16.h),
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
                      SizedBox(height: 22.h),
                      AppButton(
                        onPressed: isBusy ? null : _submit,
                        isLoading: isRegistering,
                        label: 'Sign Up',
                      ),
                      SizedBox(height: 16.h),
                      const AuthDivider(),
                      SizedBox(height: 16.h),
                      const GoogleSignInButton(),
                      SizedBox(height: 27.h),
                      Padding(
                        padding: EdgeInsets.only(bottom: 16.h),
                        child: AuthNaviagationMessage(
                          message: 'Already have an account? ',
                          actionText: 'Log In',
                          onActionPressed: isBusy
                              ? null
                              : () => context.go(Routes.loginScreen),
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
