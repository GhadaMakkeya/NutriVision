import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/theme/theme_data/light_theme_data.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';
import 'package:nutrivision/features/main_layout/presentation/view/main_layout.dart';
import 'package:nutrivision/features/meal_history/data/repositories/meal_history_repository_impl.dart';
import 'package:nutrivision/features/meal_history/domain/repositories/meal_history_repository.dart';
import 'package:nutrivision/features/meal_history/presentation/cubit/meal_history_cubit/meal_history_cubit.dart';
import 'package:nutrivision/features/meal_history/presentation/view/meal_history_screen.dart';
import 'package:nutrivision/generated/l10n.dart';

class _FakeUser extends Fake implements User {
  _FakeUser(this._uid);

  final String _uid;

  @override
  String get uid => _uid;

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
  _FakeAuthRepository(this._user);

  final User? _user;

  @override
  User? get currentUser => _user;
}

class _FakeFirestoreService extends Fake implements FirestoreService {
  _FakeFirestoreService(this._meals);

  final List<SavedMeal> _meals;

  @override
  Stream<List<SavedMeal>> watchMeals(String userId) {
    return Stream<List<SavedMeal>>.value(_meals);
  }
}

Widget _buildRouterApp(
  GoRouter router, {
  TextScaler textScaler = TextScaler.noScaling,
}) {
  return ScreenUtilInit(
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
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: textScaler),
        child: child!,
      ),
      routerConfig: router,
    ),
  );
}

void main() {
  tearDown(() async {
    await getIt.reset();
  });

  group('MealHistoryScreen BlocProvider & DI wiring', () {
    testWidgets(
      'direct GoRoute navigation to MealHistoryScreen provides MealHistoryCubit without ProviderNotFoundException',
      (tester) async {
        final user = _FakeUser('uid-1');
        final now = DateTime.now();
        final firestoreService = _FakeFirestoreService([
          SavedMeal(
            id: 'meal-1',
            analysis: const MealAnalysis(
              name: 'Avocado Toast',
              calories: 320,
            ),
            createdAt: now,
          ),
        ]);

        var cubitCreationCount = 0;
        getIt.registerLazySingleton<FirebaseAuthService>(
          () => _FakeFirebaseAuthService(user),
        );
        getIt.registerLazySingleton<FirestoreService>(() => firestoreService);
        getIt.registerLazySingleton<MealHistoryRepository>(
          () => MealHistoryRepositoryImpl(getIt<FirestoreService>()),
        );
        getIt.registerFactory<MealHistoryCubit>(() {
          cubitCreationCount++;
          return MealHistoryCubit(
            repository: getIt<MealHistoryRepository>(),
            authService: getIt<FirebaseAuthService>(),
          );
        });

        final router = GoRouter(
          initialLocation: Routes.mealHistoryScreen,
          routes: [
            GoRoute(
              path: Routes.mealHistoryScreen,
              builder: (context, state) => const MealHistoryScreen(),
            ),
          ],
        );

        await tester.pumpWidget(
          _buildRouterApp(
            router,
            textScaler: const TextScaler.linear(0.55),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(cubitCreationCount, 1);
        expect(find.text('Avocado Toast'), findsOneWidget);
      },
    );

    testWidgets(
      'MainLayoutPage renders MealHistoryScreen without duplicate MealHistoryCubit instances',
      (tester) async {
        tester.view.physicalSize = const Size(800, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final user = _FakeUser('uid-1');
        final now = DateTime.now();
        final firestoreService = _FakeFirestoreService([
          SavedMeal(
            id: 'meal-2',
            analysis: const MealAnalysis(
              name: 'Greek Yogurt Bowl',
              calories: 260,
            ),
            createdAt: now,
          ),
        ]);

        var cubitCreationCount = 0;
        getIt.registerLazySingleton<FirebaseAuthService>(
          () => _FakeFirebaseAuthService(user),
        );
        getIt.registerLazySingleton<AuthRepository>(
          () => _FakeAuthRepository(user),
        );
        getIt.registerLazySingleton<FirestoreService>(() => firestoreService);
        getIt.registerLazySingleton<MealHistoryRepository>(
          () => MealHistoryRepositoryImpl(getIt<FirestoreService>()),
        );
        getIt.registerFactory<MealHistoryCubit>(() {
          cubitCreationCount++;
          return MealHistoryCubit(
            repository: getIt<MealHistoryRepository>(),
            authService: getIt<FirebaseAuthService>(),
          );
        });

        final router = GoRouter(
          initialLocation: Routes.mainNavScreen,
          routes: [
            GoRoute(
              path: Routes.mainNavScreen,
              builder: (context, state) => const MainLayoutPage(),
            ),
          ],
        );

        await tester.pumpWidget(
          _buildRouterApp(
            router,
            textScaler: const TextScaler.linear(0.55),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(cubitCreationCount, 1);

        final enStrings = await S.delegate.load(const Locale('en'));
        await tester.tap(find.text(enStrings.navHistory));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(cubitCreationCount, 1);
        expect(find.text('Greek Yogurt Bowl'), findsOneWidget);
      },
    );
  });
}
