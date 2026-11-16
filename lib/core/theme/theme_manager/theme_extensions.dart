import 'package:flutter/material.dart';

import '../app_colors/custom_app_colors.dart';

extension ContextThemeExtensions on BuildContext {
  CustomAppColors get customAppColors =>
      Theme.of(this).extension<CustomAppColors>() ??
      (Theme.of(this).brightness == Brightness.dark
          ? CustomAppColors.dark
          : CustomAppColors.light);

  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}
