import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/constants/app_constants.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/routing/app_router.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/theme/theme_data/light_theme_data.dart';
import 'package:nutrivision/core/utils/cach_helper.dart';
import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nutrivision/features/auth/presentation/views/login_screen.dart';
import 'package:nutrivision/features/auth/presentation/views/verify_email_screen.dart';
import 'package:nutrivision/features/home/presentation/view/home_screen.dart';
import 'package:nutrivision/features/main_layout/presentation/view/main_layout.dart';
import 'package:nutrivision/features/meal_history/data/repositories/meal_history_repository_impl.dart';
import 'package:nutrivision/features/meal_history/domain/repositories/meal_history_repository.dart';
import 'package:nutrivision/features/meal_history/presentation/cubit/meal_history_cubit/meal_history_cubit.dart';
import 'package:nutrivision/features/meal_history/presentation/view/meal_history_screen.dart';
import 'package:nutrivision/features/onboarding/presentation/view/onboarding_screen.dart';
import 'package:nutrivision/features/splash/presentation/view/splash_screen.dart';
import 'package:nutrivision/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeUser extends Fake implements User {
  _FakeUser({required this.uid, required this.emailVerified});

  @override
  final String uid;

  @override
  final bool emailVerified;

  @override
  String? get displayName => 'Test User';

  @override
  String? get email => 'test@example.com';

  @override
  String? get photoURL => null;
}

class _FakeFirebaseAuthService extends Fake implements FirebaseAuthService {
  _FakeFirebaseAuthService(this._user);

  final User? _user;

  @override
  User? get currentUser => _user;

  @override
  bool get isLoggedIn => _user != null;
}

class _FakeAuthRepository extends Fake implements AuthRepository {
  _FakeAuthRepository(this._controller, {User? initialUser})
      : _currentUser = initialUser;

  final StreamController<User?> _controller;
  User? _currentUser;

  void emitUser(User? user) {
    _currentUser = user;
    _controller.add(user);
  }

  @override
  User? get currentUser => _currentUser;

  @override
  Stream<User?> get userChanges => _controller.stream;

  @override
  Stream<User?> get authStateChanges => _controller.stream;
}

class _FakeFirestoreService extends Fake implements FirestoreService {
  @override
  Stream<List<SavedMeal>> watchMeals(String userId) {
    return Stream<List<SavedMeal>>.value(const []);
  }
}

Widget _buildTestRouterApp({
  required GoRouter router,
  required AuthRepository authRepository,
}) {
  return BlocProvider<AuthCubit>(
    create: (_) => AuthCubit(authRepository),
    child: ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (context, _) => MaterialApp.router(
        locale: const Locale('en'),
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        theme: getLightTheme(),
        routerConfig: router,
      ),
    ),
  );
}

