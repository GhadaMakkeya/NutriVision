import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/presentation/models/meal_result_args.dart';
import 'package:nutrivision/generated/l10n.dart';

class MealResultSaveButton extends StatelessWidget {
  const MealResultSaveButton({super.key, 
    required this.analysis,
    required this.args,
    required this.imagePath,
    required this.imageUrl,
    required this.isAlternative,
  });

  final MealAnalysis analysis;
  final MealResultArgs? args;
  final String? imagePath;
  final String? imageUrl;
  final bool isAlternative;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isDark = context.isDarkMode;
    return AppButton(
      label: S.of(context).saveMeal,
      backgroundColor: isDark ? colors.primary700 : colors.primary800,
      textColor: isDark ? colors.text : colors.surface,
      borderRadius: 28,
      height: 52,
      onPressed: () => context.push(
        Routes.mealDetailsScreen,
        extra: MealResultArgs(
          analysis: analysis,
          imagePath: imagePath,
          imageUrl: imageUrl,
          imageSourceUrl: analysis.imageSourceUrl.isNotEmpty
              ? analysis.imageSourceUrl
              : args?.imageSourceUrl,
          isAlternative: isAlternative,
        ),
      ),
    );
  }
}