import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/features/home/presentation/widgets/home_serach_bar.dart';
import 'package:nutrivision/features/home/presentation/widgets/quick_actions_card.dart';
import 'package:nutrivision/features/main_layout/presentation/cubit/main_layout_cubit.dart';
import 'package:nutrivision/generated/l10n.dart';
import '../widgets/home_header.dart';
import '../widgets/recent_meal_card.dart';
import '../widgets/section_header.dart';
import '../widgets/todays_calories_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHeader(
                title: l10n.goodMorning,
                subtitle: l10n.homeSubtitle,
                chatTooltip: l10n.navChat,
                onChatTap: () => context.push(Routes.aiChatScreen),
                onAvatarTap: () => context.read<MainLayoutCubit>().changeTab(3),
              ),
              const SizedBox(height: 18),
              HomeSearchBar(
                hintText: l10n.searchHint,
                readOnly: true,
                onTap: () {},
              ),
              const SizedBox(height: 18),
              TodaysCaloriesCard(
                title: l10n.todaysCalories,
                caloriesText: '1,420',
                kcalLabel: l10n.kcal,
                targetSummaryText: '1,420 / 2,000 ${l10n.kcal}',
                progress: 1420 / 2000,
                macros: [
                  MacroDisplayData(label: l10n.protein, value: '52g'),
                  MacroDisplayData(label: l10n.carbs, value: '180g'),
                  MacroDisplayData(label: l10n.fat, value: '45g'),
                ],
                onTap: () {},
              ),
              const SizedBox(height: 22),
              SectionHeader(title: l10n.quickActions),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: QuickActionCard(
                      label: l10n.addMeal,
                      icon: Icons.room_service_rounded,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: QuickActionCard(
                      label: l10n.aiAnalysis,
                      icon: Icons.auto_awesome_rounded,
                      onTap: () => context.push(Routes.addMealScreen),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: QuickActionCard(
                      label: l10n.healthyAlternatives,
                      icon: Icons.restaurant_menu_rounded,
                      onTap: () =>
                          context.push(Routes.healthyAlternativesScreen),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              SectionHeader(
                title: l10n.recentMeals,
                actionLabel: l10n.viewAll,
                onActionTap: () {},
              ),
              const SizedBox(height: 12),
              RecentMealCard(
                title: 'Grilled Chicken Bowl',
                subtitle: '420 ${l10n.kcal} • 1d',
                onTap: () {},
              ),
              const SizedBox(height: 12),
              RecentMealCard(
                title: 'Banana Smoothie',
                subtitle: '250 ${l10n.kcal} • 2d',
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
