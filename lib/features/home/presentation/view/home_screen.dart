import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';
import 'package:nutrivision/features/add_meal/presentation/models/meal_result_args.dart';
import 'package:nutrivision/features/home/presentation/widgets/home_serach_bar.dart';
import 'package:nutrivision/features/home/presentation/widgets/quick_actions_card.dart';
import 'package:nutrivision/features/main_layout/presentation/cubit/main_layout_cubit.dart';
import 'package:nutrivision/generated/l10n.dart';

import '../widgets/home_header.dart';
import '../widgets/recent_meal_card.dart';
import '../widgets/section_header.dart';
import '../widgets/todays_calories_card.dart';

class HomeScreen extends StatefulWidget {
  final String userId;
  final FirestoreService firestoreService;

  const HomeScreen({
    super.key,
    required this.userId,
    required this.firestoreService,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Stream<List<SavedMeal>> _mealsStream;

  @override
  void initState() {
    super.initState();

    _mealsStream = widget.firestoreService.watchMeals(widget.userId);
  }

  bool _isToday(DateTime? date) {
    if (date == null) return false;

    final now = DateTime.now();

    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  String _mealDate(BuildContext context, DateTime? date) {
    if (date == null) return '';

    final l10n = S.of(context);
    final now = DateTime.now();
    final difference = now.difference(date).inDays;

    if (_isToday(date)) return l10n.today;
    if (difference == 1) return l10n.daysAgo(1);
    if (difference > 1) return l10n.daysAgo(difference);

    final locale = Localizations.localeOf(context).languageCode;
    return DateFormat('d/M', locale).format(date);
  }

  void _openMealDetails(BuildContext context, SavedMeal meal) {
    context.push(
      Routes.mealDetailsScreen,
      extra: MealResultArgs(analysis: meal.analysis, imageUrl: meal.imageUrl),
    );
  }

  Widget _buildHomeContent(BuildContext context, List<SavedMeal> meals) {
    final l10n = S.of(context);

    final todayMeals = meals.where((meal) => _isToday(meal.createdAt));

    final calories = todayMeals.fold<double>(
      0,
      (sum, meal) => sum + meal.analysis.calories,
    );

    final protein = todayMeals.fold<double>(
      0,
      (sum, meal) => sum + meal.analysis.macros.proteinG,
    );

    final carbs = todayMeals.fold<double>(
      0,
      (sum, meal) => sum + meal.analysis.macros.carbsG,
    );

    final fat = todayMeals.fold<double>(
      0,
      (sum, meal) => sum + meal.analysis.macros.fatG,
    );

    final recentMeals = meals.take(2).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeHeader(
          title: l10n.goodMorning,
          subtitle: l10n.homeSubtitle,
          chatTooltip: l10n.navChat,
          onChatTap: () => context.push(Routes.aiChatScreen),
          onAvatarTap: () {
            context.read<MainLayoutCubit>().changeTab(3);
          },
        ),

        const SizedBox(height: 18),

        HomeSearchBar(hintText: l10n.searchHint, readOnly: true, onTap: () {}),

        const SizedBox(height: 18),

        TodaysCaloriesCard(
          title: l10n.todaysCalories,
          caloriesText: calories.toStringAsFixed(0),
          kcalLabel: l10n.kcal,
          targetSummaryText:
              '${calories.toStringAsFixed(0)} / 2,000 ${l10n.kcal}',
          progress: (calories / 2000).clamp(0.0, 1.0),
          macros: [
            MacroDisplayData(
              label: l10n.protein,
              value: '${protein.toStringAsFixed(0)}g',
            ),
            MacroDisplayData(
              label: l10n.carbs,
              value: '${carbs.toStringAsFixed(0)}g',
            ),
            MacroDisplayData(
              label: l10n.fat,
              value: '${fat.toStringAsFixed(0)}g',
            ),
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
                onTap: () => context.push(Routes.addMealScreen),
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
                onTap: () => context.push(Routes.healthyAlternativesScreen),
              ),
            ),
          ],
        ),

        const SizedBox(height: 22),

        SectionHeader(
          title: l10n.recentMeals,
          actionLabel: l10n.viewAll,
          onActionTap: () {
            context.read<MainLayoutCubit>().changeTab(1);
          },
        ),

        const SizedBox(height: 12),

        if (recentMeals.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                l10n.noMealsAdded,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).extension<CustomAppColors>()!.muted,
                ),
              ),
            ),
          )
        else
          ...recentMeals.map(
            (meal) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: RecentMealCard(
                title: meal.analysis.name,
                subtitle:
                    '${meal.analysis.calories.toStringAsFixed(0)} ${l10n.kcal} • ${_mealDate(context, meal.createdAt)}',
                imageUrl: meal.imageUrl,
                onTap: () => _openMealDetails(context, meal),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<CustomAppColors>()!;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: StreamBuilder<List<SavedMeal>>(
          stream: _mealsStream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    S.of(context).homeLoadError,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(
                        context,
                      ).extension<CustomAppColors>()!.error,
                    ),
                  ),
                ),
              );
            }

            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            final meals = snapshot.data ?? [];

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: _buildHomeContent(context, meals),
            );
          },
        ),
      ),
    );
  }
}
