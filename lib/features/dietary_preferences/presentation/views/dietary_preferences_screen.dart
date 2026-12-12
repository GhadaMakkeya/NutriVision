import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/constants/app_assets.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/features/dietary_preferences/presentation/cubits/dietary_preferences_cubit.dart';
import 'package:nutrivision/features/dietary_preferences/presentation/cubits/dietary_preferences_state.dart';
import 'package:nutrivision/features/dietary_preferences/presentation/widgets/allergy_choice.dart';
import 'package:nutrivision/features/dietary_preferences/presentation/widgets/dietary_choice.dart';
import 'package:nutrivision/generated/l10n.dart';

class DietaryPreferencesScreen extends StatelessWidget {
  const DietaryPreferencesScreen({super.key, this.firstTimeSetup = false});

  final bool firstTimeSetup;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DietaryPreferencesCubit>()..loadPreferences(),
      child: _DietaryPreferencesView(firstTimeSetup: firstTimeSetup),
    );
  }
}

class _DietaryPreferencesView extends StatefulWidget {
  const _DietaryPreferencesView({required this.firstTimeSetup});

  final bool firstTimeSetup;

  @override
  State<_DietaryPreferencesView> createState() =>
      _DietaryPreferencesViewState();
}

class _DietaryPreferencesViewState extends State<_DietaryPreferencesView> {
  static const _dietaryOptions = [
    (
      'vegetarian',
      Icons.eco_outlined,
      AppAssets.imagesFirstTimeSetupIconVegetarian,
    ),
    ('vegan', Icons.spa_outlined, AppAssets.imagesFirstTimeSetupIconVegan),
    (
      'gluten_free',
      Icons.grass_outlined,
      AppAssets.imagesFirstTimeSetupIconGlutenFree,
    ),
    (
      'lactose_free',
      Icons.no_food_outlined,
      AppAssets.imagesFirstTimeSetupIconLactoseFree,
    ),
    (
      'low_sugar',
      Icons.view_in_ar_outlined,
      AppAssets.imagesFirstTimeSetupIconLowSugar,
    ),
    (
      'low_sodium',
      Icons.soup_kitchen_outlined,
      AppAssets.imagesFirstTimeSetupIconLowSodium,
    ),
    (
      'high_protein',
      Icons.fitness_center_outlined,
      AppAssets.imagesFirstTimeSetupIconHighProtein,
    ),
    ('keto', Icons.egg_alt_outlined, AppAssets.imagesFirstTimeSetupIconKeto),
  ];

  static const _allergyOptions = [
    'peanuts',
    'milk',
    'eggs',
    'tree_nuts',
    'soy',
    'other',
  ];

  final TextEditingController _otherAllergyController = TextEditingController();

  @override
  void dispose() {
    _otherAllergyController.dispose();
    super.dispose();
  }

  String _dietLabel(S strings, String key) => switch (key) {
    'vegetarian' => strings.vegetarianDiet,
    'vegan' => strings.veganDiet,
    'gluten_free' => strings.glutenFreeDiet,
    'lactose_free' => strings.lactoseFreeDiet,
    'low_sugar' => strings.lowSugarDiet,
    'low_sodium' => strings.lowSodiumDiet,
    'high_protein' => strings.highProteinDiet,
    'keto' => strings.ketoDiet,
    _ => key,
  };

