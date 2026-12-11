import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/localization/failure_localization.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/features/add_meal/presentation/cubit/meal_result_cubit.dart';
import 'package:nutrivision/features/add_meal/presentation/cubit/meal_result_state.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_app_bar.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_body.dart';
import 'package:nutrivision/generated/l10n.dart';

import '../models/meal_result_args.dart';

class MealResultScreen extends StatelessWidget {
  const MealResultScreen({this.args, super.key});

  final MealResultArgs? args;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<MealResultCubit>()
        ..initialize(
          analysis: args?.analysis,
          isAlternative: args?.isAlternative ?? false,
        ),
      child: _MealResultView(args: args),
    );
  }
}

class _MealResultView extends StatelessWidget {
  const _MealResultView({required this.args});

  final MealResultArgs? args;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MealResultCubit, MealResultState>(
      listenWhen: (previous, current) =>
          (!previous.isSaved && current.isSaved) ||
          (previous.saveFailure != current.saveFailure &&
              current.saveFailure != null),
      listener: (context, state) {
        if (state.isSaved) {
          AppSnackBar.showSuccess(context, S.of(context).mealSavedSuccess);
        } else if (state.saveFailure != null) {
          AppSnackBar.showError(
            context,
            state.saveFailure!.customMessage ??
                state.saveFailure!.code.localizedMessage(S.of(context)),
          );
        }
      },
      builder: (context, state) {
        final isAlternative = args?.isAlternative ?? false;
        final imagePath = isAlternative ? null : args?.imagePath;
        final hasLocalImage =
            imagePath != null && imagePath.trim().isNotEmpty;
        final imageUrl = context.read<MealResultCubit>().resolveImageUrl(
          argumentImageUrl: args?.imageUrl,
          isAlternative: isAlternative,
        );

        return Scaffold(
          appBar: MealResultAppBar(imagePath: imagePath),
          body: SafeArea(
            child: MealResultBody(
              analysis: state.analysis,
              alternativePreview: args?.analysis,
              args: args,
              imagePath: imagePath,
              imageUrl: imageUrl,
              isAlternative: isAlternative,
              isAnalyzingAlternative: state.isAnalyzingAlternative,
              alternativeFailure: state.alternativeFailure,
              onRetryAlternative: () =>
                  context.read<MealResultCubit>().retryAlternative(),
              isSaving: state.isSaving,
              isSaved: state.isSaved,
              onSave: () => context.read<MealResultCubit>().saveMeal(
                imagePath: imagePath,
                imageUrl: hasLocalImage ? null : imageUrl,
              ),
            ),
          ),
        );
      },
    );
  }
}
