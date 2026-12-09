import 'package:flutter/material.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/presentation/models/meal_result_args.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_alternative_failure.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_alternative_loading.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_content.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_empty_state.dart';

class MealResultBody extends StatelessWidget {
  const MealResultBody({super.key, 
    required this.analysis,
    required this.alternativePreview,
    required this.args,
    required this.imagePath,
    required this.imageUrl,
    required this.isAlternative,
    required this.isAnalyzingAlternative,
    required this.alternativeFailure,
    required this.onRetryAlternative,
    required this.isSaving,
    required this.isSaved,
    required this.onSave,
  });

  final MealAnalysis? analysis;
  final MealAnalysis? alternativePreview;
  final MealResultArgs? args;
  final String? imagePath;
  final String? imageUrl;
  final bool isAlternative;
  final bool isAnalyzingAlternative;
  final AppFailure? alternativeFailure;
  final VoidCallback onRetryAlternative;
  final bool isSaving;
  final bool isSaved;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    if (isAnalyzingAlternative) {
      return MealResultAlternativeLoading(
        analysis: alternativePreview,
        imageUrl: imageUrl,
      );
    }
    if (alternativeFailure != null) {
      return MealResultAlternativeFailure(
        failure: alternativeFailure!,
        onRetry: onRetryAlternative,
      );
    }
    if (analysis == null) return const MealResultEmptyState();

    return LayoutBuilder(
      builder: (context, constraints) => MealResultContent(
        analysis: analysis!,
        args: args,
        imagePath: imagePath,
        imageUrl: imageUrl,
        isAlternative: isAlternative,
        availableHeight: constraints.maxHeight,
        isSaving: isSaving,
        isSaved: isSaved,
        onSave: onSave,
      ),
    );
  }
}