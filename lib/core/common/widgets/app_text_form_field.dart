import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import '../../theme/app_texts/app_text_styles.dart';

class AppTextFormField extends StatelessWidget {
  const AppTextFormField({
    required this.label,
    this.hintText,
    this.controller,
    this.validator,
    this.onChanged,
    this.keyboardType,
    this.textInputAction,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.enabled = true,
    this.maxLines = 1,
    super.key,
  });

  final String label;
  final String? hintText;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final bool enabled;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.font12SemiBold),
        SizedBox(height: 6.h),
        TextFormField(
          controller: controller,
          validator: validator,
          onChanged: onChanged,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          obscureText: obscureText,
          enabled: enabled,
          maxLines: obscureText ? 1 : maxLines,
          style: AppTextStyles.font14Regular.copyWith(
            color: colors.text,
            letterSpacing: 0,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: prefixIcon == null
                ? null
                : Icon(prefixIcon, size: 18.r),
            suffixIcon: suffixIcon,
            filled: true,
            fillColor: colors.surface,
            hintStyle: AppTextStyles.font14Regular.copyWith(
              color: colors.muted,
              letterSpacing: 0,
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 14.h,
            ),
            prefixIconColor: colors.text,
            suffixIconColor: colors.muted,
            border: _outlineBorder(colors.border),
            enabledBorder: _outlineBorder(colors.border),
            focusedBorder: _outlineBorder(colors.primary600, width: 1.5),
            errorBorder: _outlineBorder(colors.error),
            focusedErrorBorder: _outlineBorder(colors.error, width: 1.5),
            disabledBorder: _outlineBorder(colors.border),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder _outlineBorder(Color color, {double width = 1}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: color, width: width),
      );
}
