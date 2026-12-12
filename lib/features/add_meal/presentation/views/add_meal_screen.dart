import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/common/widgets/app_text_form_field.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/core/localization/failure_localization.dart';
import 'package:nutrivision/core/quick_actions/launcher_quick_actions.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/generated/l10n.dart';
import '../cubit/add_meal_cubit.dart';
import '../cubit/add_meal_state.dart';
import '../models/meal_result_args.dart';
import '../widgets/add_meal_error_banner.dart';
import '../widgets/image_picker_bottom_sheet.dart';
import '../widgets/meal_image_input_section.dart';
import '../widgets/meal_input_mode_selector.dart';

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

  @override
  void initState() {
    super.initState();
    _descriptionController = TextEditingController();
  }

  @override
  void dispose() {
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
    final strings = S.of(context);

    return BlocConsumer<AddMealCubit, AddMealState>(
      listener: (context, state) {
        if (state is AddMealSuccess) {
          final analysis = state.analysis;
          final imagePath = state.imagePath;

          AppSnackBar.showSuccess(context, strings.mealAnalyzedSuccess);

          // Reset cubit state so navigating back doesn't re-trigger navigation.
          context.read<AddMealCubit>().resetStateAfterNavigation();

          context.push(
            Routes.mealResultScreen,
            extra: MealResultArgs(
              analysis: analysis,
              imagePath: imagePath,
            ),
          );
        } else if (state is AddMealFailure) {
          AppSnackBar.showError(
            context,
            state.failure.customMessage ??
                state.failure.code.localizedMessage(strings),
          );
        }
      },
      builder: (context, state) {
        final cubit = context.read<AddMealCubit>();
        final isLoading = state is AddMealLoading;
        final inputMethod = state.inputMethod;
        final imagePath = state.imagePath;
        final launchedFromShortcut =
            LauncherQuickActions.isShortcutNavigation(context);
        final canPop = GoRouter.maybeOf(context)?.canPop() ??
            Navigator.of(context).canPop();

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: canPop || launchedFromShortcut
                ? BackButton(
                    onPressed: () {
                      if (launchedFromShortcut) {
                        GoRouter.of(context).go(Routes.mainNavScreen);
                        return;
                      }
                      final router = GoRouter.maybeOf(context);
                      if (router != null && router.canPop()) {
                        router.pop();
                      } else {
                        Navigator.of(context).maybePop();
                      }
                    },
                  )
                : null,
            title: Text(strings.addMealTitle),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MealInputModeSelector(
                    selectedMethod: inputMethod,
                    isEnabled: !isLoading,
                    onChanged: cubit.selectInputMethod,
                  ),
                  SizedBox(height: 20.h),
                  if (inputMethod == MealInputMethod.text)
                    AppTextFormField(
                      label: strings.describeMealLabel,
                      hintText: strings.describeMealHint,
                      controller: _descriptionController,
                      maxLines: 4,
                      enabled: !isLoading,
                      onChanged: (_) => cubit.clearValidationError(),
                    )
                  else
                    MealImageInputSection(
                      imagePath: imagePath,
                      isEnabled: !isLoading,
                      onPickImage: _showPickerBottomSheet,
                      onRemoveImage: cubit.removeImage,
                    ),
                  if (state is AddMealFailure) ...[
                    SizedBox(height: 14.h),
                    AddMealErrorBanner(
                      message: state.failure.customMessage ??
                          state.failure.code.localizedMessage(strings),
                      onRetry: state.failure.code ==
                                  FailureCode.mealDescriptionRequired ||
                              state.failure.code ==
                                  FailureCode.mealImageRequired
                          ? null
                          : _submit,
                    ),
                  ],
                  SizedBox(height: 24.h),
                  AppButton(
                    label: strings.analyzeWithAi,
                    variant: AppButtonVariant.primary,
                    isLoading: isLoading,
                    onPressed: isLoading ? null : _submit,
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
