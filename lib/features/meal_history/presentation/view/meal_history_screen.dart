
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:nutrivision/features/meal_history/presentation/cubit/meal_history_cubit/meal_history_cubit.dart';
import 'package:nutrivision/features/meal_history/presentation/cubit/meal_history_cubit/meal_history_state.dart';
import 'package:nutrivision/features/meal_history/presentation/widgets/meal_history_calender.dart';
import 'package:nutrivision/features/meal_history/presentation/widgets/meal_history_item.dart';
import 'package:nutrivision/generated/l10n.dart';

class MealHistoryScreen extends StatefulWidget {
  const MealHistoryScreen({
    super.key,
    this.onNavigationTap,
  });

  final ValueChanged<int>? onNavigationTap;

  @override
  State<MealHistoryScreen> createState() => _MealHistoryScreenState();
}

class _MealHistoryScreenState extends State<MealHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<CustomAppColors>()!;
    final l10n = S.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: Icon(Icons.arrow_back, color: colors.text),
        ),
        title: Text(
          l10n.mealHistory,
          style: TextStyle(
            color: colors.text,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: BlocBuilder<MealHistoryCubit, MealHistoryState>(
        builder: (context, state) {
          if (state is MealHistoryLoading ||
              state is MealHistoryInitial) {
            return Center(
              child: CircularProgressIndicator(
                color: colors.primary500,
              ),
            );
          }

          if (state is MealHistoryError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: colors.error,
                      size: 42,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      state.failure.customMessage ??
                          l10n.somethingWentWrong,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: colors.text),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        context.read<MealHistoryCubit>().loadMeals();
                      },
                      child: Text(
                        l10n.tryAgain,
                        style: TextStyle(color: colors.primary500),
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
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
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
                                Icons.restaurant_menu,
                                size: 45,
                                color: colors.muted,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                l10n.noMealsForThisDay,
                                style: TextStyle(
                                  color: colors.muted,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          itemCount: state.meals.length,
                          itemBuilder: (context, index) {
                            return MealHistoryItem(
                              meal: state.meals[index],
                            );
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
