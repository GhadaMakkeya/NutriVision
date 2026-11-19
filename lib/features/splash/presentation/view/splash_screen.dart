import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/constants/splash_durations.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/splash/presentation/widgets/splash_scene.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? navigationTimer;

  @override
  void initState() {
    super.initState();
    startSplash();
  }

  void startSplash() {
    navigationTimer = Timer(SplashDurations.screen, navigateToOnboarding);
  }

  void navigateToOnboarding() {
    if (!mounted) return;

    context.go(Routes.onboardingScreen);
  }

  @override
  void dispose() {
    navigationTimer?.cancel();
    super.dispose();
  }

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
        child: const SplashScene(),
      ),
    );
  }
}
