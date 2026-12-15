import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/features/meal_history/presentation/cubit/meal_history_cubit/meal_history_cubit.dart';
import 'package:nutrivision/features/meal_history/presentation/cubit/meal_history_cubit/meal_history_state.dart';
import 'package:nutrivision/features/meal_history/presentation/widgets/meal_history_calender.dart';
import 'package:nutrivision/features/meal_history/presentation/widgets/meal_history_item.dart';
import 'package:nutrivision/generated/l10n.dart';

class MealHistoryScreen extends StatelessWidget {
  const MealHistoryScreen({super.key, this.onNavigationTap});

  final ValueChanged<int>? onNavigationTap;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MealHistoryCubit>(
      create: (_) => getIt<MealHistoryCubit>()..loadMeals(),
      child: const _MealHistoryView(),
    );
  }
}

class _MealHistoryView extends StatelessWidget {
  const _MealHistoryView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<CustomAppColors>()!;
    final l10n = S.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(centerTitle: true, title: Text(l10n.mealHistory)),
      body: BlocBuilder<MealHistoryCubit, MealHistoryState>(
        builder: (context, state) {
          if (state is MealHistoryLoading || state is MealHistoryInitial) {
            return Center(
              child: CircularProgressIndicator(color: colors.primary500),
            );
          }

          if (state is MealHistoryError) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(24.r),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      color: colors.error,
                      size: 46.r,
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      state.failure.customMessage ??
                          (state.failure.code == FailureCode.unauthorized
                              ? l10n.mealHistoryLoginRequired
                              : l10n.somethingWentWrong),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.text,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    TextButton(
                      onPressed: () {
                        context.read<MealHistoryCubit>().loadMeals();
                      },
                      child: Text(
                        l10n.tryAgain,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.brightness == Brightness.dark
                              ? colors.success
                              : colors.primary700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          if (state is MealHistoryLoaded) {
            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                  child: MealHistoryCalendar(
                    selectedDate: state.selectedDate,
                    onDateSelected: (date) {
                      context.read<MealHistoryCubit>().selectDate(date);
                    },
                    onMonthChanged: (offset) {
                      context.read<MealHistoryCubit>().changeMonth(offset);
                    },
                  ),
                ),
                Expanded(
                  child: state.meals.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.restaurant_menu_rounded,
                                size: 48.r,
                                color: colors.muted,
                              ),
                              SizedBox(height: 12.h),
                              Text(
                                l10n.noMealsForThisDay,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colors.muted,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.separated(
                          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 20.h),
                          itemCount: state.meals.length,
                          separatorBuilder: (_, _) =>
                              SizedBox(height: 8.h),
                          itemBuilder: (context, index) {
                            return MealHistoryItem(meal: state.meals[index]);
                          },
                        ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
