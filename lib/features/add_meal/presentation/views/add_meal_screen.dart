import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/common/widgets/app_text_form_field.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/localization/failure_localization.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/generated/l10n.dart';
import '../cubit/add_meal_cubit.dart';
import '../cubit/add_meal_state.dart';
import '../models/meal_result_args.dart';
import '../widgets/add_meal_error_banner.dart';
import '../widgets/image_picker_bottom_sheet.dart';
import '../widgets/selected_image_preview.dart';

class AddMealScreen extends StatelessWidget {
  const AddMealScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AddMealCubit>(),
      child: const _AddMealView(),
    );
  }
}

class _AddMealView extends StatefulWidget {
  const _AddMealView();

  @override
  State<_AddMealView> createState() => _AddMealViewState();
}

class _AddMealViewState extends State<_AddMealView> {
  late final TextEditingController _descriptionController;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _descriptionController = TextEditingController();
    _descriptionController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    final hasText = _descriptionController.text.trim().isNotEmpty;
    if (hasText != _hasText) {
      setState(() {
        _hasText = hasText;
      });
    }
  }

  @override
  void dispose() {
    _descriptionController.removeListener(_onTextChanged);
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    context.read<AddMealCubit>().analyzeMeal(
          description: _descriptionController.text,
        );
  }

  void _showPickerBottomSheet() {
    ImagePickerBottomSheet.show(
      context,
      onSourceSelected: (source) {
        context.read<AddMealCubit>().pickImage(source);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;

    return BlocListener<AddMealCubit, AddMealState>(
      listener: (context, state) {
        if (state is AddMealSuccess) {
          final analysis = state.analysis;
          final imagePath = state.imagePath;

          // Reset cubit state so navigating back doesn't re-trigger navigation
          context.read<AddMealCubit>().resetStateAfterNavigation();

          context.push(
            Routes.mealResultScreen,
            extra: MealResultArgs(
              analysis: analysis,
              imagePath: imagePath,
            ),
          );
        } else if (state is AddMealNotFood) {
          AppSnackBar.showInfo(
            context,
            'No food detected, try another photo',
          );
        } else if (state is AddMealFailure) {
          AppSnackBar.showError(
            context,
            state.failure.code.localizedMessage(S.of(context)),
          );
        }
      },
      child: BlocBuilder<AddMealCubit, AddMealState>(
        builder: (context, state) {
          final cubit = context.read<AddMealCubit>();
          final isLoading = state is AddMealLoading;
          final imagePath = cubit.currentImagePath;
          final hasImage = imagePath != null && imagePath.trim().isNotEmpty;
          final isAnalyzeEnabled = (hasImage || _hasText) && !isLoading;

          return Scaffold(
            backgroundColor: colors.background,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              centerTitle: true,
              leading: IconButton(
                icon: Icon(
                  Icons.arrow_back_ios_new,
                  size: 20.r,
                  color: colors.primary900,
                ),
                onPressed: () => context.pop(),
              ),
              title: Text(
                'Add Meal',
                style: AppTextStyles.font18SemiBold.copyWith(
                  color: colors.primary900,
                ),
              ),
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppTextFormField(
                      label: 'Describe your meal',
                      hintText: '(e.g. grilled chicken with rice and vegetables)',
                      controller: _descriptionController,
                      maxLines: 4,
                      enabled: !isLoading,
                    ),
                    if (hasImage) ...[
                      SizedBox(height: 16.h),
                      SelectedImagePreview(
                        imagePath: imagePath,
                        isEnabled: !isLoading,
                        onRemove: () => cubit.removeImage(),
                      ),
                    ],
                    if (state is AddMealFailure) ...[
                      SizedBox(height: 14.h),
                      AddMealErrorBanner(
                        message: state.failure.code.localizedMessage(
                          S.of(context),
                        ),
                        onRetry: _submit,
                      ),
                    ],
                    SizedBox(height: 20.h),
                    AppButton(
                      label: 'Analyze with AI',
                      variant: AppButtonVariant.primary,
                      isLoading: isLoading,
                      onPressed: isAnalyzeEnabled ? _submit : null,
                    ),
                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: colors.divider,
                            thickness: 1,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          child: Text(
                            'or',
                            style: AppTextStyles.font14Regular.copyWith(
                              color: colors.muted,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: colors.divider,
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 14.h),
                    AppButton(
                      label: 'Scan Image',
                      variant: AppButtonVariant.secondary,
                      icon: Icons.camera_alt_outlined,
                      onPressed: isLoading ? null : _showPickerBottomSheet,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
