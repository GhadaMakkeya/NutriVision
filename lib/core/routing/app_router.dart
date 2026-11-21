import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/constants/app_constants.dart';
import 'package:nutrivision/core/constants/splash_durations.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/utils/cach_helper.dart';
import 'package:nutrivision/features/auth/presentation/views/forget_password_screen.dart';
import 'package:nutrivision/features/auth/presentation/views/login_screen.dart';
import 'package:nutrivision/features/auth/presentation/views/signup_screen.dart';
import 'package:nutrivision/features/auth/presentation/views/verify_email_screen.dart';
import 'package:nutrivision/features/onboarding/presentation/view/onboarding_screen.dart';
import 'package:nutrivision/features/splash/presentation/view/splash_screen.dart';

abstract class AppRouter {
  static final _splashRedirect = _SplashRedirect();

  static final GoRouter router = GoRouter(
    initialLocation: Routes.splashScreen,
    refreshListenable: _splashRedirect,
    redirect: (context, state) => _splashRedirect.redirect(state),
    routes: [
      GoRoute(
        path: Routes.splashScreen,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.onboardingScreen,
        builder: (context, state) => OnboardingScreen(
          onComplete: completeOnboarding,
        ),
      ),
      GoRoute(
        path: Routes.loginScreen,
        builder: (context, state) =>  LoginScreen(),
      ),
        GoRoute(
        path: Routes.signupScreen,
        builder: (context, state) =>  SignupScreen(),
      ),
       GoRoute(
        path: Routes.forgetPasswordScreen,
        builder: (context, state) =>  ForgetPasswordScreen(),
      ),
      GoRoute(
        path: Routes.verifyEmailScreen,
        builder: (context, state) =>  VerifyEmailScreen(),
      ),
    ],
  );

  static Future<void> completeOnboarding() async {
    try {
      await getIt<CachHelper>().setData(
        AppConstants.hasSeenOnboardingKey,
        true,
      );
    } on Exception {
      // Continue to login even if the onboarding flag cannot persist.
    }

    router.go(Routes.loginScreen);
  }
}

class _SplashRedirect extends ChangeNotifier {
  String? _destination;

  _SplashRedirect() {
    _resolveDestination();
  }

  String? redirect(GoRouterState state) {
    if (state.matchedLocation != Routes.splashScreen) return null;
    return _destination;
  }

  Future<void> _resolveDestination() async {
    await Future<void>.delayed(SplashDurations.screen);

    try {
      final onboardingComplete = await getIt<CachHelper>().getBool(
        AppConstants.hasSeenOnboardingKey,
      );
      _destination = onboardingComplete
          ? Routes.loginScreen
          : Routes.onboardingScreen;
    } on Exception {
      // Treat unavailable preferences as a first launch.
      _destination = Routes.onboardingScreen;
    }

    notifyListeners();
  }
}
