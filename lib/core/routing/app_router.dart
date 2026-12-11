import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/constants/app_constants.dart';
import 'package:nutrivision/core/constants/splash_durations.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';
import 'package:nutrivision/core/utils/cach_helper.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/auth/presentation/views/forget_password_screen.dart';
import 'package:nutrivision/features/auth/presentation/views/login_screen.dart';
import 'package:nutrivision/features/auth/presentation/views/signup_screen.dart';
import 'package:nutrivision/features/auth/presentation/views/verify_email_screen.dart';
import 'package:nutrivision/features/chat/presentation/screens/chat_history_screen.dart';
import 'package:nutrivision/features/main_layout/presentation/view/main_layout.dart';
import 'package:nutrivision/features/meal_history/presentation/view/meal_history_screen.dart';
import 'package:nutrivision/features/onboarding/presentation/view/onboarding_screen.dart';
import 'package:nutrivision/features/splash/presentation/view/splash_screen.dart';
import 'package:nutrivision/features/test_screen.dart';
import 'package:nutrivision/features/add_meal/presentation/models/meal_result_args.dart';
import 'package:nutrivision/features/add_meal/presentation/views/add_meal_screen.dart';
import 'package:nutrivision/features/add_meal/presentation/views/meal_details_screen.dart';
import 'package:nutrivision/features/add_meal/presentation/views/meal_result_screen.dart';
import 'package:nutrivision/features/ai_chat/presentation/views/ai_chat_screen.dart';
import 'package:nutrivision/features/dietary_preferences/presentation/views/dietary_preferences_screen.dart';
import 'package:nutrivision/features/profile/presentation/screens/personal_information_screen.dart';
import 'package:nutrivision/features/profile/presentation/screens/notifications_screen.dart';
import 'package:nutrivision/features/profile/presentation/screens/app_settings_screen.dart';
import 'package:nutrivision/features/healthy_alternatives/presentation/views/healthy_alternatives_screen.dart';

/*
 * ROUTING IMPLEMENTATION –  NOTES
 *
 * This router uses GoRouter with a centralized redirect policy,
 * similar to GetX Middleware.
 *
 * Implemented:
 * 1. Splash screen with configurable display duration.
 * 2. Onboarding completion tracking using local storage.
 * 3. Firebase authentication state monitoring.
 * 4. Automatic redirects based on authentication status.
 * 5. Email verification route protection.
 * 6. Centralized authentication navigation rules through AuthRoutePolicy.
 * 7. Automatic router refresh whenever Firebase authentication changes.*/
abstract class AppRouter {
  static final GoRouter router = createRouter();

