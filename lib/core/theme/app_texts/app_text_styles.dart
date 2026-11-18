import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_fonts.dart';
import 'font_weight_helper.dart';

final class AppTextStyles {
  const AppTextStyles._();

  static TextStyle _style(double size, FontWeight weight) => TextStyle(
    fontSize: size.sp,
    fontWeight: weight,
    fontFamily: AppFonts.cairo,
    letterSpacing: 0.5.sp,
  );

  static final font12Regular = _style(12, FontWeightHelper.regular);
  static final font12SemiBold = _style(12, FontWeightHelper.semiBold);
  static final font12Bold = _style(12, FontWeightHelper.bold);

  static final font13Regular = _style(13, FontWeightHelper.regular);
  static final font13SemiBold = _style(13, FontWeightHelper.semiBold);

  static final font14Regular = _style(14, FontWeightHelper.regular);
  static final font14Medium = _style(14, FontWeightHelper.medium);
  static final font14SemiBold = _style(14, FontWeightHelper.semiBold);
  static final font14Bold = _style(14, FontWeightHelper.bold);

  static final font16Regular = _style(16, FontWeightHelper.regular);
  static final font16Medium = _style(16, FontWeightHelper.medium);
  static final font16SemiBold = _style(16, FontWeightHelper.semiBold);
  static final font16Bold = _style(16, FontWeightHelper.bold);

  static final font18Regular = _style(18, FontWeightHelper.regular);
  static final font18SemiBold = _style(18, FontWeightHelper.semiBold);
  static final font18Bold = _style(18, FontWeightHelper.bold);

  static final font20Regular = _style(20, FontWeightHelper.regular);
  static final font20SemiBold = _style(20, FontWeightHelper.semiBold);
  static final font20Bold = _style(20, FontWeightHelper.bold);

  static final font24Regular = _style(24, FontWeightHelper.regular);
  static final font24SemiBold = _style(24, FontWeightHelper.semiBold);
  static final font24Bold = _style(24, FontWeightHelper.bold);

  static final font28Regular = _style(28, FontWeightHelper.regular);
  static final font28SemiBold = _style(28, FontWeightHelper.semiBold);
  static final font28Bold = _style(28, FontWeightHelper.bold);

  static final font32Regular = _style(32, FontWeightHelper.regular);
  static final font32SemiBold = _style(32, FontWeightHelper.semiBold);
  static final font32Bold = _style(32, FontWeightHelper.bold);

  static final font48Regular = _style(48, FontWeightHelper.regular);
  static final font48SemiBold = _style(48, FontWeightHelper.semiBold);
  static final font48Bold = _style(48, FontWeightHelper.bold);

  // Semantic aliases used by ThemeData and the theme preview.
  static TextStyle get titleLarge => font20Bold;
  static TextStyle get titleMedium => font16Bold;
  static TextStyle get titleSmall => font14SemiBold;
  static TextStyle get bodyLarge => font14Regular;
  static TextStyle get bodyMedium => font12Regular;
  static TextStyle get labelLarge => font13SemiBold;
  static TextStyle get labelSmall => _style(11, FontWeightHelper.medium);
}
