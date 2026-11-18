import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_cubit.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/splash/presentation/widgets/splash_scene.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final colors = context.customAppColors;

    return Scaffold(
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
          statusBarColor: colors.background.withValues(alpha: 0),
          statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
          statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
          systemNavigationBarColor: colors.background.withValues(alpha: 0),
          systemNavigationBarIconBrightness: isDark
              ? Brightness.light
              : Brightness.dark,
        ),
        child: Stack(
          children: [
            const Positioned.fill(child: SplashScene()),
            Positioned(top: 52.h, right: 20.w, child: const _ThemeModeButton()),
          ],
        ),
      ),
    );
  }
}

class _ThemeModeButton extends StatelessWidget {
  const _ThemeModeButton();

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<CustomAppColors>() ?? CustomAppColors.light;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: colors.surface,
      shape: const CircleBorder(),
      elevation: 2,
      child: IconButton(
        tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
        constraints: BoxConstraints.tightFor(width: 44.w, height: 44.w),
        padding: EdgeInsets.zero,
        color: colors.success,
        iconSize: 22.sp,
        onPressed: () {
          context.read<ThemeCubit>().updateTheme(
            isDark ? ThemeMode.light : ThemeMode.dark,
          );
        },
        icon: Icon(
          isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
        ),
      ),
    );
  }
}
