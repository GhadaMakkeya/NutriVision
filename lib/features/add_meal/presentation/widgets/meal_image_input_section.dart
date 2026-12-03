import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/generated/l10n.dart';
import 'selected_image_preview.dart';

/// Displays either the selected meal image preview or a prompt card to pick/capture one.
class MealImageInputSection extends StatelessWidget {
  const MealImageInputSection({
    required this.imagePath,
    required this.onPickImage,
    required this.onRemoveImage,
    this.isEnabled = true,
    super.key,
  });

  final String? imagePath;
  final VoidCallback onPickImage;
  final VoidCallback onRemoveImage;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final theme = Theme.of(context);
    final colors = context.customAppColors;
    final isDark = theme.brightness == Brightness.dark;
    final hasImage = imagePath != null && imagePath!.trim().isNotEmpty;

    if (hasImage) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SelectedImagePreview(
            imagePath: imagePath!,
            isEnabled: isEnabled,
            onRemove: onRemoveImage,
          ),
          SizedBox(height: 12.h),
          AppButton(
            label: strings.changePhoto,
            variant: AppButtonVariant.secondary,
            icon: Icons.photo_camera_outlined,
            onPressed: isEnabled ? onPickImage : null,
          ),
        ],
      );
    }

    return Card(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        child: Column(
          children: [
            CircleAvatar(
              radius: 28.r,
              backgroundColor: isDark ? colors.primary800 : colors.primary100,
              child: Icon(
                Icons.add_a_photo_outlined,
                size: 26.r,
                color: isDark ? colors.primary200 : colors.primary700,
              ),
            ),
            SizedBox(height: 14.h),
            Text(
              strings.mealPhotoPromptTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleSmall,
            ),
            SizedBox(height: 6.h),
            Text(
              strings.mealPhotoPromptSubtitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(color: colors.muted),
            ),
            SizedBox(height: 16.h),
            AppButton(
              label: strings.scanImage,
              variant: AppButtonVariant.secondary,
              icon: Icons.camera_alt_outlined,
              onPressed: isEnabled ? onPickImage : null,
            ),
          ],
        ),
      ),
    );
  }
}
