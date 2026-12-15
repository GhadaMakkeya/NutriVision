import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:nutrivision/core/animations/app_entrance_animation.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis_dummy.dart';
import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';
import 'package:nutrivision/features/add_meal/presentation/models/meal_result_args.dart';
import 'package:nutrivision/features/auth/data/models/user_profile.dart';
import 'package:nutrivision/features/home/presentation/widgets/home_serach_bar.dart';
import 'package:nutrivision/features/home/presentation/widgets/quick_actions_card.dart';
import 'package:nutrivision/features/main_layout/presentation/cubit/main_layout_cubit.dart';
import 'package:nutrivision/generated/l10n.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../widgets/home_header.dart';
import '../widgets/recent_meal_card.dart';
import '../widgets/section_header.dart';
import '../widgets/todays_calories_card.dart';

class HomeScreen extends StatefulWidget {
  final String userId;
  final FirestoreService firestoreService;
  final String? fallbackAvatarUrl;

  const HomeScreen({
    super.key,
    required this.userId,
    required this.firestoreService,
    this.fallbackAvatarUrl,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _loadingMeals = [
    SavedMeal(id: 'loading-meal-1', analysis: MealAnalysisDummy.skeleton),
    SavedMeal(id: 'loading-meal-2', analysis: MealAnalysisDummy.skeleton),
  ];

  late final Stream<List<SavedMeal>> _mealsStream;
  late final Stream<UserProfile?> _profileStream;
  Timer? _greetingTimer;

  @override
  void initState() {
    super.initState();

    _mealsStream = widget.firestoreService.watchMeals(widget.userId);
    _profileStream = widget.firestoreService.watchUserProfile(widget.userId);
    _scheduleGreetingRefresh();
  }

  void _scheduleGreetingRefresh() {
    final now = DateTime.now();
    final todayTransitions = [0, 12, 17]
        .map((hour) => DateTime(now.year, now.month, now.day, hour))
        .where((transition) => transition.isAfter(now));
    final nextTransition = todayTransitions.isNotEmpty
        ? todayTransitions.first
        : DateTime(now.year, now.month, now.day + 1);

    _greetingTimer = Timer(nextTransition.difference(now), () {
      if (!mounted) return;
      setState(() {});
      _scheduleGreetingRefresh();
    });
  }

  @override
  void dispose() {
    _greetingTimer?.cancel();
    super.dispose();
  }

  ({String title, String emoji}) _homeGreeting(S strings) {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return (title: strings.goodMorning, emoji: '☀️');
    }
    if (hour >= 12 && hour < 17) {
      return (title: strings.goodAfternoon, emoji: '🌤️');
    }
    return (title: strings.goodEvening, emoji: '🌙');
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

  Widget _buildHomeContent(
    BuildContext context,
    List<SavedMeal> meals, {
    String? profileImageUrl,
    int dailyCalorieTarget = 2000,
    bool animateEntrance = false,
  }) {
    final l10n = S.of(context);
    final greeting = _homeGreeting(l10n);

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
        AppEntranceAnimation(
          id: 'header',
          index: 0,
          effect: AppEntranceEffect.fadeDown,
          enabled: animateEntrance,
          child: HomeHeader(
            title: greeting.title,
            subtitle: l10n.homeSubtitle,
            emoji: greeting.emoji,
            avatarUrl: profileImageUrl,
            onAvatarTap: () {
              context.read<MainLayoutCubit>().changeTab(3);
            },
          ),
        ),

        SizedBox(height: 18.h),

        AppEntranceAnimation(
          id: 'search',
          index: 1,
          effect: AppEntranceEffect.fadeDown,
          enabled: animateEntrance,
          child: HomeSearchBar(
            hintText: l10n.searchHint,
            readOnly: true,
            onTap: () => context.push(Routes.healthyAlternativesScreen),
          ),
        ),

        SizedBox(height: 18.h),

        AppEntranceAnimation(
          id: 'calories',
          index: 2,
          enabled: animateEntrance,
          child: TodaysCaloriesCard(
            title: l10n.todaysCalories,
            caloriesText: calories.toStringAsFixed(0),
            kcalLabel: l10n.kcal,
            targetSummaryText:
                '${calories.toStringAsFixed(0)} / ${NumberFormat('#,###').format(dailyCalorieTarget)} ${l10n.kcal}',
            progress: (calories / dailyCalorieTarget).clamp(0.0, 1.0),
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
        ),

        SizedBox(height: 22.h),

        AppEntranceAnimation(
          id: 'quick-actions-title',
          index: 3,
          effect: AppEntranceEffect.fadeUp,
          enabled: animateEntrance,
          child: SectionHeader(title: l10n.quickActions),
        ),

        SizedBox(height: 12.h),

        Row(
          children: [
            Expanded(
              child: AppEntranceAnimation(
                id: 'quick-action-add-meal',
                index: 4,
                enabled: animateEntrance,
                child: QuickActionCard(
                  label: l10n.addMeal,
                  icon: Icons.room_service_rounded,
                  onTap: () => context.push(Routes.addMealScreen),
                ),
              ),
            ),

            SizedBox(width: 12.w),

            Expanded(
              child: AppEntranceAnimation(
                id: 'quick-action-chat',
                index: 5,
                enabled: animateEntrance,
                child: QuickActionCard(
                  label: l10n.navChat,
                  icon: Icons.chat_bubble_outline_rounded,
                  onTap: () => context.push(Routes.aiChatScreen),
                ),
              ),
            ),

            SizedBox(width: 12.w),

            Expanded(
              child: AppEntranceAnimation(
                id: 'quick-action-alternatives',
                index: 6,
                enabled: animateEntrance,
                child: QuickActionCard(
                  label: l10n.healthyAlternatives,
                  icon: Icons.restaurant_menu_rounded,
                  onTap: () => context.push(Routes.healthyAlternativesScreen),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 22.h),

        AppEntranceAnimation(
          id: 'recent-meals-title',
          index: 7,
          effect: AppEntranceEffect.fadeUp,
          enabled: animateEntrance,
          child: SectionHeader(
            title: l10n.recentMeals,
            actionLabel: l10n.viewAll,
            onActionTap: () {
              context.read<MainLayoutCubit>().changeTab(1);
            },
          ),
        ),

        SizedBox(height: 12.h),

        if (recentMeals.isEmpty)
          AppEntranceAnimation(
            id: 'no-meals',
            index: 8,
            enabled: animateEntrance,
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20.h),
                child: Text(
                  l10n.noMealsAdded,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(
                      context,
                    ).extension<CustomAppColors>()!.muted,
                  ),
                ),
              ),
            ),
          )
        else
          ...recentMeals.map(
            (meal) => Padding(
              key: ValueKey('recent-meal-${meal.id}'),
              padding: EdgeInsets.only(bottom: 12.h),
              child: AppEntranceAnimation(
                id: 'recent-meal-${meal.id}',
                index: 8 + recentMeals.indexOf(meal),
                enabled: animateEntrance,
                child: RecentMealCard(
                  title: meal.analysis.name,
                  subtitle:
                      '${meal.analysis.calories.toStringAsFixed(0)} ${l10n.kcal} • ${_mealDate(context, meal.createdAt)}',
                  imageUrl: meal.imageUrl,
                  onTap: () => _openMealDetails(context, meal),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildLoadingContent(
    BuildContext context, {
    String? profileImageUrl,
    int dailyCalorieTarget = 2000,
  }) {
    return Skeletonizer(
      enabled: true,
      ignorePointers: true,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
        child: _buildHomeContent(
          context,
          _loadingMeals,
          profileImageUrl: profileImageUrl,
          dailyCalorieTarget: dailyCalorieTarget,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<CustomAppColors>()!;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: StreamBuilder<UserProfile?>(
          stream: _profileStream,
          builder: (context, profileSnapshot) {
            final firestoreImageUrl = profileSnapshot.data?.imageUrl?.trim();
            final profileImageUrl = firestoreImageUrl?.isNotEmpty == true
                ? firestoreImageUrl
                : widget.fallbackAvatarUrl;

            return StreamBuilder<List<SavedMeal>>(
              stream: _mealsStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(24.r),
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
                  return _buildLoadingContent(
                    context,
                    profileImageUrl: profileImageUrl,
                    dailyCalorieTarget:
                        profileSnapshot.data?.dailyCalorieTarget ?? 2000,
                  );
                }

                final meals = snapshot.data ?? [];

                return SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
                  child: _buildHomeContent(
                    context,
                    meals,
                    profileImageUrl: profileImageUrl,
                    dailyCalorieTarget:
                        profileSnapshot.data?.dailyCalorieTarget ?? 2000,
                    animateEntrance: true,
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
