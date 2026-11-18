import 'package:flutter/material.dart';

import 'dark_app_colors.dart';
import 'light_app_colors.dart';

@immutable
class CustomAppColors extends ThemeExtension<CustomAppColors> {
  const CustomAppColors({
    required this.primary100,
    required this.primary200,
    required this.primary300,
    required this.primary400,
    required this.primary500,
    required this.primary600,
    required this.primary700,
    required this.primary800,
    required this.primary900,
    required this.secondary100,
    required this.secondary300,
    required this.secondary500,
    required this.secondary700,
    required this.secondary900,
    required this.background,
    required this.surface,
    required this.text,
    required this.muted,
    required this.border,
    required this.divider,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.greenGradient,
  });

  final Color primary100;
  final Color primary200;
  final Color primary300;
  final Color primary400;
  final Color primary500;
  final Color primary600;
  final Color primary700;
  final Color primary800;
  final Color primary900;
  final Color secondary100;
  final Color secondary300;
  final Color secondary500;
  final Color secondary700;
  final Color secondary900;
  final Color background;
  final Color surface;
  final Color text;
  final Color muted;
  final Color border;
  final Color divider;
  final Color success;
  final Color warning;
  final Color error;
  final Color info;
  final Color protein;
  final Color carbs;
  final Color fat;
  final List<Color> greenGradient;

  static const light = CustomAppColors(
    primary100: LightAppColors.primary100,
    primary200: LightAppColors.primary200,
    primary300: LightAppColors.primary300,
    primary400: LightAppColors.primary400,
    primary500: LightAppColors.primary500,
    primary600: LightAppColors.primary600,
    primary700: LightAppColors.primary700,
    primary800: LightAppColors.primary800,
    primary900: LightAppColors.primary900,
    secondary100: LightAppColors.secondary100,
    secondary300: LightAppColors.secondary300,
    secondary500: LightAppColors.secondary500,
    secondary700: LightAppColors.secondary700,
    secondary900: LightAppColors.secondary900,
    background: LightAppColors.background,
    surface: LightAppColors.surface,
    text: LightAppColors.text,
    muted: LightAppColors.muted,
    border: LightAppColors.border,
    divider: LightAppColors.divider,
    success: LightAppColors.success,
    warning: LightAppColors.warning,
    error: LightAppColors.error,
    info: LightAppColors.info,
    protein: LightAppColors.protein,
    carbs: LightAppColors.carbs,
    fat: LightAppColors.fat,
    greenGradient: [LightAppColors.primary400, LightAppColors.primary600],
  );

  static const dark = CustomAppColors(
    primary100: DarkAppColors.primary100,
    primary200: DarkAppColors.primary200,
    primary300: DarkAppColors.primary300,
    primary400: DarkAppColors.primary400,
    primary500: DarkAppColors.primary500,
    primary600: DarkAppColors.primary600,
    primary700: DarkAppColors.primary700,
    primary800: DarkAppColors.primary800,
    primary900: DarkAppColors.primary900,
    secondary100: DarkAppColors.secondary100,
    secondary300: DarkAppColors.secondary300,
    secondary500: DarkAppColors.secondary500,
    secondary700: DarkAppColors.secondary700,
    secondary900: DarkAppColors.secondary900,
    background: DarkAppColors.background,
    surface: DarkAppColors.surface,
    text: DarkAppColors.text,
    muted: DarkAppColors.muted,
    border: DarkAppColors.border,
    divider: DarkAppColors.divider,
    success: DarkAppColors.success,
    warning: DarkAppColors.warning,
    error: DarkAppColors.error,
    info: DarkAppColors.info,
    protein: DarkAppColors.protein,
    carbs: DarkAppColors.carbs,
    fat: DarkAppColors.fat,
    greenGradient: [DarkAppColors.primary300, DarkAppColors.primary500],
  );

  @override
  CustomAppColors copyWith({
    Color? primary500,
    Color? background,
    Color? surface,
    Color? text,
    Color? muted,
    Color? border,
  }) => CustomAppColors(
    primary100: primary100,
    primary200: primary200,
    primary300: primary300,
    primary400: primary400,
    primary500: primary500 ?? this.primary500,
    primary600: primary600,
    primary700: primary700,
    primary800: primary800,
    primary900: primary900,
    secondary100: secondary100,
    secondary300: secondary300,
    secondary500: secondary500,
    secondary700: secondary700,
    secondary900: secondary900,
    background: background ?? this.background,
    surface: surface ?? this.surface,
    text: text ?? this.text,
    muted: muted ?? this.muted,
    border: border ?? this.border,
    divider: divider,
    success: success,
    warning: warning,
    error: error,
    info: info,
    protein: protein,
    carbs: carbs,
    fat: fat,
    greenGradient: greenGradient,
  );

  @override
  CustomAppColors lerp(ThemeExtension<CustomAppColors>? other, double t) {
    if (other is! CustomAppColors) return this;
    return CustomAppColors(
      primary100: Color.lerp(primary100, other.primary100, t)!,
      primary200: Color.lerp(primary200, other.primary200, t)!,
      primary300: Color.lerp(primary300, other.primary300, t)!,
      primary400: Color.lerp(primary400, other.primary400, t)!,
      primary500: Color.lerp(primary500, other.primary500, t)!,
      primary600: Color.lerp(primary600, other.primary600, t)!,
      primary700: Color.lerp(primary700, other.primary700, t)!,
      primary800: Color.lerp(primary800, other.primary800, t)!,
      primary900: Color.lerp(primary900, other.primary900, t)!,
      secondary100: Color.lerp(secondary100, other.secondary100, t)!,
      secondary300: Color.lerp(secondary300, other.secondary300, t)!,
      secondary500: Color.lerp(secondary500, other.secondary500, t)!,
      secondary700: Color.lerp(secondary700, other.secondary700, t)!,
      secondary900: Color.lerp(secondary900, other.secondary900, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      text: Color.lerp(text, other.text, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      border: Color.lerp(border, other.border, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
      info: Color.lerp(info, other.info, t)!,
      protein: Color.lerp(protein, other.protein, t)!,
      carbs: Color.lerp(carbs, other.carbs, t)!,
      fat: Color.lerp(fat, other.fat, t)!,
      greenGradient: [
        Color.lerp(greenGradient.first, other.greenGradient.first, t)!,
        Color.lerp(greenGradient.last, other.greenGradient.last, t)!,
      ],
    );
  }
}
