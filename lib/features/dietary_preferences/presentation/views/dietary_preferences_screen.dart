import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/features/dietary_preferences/presentation/cubits/dietary_preferences_cubit.dart';
import 'package:nutrivision/features/dietary_preferences/presentation/cubits/dietary_preferences_state.dart';
import 'package:nutrivision/features/dietary_preferences/presentation/models/dietary_preference_option.dart';
import 'package:nutrivision/features/dietary_preferences/presentation/widgets/allergy_choice.dart';
import 'package:nutrivision/features/dietary_preferences/presentation/widgets/dietary_choice.dart';
import 'package:nutrivision/generated/l10n.dart';

class DietaryPreferencesScreen extends StatelessWidget {
  const DietaryPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DietaryPreferencesCubit>()..loadPreferences(),
      child: const _DietaryPreferencesView(),
    );
  }
}

class _DietaryPreferencesView extends StatefulWidget {
  const _DietaryPreferencesView();

  @override
  State<_DietaryPreferencesView> createState() =>
      _DietaryPreferencesViewState();
}

class _DietaryPreferencesViewState extends State<_DietaryPreferencesView> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DietaryPreferencesCubit, DietaryPreferencesState>(
      listener: (context, state) {
        final strings = S.of(context);
        if (state.saveStatus ==
            DietaryPreferencesSaveStatus.otherAllergyRequired) {
          AppSnackBar.showError(context, strings.otherAllergyRequired);
        } else if (state.saveStatus == DietaryPreferencesSaveStatus.saved) {
          context.pop(true);
        } else if (state.saveStatus == DietaryPreferencesSaveStatus.failed) {
          AppSnackBar.showError(context, strings.preferencesSaveError);
        }
      },
      builder: (context, state) {
        final strings = S.of(context);
        final colors = context.customAppColors;

        return Scaffold(
          appBar: AppBar(
            leading: BackButton(onPressed: () => context.pop()),
            title: Text(strings.dietaryPreferencesTitle),
          ),
          body: state.isLoading
              ? const Center(child: CircularProgressIndicator())
              : SafeArea(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 24.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(20.r),
                          decoration: BoxDecoration(
                            color: colors.primary100.withValues(alpha: 0.55),
                            borderRadius: BorderRadius.circular(22.r),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                strings.dietaryIntroTitle,
                                style: AppTextStyles.font20Bold.copyWith(
                                  color: colors.primary800,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                strings.dietaryIntroSubtitle,
                                style: AppTextStyles.font16Regular.copyWith(
                                  color: colors.muted,
                                  height: 1.45,
                                ),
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
                          itemCount: DietaryPreferenceOption.values.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 10.h,
                                crossAxisSpacing: 10.w,
                                mainAxisExtent: 66.h,
                              ),
                          itemBuilder: (context, index) {
                            final option =
                                DietaryPreferenceOption.values[index];
                            return DietaryChoice(
                              label: option.label(strings),
                              icon: option.icon,
                              selected: state.dietary.contains(option.value),
                              onTap: () => context
                                  .read<DietaryPreferencesCubit>()
                                  .toggleDiet(option.value),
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
                            for (final allergy
                                in AllergyPreferenceOption.values)
                              AllergyChoice(
                                label: allergy.label(strings),
                                selected: state.allergies.contains(
                                  allergy.value,
                                ),
                                onTap: () => context
                                    .read<DietaryPreferencesCubit>()
                                    .toggleAllergy(allergy.value),
                              ),
                          ],
                        ),
                        if (state.allergies.contains('other')) ...[
                          SizedBox(height: 12.h),
                          TextFormField(
                            initialValue: state.otherAllergy,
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
                    ),
                  ),
                ),
        );
      },
    );
  }
}
