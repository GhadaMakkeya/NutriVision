import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/presentation/models/meal_result_args.dart';
import 'package:nutrivision/features/healthy_alternatives/data/models/alternative_suggestion.dart';
import 'package:nutrivision/features/healthy_alternatives/presentation/cubit/healthy_alternatives_cubit.dart';
import 'package:nutrivision/features/healthy_alternatives/presentation/cubit/healthy_alternatives_state.dart';
import 'package:nutrivision/features/healthy_alternatives/presentation/widgets/alternative_list_tile.dart';
import 'package:nutrivision/features/healthy_alternatives/presentation/widgets/healthy_alternatives_error.dart';
import 'package:nutrivision/features/healthy_alternatives/presentation/widgets/healthy_alternatives_loading.dart';
import 'package:nutrivision/features/healthy_alternatives/presentation/widgets/mindful_tip_card.dart';
import 'package:nutrivision/generated/l10n.dart';

class HealthyAlternativesScreen extends StatelessWidget {
  const HealthyAlternativesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HealthyAlternativesCubit>()..loadAlternatives(),
      child: const _HealthyAlternativesView(),
    );
  }
}

class _HealthyAlternativesView extends StatefulWidget {
  const _HealthyAlternativesView();

  @override
  State<_HealthyAlternativesView> createState() =>
      _HealthyAlternativesViewState();
}

class _HealthyAlternativesViewState extends State<_HealthyAlternativesView> {
  static const _categories = ['snacks', 'meals', 'ingredients'];

  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openPreferences() async {
    final changed = await context.push<bool>(Routes.dietaryPreferencesScreen);
    if (changed == true && mounted) {
      context.read<HealthyAlternativesCubit>().reloadAfterPreferencesChanged();
    }
  }

  String _categoryLabel(S strings, String category) => switch (category) {
    'snacks' => strings.snacksTab,
    'meals' => strings.mealsTab,
    'ingredients' => strings.ingredientsTab,
    _ => category,
  };

  String _searchHint(S strings, String category) => switch (category) {
    'snacks' => strings.searchSnackHint,
    'meals' => strings.searchMealHint,
    'ingredients' => strings.searchIngredientHint,
    _ => strings.searchSnackHint,
  };

  void _openAlternative(AlternativeSuggestion item) {
    context.push(
      Routes.mealResultScreen,
      extra: MealResultArgs(
        analysis: Alternative(
          name: item.name,
          calories: item.estimatedCalories,
          imageQuery: item.imageQuery.isEmpty ? item.name : item.imageQuery,
          imageUrl: item.imageUrl,
          imageAuthor: item.imageAuthor,
          imageAuthorUrl: item.imageAuthorUrl,
          imageSourceUrl: item.imageSourceUrl,
        ),
        imageUrl: item.imageUrl,
        imageAuthor: item.imageAuthor,
        imageAuthorUrl: item.imageAuthorUrl,
        imageSourceUrl: item.imageSourceUrl,
        isAlternative: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HealthyAlternativesCubit, HealthyAlternativesState>(
      builder: (context, state) {
        final strings = S.of(context);
        final colors = context.customAppColors;
        final response = state.response;
        final cubit = context.read<HealthyAlternativesCubit>();
        final Widget alternativesContent;

        if (state.isLoading) {
          alternativesContent = const HealthyAlternativesLoading();
        } else if (state.errorMessage != null || response == null) {
          alternativesContent = _scrollableStatusContent(
            child: HealthyAlternativesError(
              errorMessage: state.errorMessage,
              onRetry: () => cubit.loadAlternatives(forceRefresh: true),
            ),
          );
        } else if (response.items.isEmpty) {
          alternativesContent = _scrollableStatusContent(
            child: Padding(
              padding: EdgeInsets.all(28.r),
              child: Text(
                strings.noAlternatives,
                textAlign: TextAlign.center,
                style: AppTextStyles.font14Regular.copyWith(
                  color: colors.muted,
                ),
              ),
            ),
          );
        } else {
          alternativesContent = ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 24.h),
            children: [
              for (final item in response.items) ...[
                AlternativeListTile(
                  item: item,
                  onTap: () => _openAlternative(item),
                ),
                SizedBox(height: 12.h),
              ],
              if (response.mindfulTip.isNotEmpty) ...[
                SizedBox(height: 4.h),
                MindfulTipCard(
                  title: strings.mindfulSwapTip,
                  tip: response.mindfulTip,
                ),
              ],
            ],
          );
        }

        return Scaffold(
          appBar: AppBar(
            leading: BackButton(onPressed: () => context.pop()),
            title: Text(strings.healthyAlternatives),
            actions: [
              IconButton(
                tooltip: strings.editPreferences,
                onPressed: _openPreferences,
                icon: const Icon(Icons.tune_rounded),
              ),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 0),
                  child: TextField(
                    controller: _searchController,
                    onChanged: context
                        .read<HealthyAlternativesCubit>()
                        .onSearchChanged,
                    onSubmitted: (_) => cubit.loadAlternatives(),
                    textInputAction: TextInputAction.search,
                    maxLength: 200,
                    decoration: InputDecoration(
                      hintText: _searchHint(strings, state.category),
                      prefixIcon: const Icon(Icons.search_rounded),
                      filled: true,
                      fillColor: colors.surface,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.r),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                      counterText: '',
                    ),
                  ),
                ),
                SizedBox(height: 18.h),
                SizedBox(
                  height: 42.h,
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    separatorBuilder: (_, _) => SizedBox(width: 10.w),
                    itemBuilder: (context, index) {
                      final category = _categories[index];
                      final selected = category == state.category;
                      return ChoiceChip(
                        label: Text(_categoryLabel(strings, category)),
                        selected: selected,
                        onSelected: (isSelected) {
                          if (isSelected) cubit.selectCategory(category);
                        },
                        labelStyle: AppTextStyles.font14Medium.copyWith(
                          color: selected ? colors.surface : colors.muted,
                        ),
                        selectedColor: colors.primary700,
                        backgroundColor: colors.surface,
                        side: BorderSide(
                          color: selected ? colors.primary700 : colors.border,
                        ),
                        shape: const StadiumBorder(),
                        showCheckmark: false,
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                      );
                    },
                  ),
                ),
                SizedBox(height: 14.h),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () => cubit.loadAlternatives(forceRefresh: true),
                    child: alternativesContent,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _scrollableStatusContent({required Widget child}) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(child: child),
        ),
      ),
    );
  }
}
