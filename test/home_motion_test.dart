import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/theme/theme_data/light_theme_data.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';
import 'package:nutrivision/features/auth/data/models/user_profile.dart';
import 'package:nutrivision/features/home/presentation/view/home_screen.dart';
import 'package:nutrivision/features/main_layout/presentation/cubit/main_layout_cubit.dart';
import 'package:nutrivision/features/main_layout/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:nutrivision/generated/l10n.dart';

class _FakeFirestoreService extends Fake implements FirestoreService {
  final meals = StreamController<List<SavedMeal>>.broadcast();

  @override
  Stream<List<SavedMeal>> watchMeals(String userId) => meals.stream;

  @override
  Stream<UserProfile?> watchUserProfile(String userId) =>
      Stream<UserProfile?>.value(null);
}

Widget _buildHomeApp(
  _FakeFirestoreService firestoreService, {
  bool disableAnimations = false,
}) {
  return ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (context, _) => MaterialApp(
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
        data: MediaQuery.of(
          context,
        ).copyWith(disableAnimations: disableAnimations),
        child: child!,
      ),
      home: BlocProvider(
        create: (_) => MainLayoutCubit(),
        child: HomeScreen(
          userId: 'test-user',
          firestoreService: firestoreService,
        ),
      ),
    ),
  );
}

Widget _buildNavigationApp({required bool disableAnimations}) {
  var selectedIndex = 0;
  return MaterialApp(
    locale: const Locale('en'),
    supportedLocales: S.delegate.supportedLocales,
    localizationsDelegates: const [
      S.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(disableAnimations: disableAnimations),
      child: child!,
    ),
    home: StatefulBuilder(
      builder: (context, setState) => Scaffold(
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: selectedIndex,
          onTap: (index) => setState(() => selectedIndex = index),
        ),
      ),
    ),
  );
}

void _usePhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  testWidgets('home entrance plays once after loading data arrives', (
    tester,
  ) async {
    _usePhoneViewport(tester);
    final firestoreService = _FakeFirestoreService();
    addTearDown(firestoreService.meals.close);

    await tester.pumpWidget(_buildHomeApp(firestoreService));
    await tester.pump();

    const headerKey = ValueKey('app-entrance-header');
    expect(find.byKey(headerKey), findsNothing);

    firestoreService.meals.add(const []);
    await tester.pump();
    expect(find.byKey(headerKey), findsOneWidget);

    final entranceState = tester.state<FadeInDownState>(find.byKey(headerKey));
    await tester.pumpAndSettle();
    expect(entranceState.controller.isCompleted, isTrue);

    firestoreService.meals.add(const [
      SavedMeal(
        id: 'meal-1',
        analysis: MealAnalysis(name: 'Test meal', calories: 400),
      ),
    ]);
    await tester.pump();

    expect(
      tester.state<FadeInDownState>(find.byKey(headerKey)),
      same(entranceState),
    );
    expect(entranceState.controller.isCompleted, isTrue);
  });

  testWidgets('home skips entrance animation when reduced motion is enabled', (
    tester,
  ) async {
    _usePhoneViewport(tester);
    final firestoreService = _FakeFirestoreService();
    addTearDown(firestoreService.meals.close);

    await tester.pumpWidget(
      _buildHomeApp(firestoreService, disableAnimations: true),
    );
    firestoreService.meals.add(const []);
    await tester.pump();

    expect(find.byKey(const ValueKey('app-entrance-header')), findsNothing);
    expect(find.byType(FadeInDown), findsNothing);
    expect(find.byType(Animate), findsNothing);
  });

  testWidgets('bottom navigation animates only the selected icon', (
    tester,
  ) async {
    await tester.pumpWidget(_buildNavigationApp(disableAnimations: false));
    await tester.pumpAndSettle();

    final homeIcon = tester.widget<Animate>(
      find.byKey(const ValueKey('bottom-nav-icon-0')),
    );
    expect(homeIcon.autoPlay, isTrue);
    expect(homeIcon.duration, const Duration(milliseconds: 180));

    final strings = await S.delegate.load(const Locale('en'));
    await tester.tap(find.text(strings.navHistory));
    await tester.pumpAndSettle();

    final selectedHistoryIcon = tester.widget<Animate>(
      find.byKey(const ValueKey('bottom-nav-icon-1')),
    );
    expect(find.byKey(const ValueKey('bottom-nav-icon-0')), findsNothing);
    expect(selectedHistoryIcon.autoPlay, isTrue);
    expect(selectedHistoryIcon.duration, const Duration(milliseconds: 180));
  });

  testWidgets(
    'bottom navigation skips custom motion when reduced motion is on',
    (tester) async {
      await tester.pumpWidget(_buildNavigationApp(disableAnimations: true));

      expect(find.byType(Animate), findsNothing);
    },
  );
}