  String _allergyLabel(S strings, String key) => switch (key) {
    'peanuts' => strings.allergyPeanuts,
    'milk' => strings.allergyMilk,
    'eggs' => strings.allergyEggs,
    'tree_nuts' => strings.allergyTreeNuts,
    'soy' => strings.allergySoy,
    'other' => strings.allergyOther,
    _ => key,
  };

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DietaryPreferencesCubit, DietaryPreferencesState>(
      listener: (context, state) {
        if (_otherAllergyController.text != state.otherAllergy) {
          _otherAllergyController.value = TextEditingValue(
            text: state.otherAllergy,
            selection: TextSelection.collapsed(
              offset: state.otherAllergy.length,
            ),
          );
        }

        final strings = S.of(context);
        if (state.saveStatus ==
            DietaryPreferencesSaveStatus.otherAllergyRequired) {
          AppSnackBar.showError(context, strings.otherAllergyRequired);
        } else if (state.saveStatus == DietaryPreferencesSaveStatus.saved) {
          if (widget.firstTimeSetup) {
            context.go(Routes.dailyCalorieGoalScreen);
          } else {
            context.pop(true);
          }
        } else if (state.saveStatus == DietaryPreferencesSaveStatus.failed) {
          AppSnackBar.showError(context, strings.preferencesSaveError);
        }
      },
      builder: (context, state) {
        final strings = S.of(context);
        final colors = context.customAppColors;

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: !widget.firstTimeSetup,
            leading: widget.firstTimeSetup
                ? null
                : BackButton(onPressed: () => context.pop()),
            title: Text(strings.dietaryPreferencesTitle),
            actions: widget.firstTimeSetup
                ? [
                    Center(
                      child: Container(
                        margin: EdgeInsetsDirectional.only(end: 16.w),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 7.h,
                        ),
                        decoration: BoxDecoration(
                          color: colors.primary100,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          strings.setupStepOneOfTwo,
                          style: AppTextStyles.font12SemiBold.copyWith(
                            color: colors.primary700,
                          ),
                        ),
                      ),
                    ),
                  ]
                : null,
          ),
          body: state.isLoading
              ? const Center(child: CircularProgressIndicator())
              : state.hasLoadError
              ? Center(
                  child: Padding(
                    padding: EdgeInsets.all(28.r),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.cloud_off_rounded,
                          size: 36.r,
                          color: colors.muted,
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          strings.errorUnknown,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.font14Regular.copyWith(
                            color: colors.muted,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        TextButton.icon(
                          onPressed: context
                              .read<DietaryPreferencesCubit>()
                              .loadPreferences,
                          icon: const Icon(Icons.refresh_rounded),
                          label: Text(strings.retry),
                        ),
                      ],
                    ),
                  ),
                )
              : SafeArea(
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          padding: EdgeInsets.fromLTRB(
                            20.w,
                            10.h,
                            20.w,
                            widget.firstTimeSetup ? 20.h : 24.h,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.all(20.r),
                                decoration: BoxDecoration(
                                  color: colors.primary100.withValues(
                                    alpha: 0.55,
                                  ),
                                  borderRadius: BorderRadius.circular(22.r),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      strings.dietaryIntroTitle,
                                      style: AppTextStyles.font20Bold.copyWith(
                                        color: colors.primary400,
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    Text(
                                      strings.dietaryIntroSubtitle,
                                      style: AppTextStyles.font16Regular,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 24.h),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      strings.dietaryPreferencesTitle,
                                      style: AppTextStyles.font18Bold.copyWith(
                                        color: colors.text,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    strings.chooseAny,
                                    style: AppTextStyles.font13Regular.copyWith(
                                      color: colors.muted,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 12.h),
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: _dietaryOptions.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      mainAxisSpacing: 10.h,
                                      crossAxisSpacing: 10.w,
                                      mainAxisExtent: 66.h,
                                    ),
                                itemBuilder: (context, index) {
                                  final option = _dietaryOptions[index];
                                  return DietaryChoice(
                                    label: _dietLabel(strings, option.$1),
                                    icon: option.$2,
                                    iconAsset: option.$3,
                                    selected: state.dietary.contains(option.$1),
                                    onTap: () => context
                                        .read<DietaryPreferencesCubit>()
                                        .toggleDiet(option.$1),
                                  );
                                },
                              ),
                              SizedBox(height: 10.h),
                              Text(
                                strings.dietaryConflictHint,
                                style: AppTextStyles.font13Regular.copyWith(
                                  color: colors.muted,
                                ),
                              ),
                              SizedBox(height: 24.h),
                              Text(
                                strings.foodAllergies,
                                style: AppTextStyles.font18Bold.copyWith(
                                  color: colors.text,
                                ),
                              ),
                              SizedBox(height: 12.h),
                              Wrap(
                                spacing: 8.w,
                                runSpacing: 8.h,
                                children: [
                                  for (final allergy in _allergyOptions)
                                    AllergyChoice(
                                      label: _allergyLabel(strings, allergy),
                                      selected: state.allergies.contains(
                                        allergy,
                                      ),
                                      onTap: () => context
                                          .read<DietaryPreferencesCubit>()
                                          .toggleAllergy(allergy),
                                    ),
                                ],
                              ),
                              if (state.allergies.contains('other')) ...[
                                SizedBox(height: 12.h),
                                TextField(
                                  controller: _otherAllergyController,
                                  onChanged: context
                                      .read<DietaryPreferencesCubit>()
                                      .updateOtherAllergy,
                                  maxLength: 100,
                                  textInputAction: TextInputAction.done,
                                  decoration: InputDecoration(
                                    hintText: strings.otherAllergyHint,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14.r),
                                    ),
                                  ),
                                ),
                              ],
                              SizedBox(height: 12.h),
                              Text(
                                strings.allergySafetyHint,
                                style: AppTextStyles.font13Regular.copyWith(
                                  color: colors.muted,
                                ),
                              ),
                              if (!widget.firstTimeSetup) ...[
                                SizedBox(height: 28.h),
                                AppButton(
                                  label: strings.savePreferences,
                                  isLoading: state.isSaving,
                                  backgroundColor: colors.primary700,
                                  textColor: colors.surface,
                                  borderRadius: 28,
                                  height: 54,
                                  onPressed: context
                                      .read<DietaryPreferencesCubit>()
                                      .save,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      if (widget.firstTimeSetup)
                        Padding(
                          padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 14.h),
                          child: AppButton(
                            label: strings.dietarySetupContinue,
                            isLoading: state.isSaving,
                            backgroundColor: colors.primary700,
                            textColor: colors.surface,
                            borderRadius: 28,
                            height: 54,
                            onPressed: context
                                .read<DietaryPreferencesCubit>()
                                .save,
                          ),
                        ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
