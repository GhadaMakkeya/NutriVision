import 'package:flutter/material.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/generated/l10n.dart';

class MealResultSaveButton extends StatelessWidget {
  const MealResultSaveButton({
    super.key,
    required this.isSaving,
    required this.isSaved,
    required this.onSave,
  });

  final bool isSaving;
  final bool isSaved;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isDark = context.isDarkMode;
    return AppButton(
      label: isSaved ? S.of(context).mealSaved : S.of(context).saveMeal,
      backgroundColor: isDark ? colors.primary700 : colors.primary800,
      textColor: isDark ? colors.text : colors.surface,
      borderRadius: 28,
      height: 52,
      isLoading: isSaving,
      onPressed: (isSaving || isSaved) ? null : onSave,
    );
  }
}