import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_header.dart';
import 'package:nutrivision/features/auth/presentation/widgets/auth_logo.dart';

class VerifyEmailScreen extends StatelessWidget {
  VerifyEmailScreen({super.key});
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
                    title: 'Verify your email',
                    subTitle: 'We sent a verification link to:',
                  ),
                  SizedBox(height: 24.h),

                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(24.r),
                      child: Text(
                        "you@example.com",
                        style: AppTextStyles.font14SemiBold,
                      ),
                    ),
                  ),

                  SizedBox(height: 18.h),
                  AppButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        // Handle login action
                      }
                    },
                    label: 'I\'have verified  my email',
                  ),
                  SizedBox(height: 24.h),
                  AppButton(
                    onPressed: () {},
                    variant: AppButtonVariant.secondary,
                    label: 'Resend verification link',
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
