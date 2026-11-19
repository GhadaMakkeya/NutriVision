import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/features/onboarding/presentation/view/onboarding_screen.dart';
import 'package:nutrivision/features/splash/presentation/view/splash_screen.dart';

abstract class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.splashScreen,
    routes: [
      GoRoute(
        path: Routes.splashScreen,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.onboardingScreen,
        builder: (context, state) {
          final onComplete = state.extra;
          return OnboardingScreen(
            onComplete: onComplete is VoidCallback ? onComplete : null,
          );
        },
      ),
    ],
  );
}
