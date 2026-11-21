import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/common/widgets/app_password_field.dart';
import 'package:nutrivision/core/common/widgets/app_text_form_field.dart';
import 'package:nutrivision/core/constants/app_assets.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_divider.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_header.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_logo.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_naviagtion_message.dart';
import 'package:nutrivision/features/auth/presentation/widgets/forget_password_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 28.w),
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
                  prefixIcon: Icons.email_outlined,
                ),
                SizedBox(height: 16.h),
                AppPasswordField(label: 'Password', hintText: 'enter password'),
                ForgetPasswordButton(
                  onPressed: () {
                    // Handle forgot password action
                  },
                ),
                SizedBox(height: 24.25.h),
                AppButton(
                  onPressed: () {
                    // Handle login action
                  },
                  label: 'Log In',
                ),
                SizedBox(height: 16.h),
                AuthDivider(),
                SizedBox(height: 16.h),
                AppButton(
                  onPressed: () {
                    // Handle Google login action
                  },
                  label: 'Continue with Google',
                  svgIcon: SvgPicture.asset(AppAssets.imagesGoogleLogo),
                  borderRadius: 12,
                  variant: AppButtonVariant.secondary,
                  textColor: context.customAppColors.text,
                ),
                SizedBox(height: 27.h),
                AuthNaviagationMessage(
                  message: "Don't have an account?",
                  actionText: "Sign Up",
                  onActionPressed: () {
                    // Handle sign up action
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
