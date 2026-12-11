import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
  late final _tabs = <Widget>[
    const HomeScreen(),
    MealHistoryScreen(),
    const NutritionCharts(),
    ProfileScreen(onBack: () => context.read<MainLayoutCubit>().changeTab(0)),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainLayoutCubit, int>(
      builder: (context, index) {
        return Scaffold(
          body: IndexedStack(index: index, children: _tabs),
          bottomNavigationBar: CustomBottomNavBar(
            currentIndex: index,
            onTap: context.read<MainLayoutCubit>().changeTab,
          ),
        );
      },
    );
  }
}