void main() {
  tearDown(() async {
    await getIt.reset();
  });

  group('AuthRoutePolicy', () {
    test('redirects to splash when auth is not ready', () {
      expect(
        AuthRoutePolicy.resolve(
          location: Routes.mealHistoryScreen,
          authReady: false,
          isSignedIn: false,
          isEmailVerified: false,
        ),
        Routes.splashScreen,
      );
      expect(
        AuthRoutePolicy.resolve(
          location: Routes.splashScreen,
          authReady: false,
          isSignedIn: false,
          isEmailVerified: false,
        ),
        isNull,
      );
    });

    test('redirects signed-in verified users from auth pages to mainNavScreen', () {
      expect(
        AuthRoutePolicy.resolve(
          location: Routes.splashScreen,
          authReady: true,
          isSignedIn: true,
          isEmailVerified: true,
        ),
        Routes.mainNavScreen,
      );
      expect(
        AuthRoutePolicy.resolve(
          location: Routes.loginScreen,
          authReady: true,
          isSignedIn: true,
          isEmailVerified: true,
        ),
        Routes.mainNavScreen,
      );
    });

    test('redirects unauthenticated users from protected routes to login', () {
      expect(
        AuthRoutePolicy.resolve(
          location: Routes.mealHistoryScreen,
          authReady: true,
          isSignedIn: false,
          isEmailVerified: false,
        ),
        Routes.loginScreen,
      );
      expect(
        AuthRoutePolicy.resolve(
          location: Routes.mainNavScreen,
          authReady: true,
          isSignedIn: false,
          isEmailVerified: false,
        ),
        Routes.loginScreen,
      );
    });
  });

  group('AppRouter startup navigation', () {
    void registerCommonDependencies({
      required User? initialUser,
      required AuthRepository authRepository,
    }) {
      final firestoreService = _FakeFirestoreService();
      getIt.registerLazySingleton<FirebaseAuthService>(
        () => _FakeFirebaseAuthService(initialUser),
      );
      getIt.registerLazySingleton<AuthRepository>(() => authRepository);
      getIt.registerLazySingleton<FirestoreService>(() => firestoreService);
      getIt.registerLazySingleton<MealHistoryRepository>(
        () => MealHistoryRepositoryImpl(getIt<FirestoreService>()),
      );
      getIt.registerFactory<MealHistoryCubit>(
        () => MealHistoryCubit(
          repository: getIt<MealHistoryRepository>(),
          authService: getIt<FirebaseAuthService>(),
        ),
      );
    }

    testWidgets(
      'starts on SplashScreen and navigates to Home (MainLayoutPage) when authenticated and verified',
      (tester) async {
        SharedPreferences.setMockInitialValues({
          AppConstants.hasSeenOnboardingKey: true,
        });
        final controller = StreamController<User?>.broadcast();
        addTearDown(controller.close);
        final user = _FakeUser(uid: 'uid-1', emailVerified: true);
        final authRepo = _FakeAuthRepository(controller, initialUser: user);
        registerCommonDependencies(initialUser: user, authRepository: authRepo);

        final router = AppRouter.createRouter(
          authRepository: authRepo,
          cachHelper: CachHelper(),
          splashDuration: const Duration(milliseconds: 50),
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(router: router, authRepository: authRepo),
        );
        await tester.pump();

        expect(find.byType(SplashScreen), findsOneWidget);
        expect(find.byType(MealHistoryScreen), findsNothing);

        authRepo.emitUser(user);
        await tester.pump();
        await tester.pumpAndSettle();

        expect(find.byType(MainLayoutPage), findsOneWidget);
        expect(find.byType(HomeScreen), findsOneWidget);
        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          Routes.mainNavScreen,
        );
      },
    );

    testWidgets(
      'starts on SplashScreen and navigates to VerifyEmailScreen when authenticated but unverified',
      (tester) async {
        SharedPreferences.setMockInitialValues({
          AppConstants.hasSeenOnboardingKey: true,
        });
        final controller = StreamController<User?>.broadcast();
        addTearDown(controller.close);
        final user = _FakeUser(uid: 'uid-2', emailVerified: false);
        final authRepo = _FakeAuthRepository(controller, initialUser: user);
        registerCommonDependencies(initialUser: user, authRepository: authRepo);

        final router = AppRouter.createRouter(
          authRepository: authRepo,
          cachHelper: CachHelper(),
          splashDuration: const Duration(milliseconds: 50),
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(router: router, authRepository: authRepo),
        );
        await tester.pump();

        expect(find.byType(SplashScreen), findsOneWidget);

        authRepo.emitUser(user);
        await tester.pump();
        await tester.pumpAndSettle();

        expect(find.byType(VerifyEmailScreen), findsOneWidget);
        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          Routes.verifyEmailScreen,
        );
      },
    );

    testWidgets(
      'starts on SplashScreen and navigates to OnboardingScreen when unauthenticated and onboarding unseen',
      (tester) async {
        SharedPreferences.setMockInitialValues({});
        final controller = StreamController<User?>.broadcast();
        addTearDown(controller.close);
        final authRepo = _FakeAuthRepository(controller);
        registerCommonDependencies(initialUser: null, authRepository: authRepo);

        final router = AppRouter.createRouter(
          authRepository: authRepo,
          cachHelper: CachHelper(),
          splashDuration: const Duration(milliseconds: 50),
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(router: router, authRepository: authRepo),
        );
        await tester.pump();

        expect(find.byType(SplashScreen), findsOneWidget);

        authRepo.emitUser(null);
        await tester.pump(const Duration(milliseconds: 20));
        expect(find.byType(SplashScreen), findsOneWidget);

        await tester.pump(const Duration(milliseconds: 40));
        await tester.pumpAndSettle();

        expect(find.byType(OnboardingScreen), findsOneWidget);
        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          Routes.onboardingScreen,
        );
      },
    );

    testWidgets(
      'starts on SplashScreen and navigates to LoginScreen when unauthenticated and onboarding seen',
      (tester) async {
        SharedPreferences.setMockInitialValues({
          AppConstants.hasSeenOnboardingKey: true,
        });
        final controller = StreamController<User?>.broadcast();
        addTearDown(controller.close);
        final authRepo = _FakeAuthRepository(controller);
        registerCommonDependencies(initialUser: null, authRepository: authRepo);

        final router = AppRouter.createRouter(
          authRepository: authRepo,
          cachHelper: CachHelper(),
          splashDuration: const Duration(milliseconds: 50),
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(router: router, authRepository: authRepo),
        );
        await tester.pump();

        expect(find.byType(SplashScreen), findsOneWidget);

        authRepo.emitUser(null);
        await tester.pump(const Duration(milliseconds: 60));
        await tester.pumpAndSettle();

        expect(find.byType(LoginScreen), findsOneWidget);
        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          Routes.loginScreen,
        );
      },
    );

    testWidgets(
      'MealHistoryScreen opens when an authenticated user explicitly navigates to it',
      (tester) async {
        SharedPreferences.setMockInitialValues({
          AppConstants.hasSeenOnboardingKey: true,
        });
        final controller = StreamController<User?>.broadcast();
        addTearDown(controller.close);
        final user = _FakeUser(uid: 'uid-3', emailVerified: true);
        final authRepo = _FakeAuthRepository(controller, initialUser: user);
        registerCommonDependencies(initialUser: user, authRepository: authRepo);

        final router = AppRouter.createRouter(
          authRepository: authRepo,
          cachHelper: CachHelper(),
          splashDuration: const Duration(milliseconds: 50),
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(router: router, authRepository: authRepo),
        );
        authRepo.emitUser(user);
        await tester.pumpAndSettle();

        expect(find.byType(MainLayoutPage), findsOneWidget);

        router.go(Routes.mealHistoryScreen);
        await tester.pumpAndSettle();

        expect(find.byType(MealHistoryScreen), findsOneWidget);
        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          Routes.mealHistoryScreen,
        );
      },
    );
  });
}
