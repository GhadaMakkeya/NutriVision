import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/constants/app_assets.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Displays the user-selected meal photo or the workflow-provided photo URL.
class MealAnalysisImage extends StatelessWidget {
  const MealAnalysisImage({
    required this.imagePath,
    this.imageUrl,
    this.height = 190,
    this.borderRadius = 16,
    this.horizontalInset = 0,
    this.showFrameBorder = false,
    super.key,
  });

  final String? imagePath;
  final String? imageUrl;
  final double height;
  final double borderRadius;
  final double horizontalInset;
  final bool showFrameBorder;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final hasFile = imagePath != null && imagePath!.trim().isNotEmpty;
    Widget content;
    if (hasFile) {
      content = Image.file(
        File(imagePath!),
        width: double.infinity,
        height: height.h,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.high,
        frameBuilder: (_, child, frame, wasSynchronouslyLoaded) {
          if (wasSynchronouslyLoaded || frame != null) return child;
          return _ImageShimmerPlaceholder(height: height.h);
        },
        errorBuilder: (_, _, _) => const _LocalPlaceholderAsset(),
      );
    } else {
      content = FoodPhotoImage(
        imageUrl: imageUrl,
        width: double.infinity,
        height: height.h,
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

/// Renders a photo URL returned by the nutrition workflow. When the workflow
/// has no usable URL, the app shows its local placeholder rather than querying
/// a client-side stock-photo API.
class FoodPhotoImage extends StatelessWidget {
  const FoodPhotoImage({
    this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    super.key,
  });

  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl?.trim() ?? '';
    if (url.startsWith('https://')) {
      return CachedNetworkImage(
        key: ValueKey(url),
        imageUrl: url,
        width: width,
        height: height,
        fit: fit,
        fadeInDuration: Duration.zero,
        fadeOutDuration: Duration.zero,
        placeholderFadeInDuration: Duration.zero,
        placeholder: (_, _) => _ImageShimmerPlaceholder(height: height),
        errorWidget: (_, _, _) => _fallback(),
      );
    }
    return _fallback();
  }

  Widget _fallback() {
    return _LocalPlaceholderAsset(width: width, height: height, fit: fit);
  }
}

class _ImageShimmerPlaceholder extends StatelessWidget {
  const _ImageShimmerPlaceholder({this.height});

  final double? height;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: Bone(height: height, borderRadius: BorderRadius.circular(12.r)),
    );
  }
}

class _LocalPlaceholderAsset extends StatelessWidget {
  const _LocalPlaceholderAsset({
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  final double? width;
  final double? height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppAssets.imagesSplashSalad,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, _, _) {
        final colors = context.customAppColors;
        return Container(
          width: width,
          height: height,
          color: colors.surface,
          alignment: Alignment.center,
          child: Icon(
            Icons.restaurant_menu_rounded,
            size: 36.r,
            color: colors.muted,
          ),
        );
      },
    );
  }
}

/// Opens a fullscreen zoomable preview of the selected meal image.
Future<void> showFullscreenMealImage(BuildContext context, String imagePath) {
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
            PositionedDirectional(
              top: 12.h,
              end: 12.w,
              child: IconButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                style: IconButton.styleFrom(
                  backgroundColor: colors.surface.withValues(alpha: 0.9),
                ),
                icon: Icon(Icons.close, size: 22.r, color: colors.text),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
