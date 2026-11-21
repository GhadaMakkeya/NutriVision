import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/common/widgets/app_password_field.dart';
import 'package:nutrivision/core/common/widgets/app_text_form_field.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/utils/app_validator.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_divider.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_header.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_logo.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_naviagtion_message.dart';
import 'package:nutrivision/features/auth/presentation/widgets/forget_password_button.dart';
import 'package:nutrivision/features/auth/presentation/widgets/google_sign_in_button.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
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
                  AuthLogo(),
                  SizedBox(height: 16.h),
                  AuthHeader(
                    title: 'Welcome Back',
                    subTitle: 'Log in to continue your healthy journey',
                  ),
                  SizedBox(height: 25.h),
                  AppTextFormField(
                    label: 'Email Address',
                    hintText: 'you@example.com',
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
                    validator: (value) => AppValidator.validate(
                      min: 7,
                      max: 20,
                      value: value!,
                      type: ValidationType.password,
                    ),
                    textInputAction: TextInputAction.done,
                  ),
                  ForgetPasswordButton(
                    onPressed: () {
                      context.push(Routes.forgetPasswordScreen);
                    },
                  ),
                  SizedBox(height: 24.25.h),
                  AppButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        // Handle login action
                      }
                    },
                    label: 'Log In',
                  ),
                  SizedBox(height: 16.h),
                  AuthDivider(),
                  SizedBox(height: 16.h),
                  GoogleSignInButton(),
                  SizedBox(height: 27.h),
                  AuthNaviagationMessage(
                    message: "Don't have an account?",
                    actionText: "Sign Up",
                    onActionPressed: () {
                      context.push(Routes.signupScreen);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
