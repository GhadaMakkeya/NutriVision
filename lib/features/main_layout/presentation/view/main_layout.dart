import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';

import 'package:nutrivision/features/home/presentation/view/home_screen.dart';
import 'package:nutrivision/features/main_layout/presentation/cubit/main_layout_cubit.dart';
import 'package:nutrivision/features/main_layout/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:nutrivision/features/meal_history/presentation/view/meal_history_screen.dart';
import 'package:nutrivision/features/nutrition_charts/presentation/view/nutrition_charts.dart';
import 'package:nutrivision/features/profile/presentation/screens/profile_screen.dart';

class MainLayoutPage extends StatelessWidget {
  const MainLayoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MainLayoutCubit(),
      child: const _MainLayoutView(),
    );
  }
}

class _MainLayoutView extends StatefulWidget {
  const _MainLayoutView();

  @override
  State<_MainLayoutView> createState() => _MainLayoutViewState();
}

class _MainLayoutViewState extends State<_MainLayoutView> {
  late final String userId;
  late final FirestoreService firestoreService;

  @override
  void initState() {
    super.initState();

    userId = getIt<FirebaseAuthService>().currentUser!.uid;
    firestoreService = getIt<FirestoreService>();
<<<<<<< HEAD
=======

    _tabs = [
      HomeScreen(
        userId: userId,
        firestoreService: firestoreService,
      ),

      const MealHistoryScreen(),

      NutritionCharts(
        userId: userId,
        firestoreService: firestoreService,
      ),

      ProfileScreen(
        onBack: () {
          context.read<MainLayoutCubit>().changeTab(0);
        },
      ),
    ];
>>>>>>> origin/main
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainLayoutCubit, int>(
      builder: (context, index) {
        return Scaffold(
          body: IndexedStack(
            index: index,
            children: [
              HomeScreen(
                userId: userId,
                firestoreService: firestoreService,
              ),
              BlocProvider(
                create: (_) =>
                    getIt<MealHistoryCubit>()..loadMeals(),
                child: const MealHistoryScreen(),
              ),
              NutritionCharts(
                userId: userId,
                firestoreService: firestoreService,
              ),
              ProfileScreen(
                onBack: () {
                  context.read<MainLayoutCubit>().changeTab(0);
                },
              ),
            ],
          ),
          bottomNavigationBar: CustomBottomNavBar(
            currentIndex: index,
            onTap: (index) {
              context.read<MainLayoutCubit>().changeTab(index);
            },
          ),
        );
      },
    );
  }
}