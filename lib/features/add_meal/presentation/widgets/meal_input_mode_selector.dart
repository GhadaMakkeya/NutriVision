import 'package:flutter/material.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/generated/l10n.dart';
import '../cubit/add_meal_state.dart';

/// Mutually exclusive segmented switcher between text description and image input.
class MealInputModeSelector extends StatelessWidget {
  const MealInputModeSelector({
    required this.selectedMethod,
    required this.onChanged,
    this.isEnabled = true,
    super.key,
  });

  final MealInputMethod selectedMethod;
  final ValueChanged<MealInputMethod> onChanged;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final colors = context.customAppColors;
    final isDark = context.isDarkMode;

    return SegmentedButton<MealInputMethod>(
      segments: [
        ButtonSegment<MealInputMethod>(
          value: MealInputMethod.text,
          icon: const Icon(Icons.edit_note_rounded),
          label: Text(strings.mealInputTextTab),
        ),
        ButtonSegment<MealInputMethod>(
          value: MealInputMethod.image,
          icon: const Icon(Icons.camera_alt_outlined),
          label: Text(strings.mealInputImageTab),
        ),
      ],
      selected: {selectedMethod},
      onSelectionChanged: isEnabled
          ? (selection) {
              if (selection.isNotEmpty) {
                onChanged(selection.first);
              }
            }
          : null,
      showSelectedIcon: false,
      style: SegmentedButton.styleFrom(
        selectedBackgroundColor:
            isDark ? colors.primary700 : colors.primary100,
        selectedForegroundColor:
            isDark ? colors.text : colors.primary800,
        backgroundColor: colors.surface,
        foregroundColor: colors.muted,
        side: BorderSide(color: colors.border),
      ),
    );
  }
}
