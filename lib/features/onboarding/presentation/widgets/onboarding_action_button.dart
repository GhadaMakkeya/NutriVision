import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';

class OnboardingActionButton extends StatelessWidget {
  const OnboardingActionButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(24.w, 8.h, 24.w, 40.h),
      child: AppButton(
        label: label,
        onPressed: onPressed,
        height: 56,
        borderRadius: 999,
      ),
    );
  }
}