  @visibleForTesting
  static GoRouter createRouter({
    AuthRepository? authRepository,
    CachHelper? cachHelper,
    Duration splashDuration = SplashDurations.screen,
  }) {
    final resolvedAuthRepo = authRepository ?? getIt<AuthRepository>();
    final resolvedCacheHelper = cachHelper ?? getIt<CachHelper>();
    final splashRedirect = _SplashRedirect(
      cachHelper: resolvedCacheHelper,
      splashDuration: splashDuration,
    );
    final authRefresh = AuthRefreshListenable(resolvedAuthRepo.userChanges);
    final routerRefresh = Listenable.merge([splashRedirect, authRefresh]);

    return GoRouter(
      initialLocation: Routes.splashScreen,
      refreshListenable: routerRefresh,
      redirect: (context, state) {
        final isOnSplash = state.matchedLocation == Routes.splashScreen;
        if (isOnSplash &&
            (!authRefresh.isInitialized || !splashRedirect.isCompleted)) {
          return null;
        }

        final user = resolvedAuthRepo.currentUser;
        final authDestination = AuthRoutePolicy.resolve(
          location: state.matchedLocation,
          authReady: authRefresh.isInitialized,
          isSignedIn: user != null,
          isEmailVerified: user?.emailVerified ?? false,
        );

        if (authDestination != null || !authRefresh.isInitialized) {
          return authDestination;
        }

        return splashRedirect.redirect(state);
      },
      routes: [
        GoRoute(path: '/', redirect: (context, state) => Routes.mainNavScreen),
        GoRoute(
          path: Routes.splashScreen,
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: Routes.onboardingScreen,
          builder: (context, state) =>
              OnboardingScreen(onComplete: completeOnboarding),
        ),
        GoRoute(
          path: Routes.loginScreen,
          builder: (context, state) => LoginScreen(),
        ),
        GoRoute(
          path: Routes.signupScreen,
          builder: (context, state) => SignupScreen(),
        ),
        GoRoute(
          path: Routes.forgetPasswordScreen,
          builder: (context, state) => ForgetPasswordScreen(),
        ),
        GoRoute(
          path: Routes.verifyEmailScreen,
          builder: (context, state) => VerifyEmailScreen(),
        ),
        GoRoute(
          path: Routes.testScreen,
          builder: (context, state) => TestScreen(),
        ),
        GoRoute(
          path: Routes.chatHistoryScreen,
          builder: (context, state) => ChatHistoryScreen(
            onOpenChat: (chatId) =>
                context.push(Routes.aiChatScreen, extra: chatId),
          ),
        ),
        GoRoute(
          path: Routes.mealHistoryScreen,
          builder: (context, state) => const MealHistoryScreen(),
        ),
        GoRoute(
          path: Routes.mainNavScreen,
          builder: (context, state) => MainLayoutPage(),
        ),
        GoRoute(
          path: Routes.addMealScreen,
          builder: (context, state) => const AddMealScreen(),
        ),
        GoRoute(
          path: Routes.mealResultScreen,
          builder: (context, state) => MealResultScreen(
            args: state.extra is MealResultArgs
                ? state.extra as MealResultArgs
                : null,
          ),
        ),
        GoRoute(
          path: Routes.mealDetailsScreen,
          builder: (context, state) => MealDetailsScreen(
            args: state.extra is MealResultArgs
                ? state.extra as MealResultArgs
                : null,
          ),
        ),
        GoRoute(
          path: Routes.aiChatScreen,
          builder: (context, state) => AiChatScreen(
            mealContext: state.extra is MealAnalysis
                ? state.extra as MealAnalysis
                : null,
            chatId: state.extra is String ? state.extra as String : null,
          ),
        ),
        GoRoute(
          path: Routes.dietaryPreferencesScreen,
          builder: (context, state) => const DietaryPreferencesScreen(),
        ),
        GoRoute(
          path: Routes.personalInformationScreen,
          builder: (context, state) => const PersonalInformationScreen(),
        ),
        GoRoute(
          path: Routes.notificationsScreen,
          builder: (context, state) => const NotificationsScreen(),
        ),
        GoRoute(
          path: Routes.appSettingsScreen,
          builder: (context, state) => const AppSettingsScreen(),
        ),
        GoRoute(
          path: Routes.healthyAlternativesScreen,
          builder: (context, state) => const HealthyAlternativesScreen(),
        ),
      ],
    );
  }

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

//to do edit test screen to main nav screen
abstract final class AuthRoutePolicy {
  static const _authPages = {
    Routes.splashScreen,
    Routes.onboardingScreen,
    Routes.loginScreen,
    Routes.signupScreen,
    Routes.forgetPasswordScreen,
  };

  static const _signedInPages = {
    Routes.notificationsScreen,
    Routes.appSettingsScreen,
  };

  static String? resolve({
    required String location,
    required bool authReady,
    required bool isSignedIn,
    required bool isEmailVerified,
  }) {
    if (!authReady) {
      return location == Routes.splashScreen ? null : Routes.splashScreen;
    }

    if (!isSignedIn) {
      return _authPages.contains(location) ? null : Routes.loginScreen;
    }

    if (!isEmailVerified) {
      return location == Routes.verifyEmailScreen
          ? null
          : Routes.verifyEmailScreen;
    }

    if (_signedInPages.contains(location)) {
      return null;
    }

    if (_authPages.contains(location) || location == Routes.verifyEmailScreen) {
      return Routes.mainNavScreen;
    }
    return null;
  }
}

class AuthRefreshListenable extends ChangeNotifier {
  AuthRefreshListenable(Stream<User?> userChanges) {
    subscription = userChanges.listen(
      (_) {
        _isInitialized = true;
        notifyListeners();
      },
      onError: (Object error, StackTrace stackTrace) {
        _isInitialized = true;
        notifyListeners();
      },
      onDone: () {
        _isInitialized = true;
        notifyListeners();
      },
    );
  }

  late final StreamSubscription<User?> subscription;
  bool _isInitialized = false;

  bool get isInitialized => _isInitialized;

  @override
  void dispose() {
    unawaited(subscription.cancel());
    super.dispose();
  }
}

class _SplashRedirect extends ChangeNotifier {
  _SplashRedirect({
    required CachHelper cachHelper,
    required Duration splashDuration,
  }) : _cachHelper = cachHelper,
       _splashDuration = splashDuration {
    _resolveDestination();
  }

  final CachHelper _cachHelper;
  final Duration _splashDuration;
  String? _destination;

  bool get isCompleted => _destination != null;

  String? redirect(GoRouterState state) {
    if (state.matchedLocation != Routes.splashScreen) return null;
    return _destination;
  }

  Future<void> _resolveDestination() async {
    await Future<void>.delayed(_splashDuration);

    try {
      final onboardingComplete = await _cachHelper.getBool(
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
