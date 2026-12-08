import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/data/services/meal_analysis_service.dart';
import 'package:nutrivision/features/add_meal/presentation/models/meal_result_args.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_analysis_image.dart';
import 'package:nutrivision/features/healthy_alternatives/data/models/alternative_suggestion.dart';
import 'package:nutrivision/generated/l10n.dart';

class HealthyAlternativesScreen extends StatefulWidget {
  const HealthyAlternativesScreen({super.key});

  @override
  State<HealthyAlternativesScreen> createState() =>
      _HealthyAlternativesScreenState();
}

class _HealthyAlternativesScreenState extends State<HealthyAlternativesScreen> {
  static const _categories = ['snacks', 'meals', 'ingredients'];

  final TextEditingController _searchController = TextEditingController();
  Timer? _searchDebounce;
  HealthyAlternativesResponse? _response;
  String _category = 'snacks';
  String? _errorMessage;
  int _requestId = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadAlternatives();
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadAlternatives() async {
    final requestId = ++_requestId;
    setState(() {
      _loading = true;
      _errorMessage = null;
      _response = null;
    });
    try {
      final response = await getIt<MealAnalysisService>()
          .fetchHealthyAlternatives(
            category: _category,
            query: _searchController.text.trim(),
            limit: 10,
          );
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _response = response;
        _loading = false;
      });
    } on MealAnalysisException catch (error) {
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _errorMessage = error.serverMessage;
        _loading = false;
      });
    } catch (_) {
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _errorMessage = null;
        _loading = false;
      });
    }
  }

  void _onSearchChanged(String _) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      const Duration(milliseconds: 350),
      _loadAlternatives,
    );
  }

  Future<void> _openPreferences() async {
    final changed = await context.push<bool>(Routes.dietaryPreferencesScreen);
    if (changed == true) _loadAlternatives();
  }

  String _categoryLabel(S strings, String category) => switch (category) {
    'snacks' => strings.snacksTab,
    'meals' => strings.mealsTab,
    'ingredients' => strings.ingredientsTab,
    _ => category,
  };

  String _searchHint(S strings) => switch (_category) {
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
    final strings = S.of(context);
    final colors = context.customAppColors;
    final response = _response;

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
                onChanged: _onSearchChanged,
                textInputAction: TextInputAction.search,
                maxLength: 200,
                decoration: InputDecoration(
                  hintText: _searchHint(strings),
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
                  final selected = category == _category;
                  return ChoiceChip(
                    label: Text(_categoryLabel(strings, category)),
                    selected: selected,
                    onSelected: (_) {
                      if (_category == category) return;
                      setState(() => _category = category);
                      _loadAlternatives();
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
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _errorMessage != null || response == null
                  ? _buildError(context, strings)
                  : response.items.isEmpty
                  ? Center(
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
                    )
                  : ListView(
                      padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 24.h),
                      children: [
                        for (final item in response.items) ...[
                          _AlternativeListTile(
                            item: item,
                            onTap: () => _openAlternative(item),
                          ),
                          SizedBox(height: 12.h),
                        ],
                        if (response.mindfulTip.isNotEmpty) ...[
                          SizedBox(height: 4.h),
                          _MindfulTipCard(
                            title: strings.mindfulSwapTip,
                            tip: response.mindfulTip,
                          ),
                        ],
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context, S strings) {
    final colors = context.customAppColors;
    final message = _errorMessage?.trim();
    return Center(
      child: Padding(
        padding: EdgeInsets.all(28.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_rounded, size: 36.r, color: colors.muted),
            SizedBox(height: 10.h),
            Text(
              message == null || message.isEmpty
                  ? strings.alternativesLoadError
                  : message,
              textAlign: TextAlign.center,
              style: AppTextStyles.font14Regular.copyWith(color: colors.muted),
            ),
            SizedBox(height: 10.h),
            TextButton.icon(
              onPressed: _loadAlternatives,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(strings.retry),
            ),
          ],
        ),
      ),
    );
  }
}

class _AlternativeListTile extends StatelessWidget {
  const _AlternativeListTile({required this.item, required this.onTap});

  final AlternativeSuggestion item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final strings = S.of(context);
    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(22.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22.r),
        child: Container(
          constraints: BoxConstraints(minHeight: 100.h),
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22.r),
            border: Border.all(color: colors.border.withValues(alpha: 0.55)),
          ),
          child: Row(
            children: [
              ClipOval(
                child: FoodPhotoImage(
                  imageUrl: item.imageUrl,
                  width: 74.r,
                  height: 74.r,
                ),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.font16Bold.copyWith(
                        color: colors.text,
                      ),
                    ),
                    if (item.subtitle.isNotEmpty) ...[
                      SizedBox(height: 3.h),
                      Text(
                        item.subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.font14Regular.copyWith(
                          color: colors.muted,
                        ),
                      ),
                    ],
                    if (item.estimatedCalories > 0) ...[
                      SizedBox(height: 3.h),
                      Text(
                        strings.caloriesWithUnit(
                          item.estimatedCalories.toString(),
                        ),
                        style: AppTextStyles.font12Regular.copyWith(
                          color: colors.muted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Icon(Icons.chevron_right_rounded, color: colors.muted),
            ],
          ),
        ),
      ),
    );
  }
}

class _MindfulTipCard extends StatelessWidget {
  const _MindfulTipCard({required this.title, required this.tip});

  final String title;
  final String tip;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    return Container(
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: colors.primary100,
        borderRadius: BorderRadius.circular(22.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(9.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.primary500,
            ),
            child: Icon(Icons.eco_outlined, color: colors.surface, size: 23.r),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.font16Bold.copyWith(color: colors.text),
                ),
                SizedBox(height: 4.h),
                Text(
                  tip,
                  style: AppTextStyles.font14Regular.copyWith(
                    color: colors.text,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
