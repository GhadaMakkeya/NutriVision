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
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void submit() {
    if (!formKey.currentState!.validate()) return;

    context.read<AuthCubit>().register(
          displayName: nameController.text,
          email: emailController.text,
          password: passwordController.text,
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
             failure.message,
            );
          case AuthSuccess(action: AuthAction.register):
            context.go(Routes.verifyEmailScreen);
          case AuthSuccess(action: AuthAction.signInWithGoogle):
            AppSnackBar.showSuccess(context, 'Signed in successfully.');
            context.go(Routes.testScreen);
          default:
            break;
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;
        final isRegistering =
            state is AuthLoading && state.action == AuthAction.register;

        return Scaffold(
          appBar: AppBar(),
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
                      const AuthHeader(
                        title: 'Create Account',
                        subTitle: 'Start your journey to a healthier you',
                      ),
                      SizedBox(height: 25.h),
                      AppTextFormField(
                        label: 'Full Name',
                        hintText: 'Enter your name',
                        controller: nameController,
                        enabled: !isLoading,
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
                        controller: emailController,
                        enabled: !isLoading,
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
                        controller: passwordController,
                        enabled: !isLoading,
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
                        onPressed: isLoading ? null : submit,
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
                          onActionPressed: isLoading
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
