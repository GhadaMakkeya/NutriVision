import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

/// Displays the user-selected meal photo with rounded corners and fallback UI.
class MealAnalysisImage extends StatelessWidget {
  const MealAnalysisImage({
    required this.imagePath,
    this.height = 190,
    this.borderRadius = 16,
    this.horizontalInset = 0,
    this.showFrameBorder = false,
    super.key,
  });

  final String? imagePath;
  final double height;
  final double borderRadius;
  final double horizontalInset;
  final bool showFrameBorder;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final hasImage = imagePath != null && imagePath!.trim().isNotEmpty;

    Widget content;
    if (!hasImage) {
      content = const _ImagePlaceholder();
    } else {
      content = Image.file(
        File(imagePath!),
        width: double.infinity,
        height: height.h,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.high,
        errorBuilder: (_, _, _) => const _ImagePlaceholder(),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalInset.w),
      child: Container(
        width: double.infinity,
        height: height.h,
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(borderRadius.r),
          border: Border.all(
            color: colors.border,
            width: showFrameBorder ? 3.r : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: colors.text.withValues(alpha: 0.05),
              blurRadius: 12.r,
              offset: Offset(0, 4.h),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(
            (showFrameBorder ? borderRadius - 2 : borderRadius).r,
          ),
          child: content,
        ),
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    final appColors = context.customAppColors;
    return Container(
      color: appColors.surface,
      alignment: Alignment.center,
      child: Icon(
        Icons.restaurant_menu_rounded,
        size: 44.r,
        color: appColors.muted,
      ),
    );
  }
}

/// Opens a fullscreen zoomable preview of the selected meal image.
Future<void> showFullscreenMealImage(
  BuildContext context,
  String imagePath,
) {
  final colors = context.customAppColors;
  return showDialog<void>(
    context: context,
    barrierColor: colors.text.withValues(alpha: 0.9),
    builder: (dialogContext) => Dialog.fullscreen(
      backgroundColor: Colors.transparent,
      child: SafeArea(
        child: Stack(
          children: [
            Center(
              child: InteractiveViewer(
                minScale: 0.8,
                maxScale: 4,
                child: Padding(
                  padding: EdgeInsets.all(16.r),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16.r),
                    child: Image.file(
                      File(imagePath),
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                      errorBuilder: (_, _, _) => Icon(
                        Icons.broken_image_outlined,
                        size: 48.r,
                        color: colors.surface,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 12.h,
              right: 12.w,
              child: IconButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                style: IconButton.styleFrom(
                  backgroundColor: colors.surface.withValues(alpha: 0.9),
                ),
                icon: Icon(
                  Icons.close,
                  size: 22.r,
                  color: colors.text,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
