import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/common/widgets/app_text_form_field.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/core/utils/app_validator.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_header.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_logo.dart';

class ForgetPasswordScreen extends StatelessWidget {
  ForgetPasswordScreen({super.key});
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
                    title: 'Forgot password?',
                    subTitle:
                        'Enter the email linked to your account. We’ll send you a link to reset your password.',
                  ),
                  SizedBox(height: 24.h),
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

                  SizedBox(height: 18.h),
                  AppButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        // Handle login action
                      }
                    },
                    label: 'Send reset link',
                  ),
                  SizedBox(height: 24.h),
                  GestureDetector(
                    onTap: () {
                      context.pop();
                    },
                    child: Text(
                      textAlign: TextAlign.center,
                      "Back to log in",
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
  }
}
