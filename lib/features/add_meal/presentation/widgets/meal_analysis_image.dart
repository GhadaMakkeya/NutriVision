import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/constants/app_assets.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/services/pexels/pexels_image_service.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

/// Displays the user-selected meal photo, a Pexels lookup by [imageQuery],
/// or a local placeholder asset.
class MealAnalysisImage extends StatelessWidget {
  const MealAnalysisImage({
    required this.imagePath,
    this.imageQuery,
    this.height = 190,
    this.borderRadius = 16,
    this.horizontalInset = 0,
    this.showFrameBorder = false,
    super.key,
  });

  final String? imagePath;
  final String? imageQuery;
  final double height;
  final double borderRadius;
  final double horizontalInset;
  final bool showFrameBorder;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final hasFile = imagePath != null && imagePath!.trim().isNotEmpty;
    final hasQuery = imageQuery != null && imageQuery!.trim().isNotEmpty;

    Widget content;
    if (hasFile) {
      content = Image.file(
        File(imagePath!),
        width: double.infinity,
        height: height.h,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.high,
        errorBuilder: (_, _, _) => const _LocalPlaceholderAsset(),
      );
    } else if (hasQuery) {
      content = PexelsQueryImage(
        query: imageQuery!,
        width: double.infinity,
        height: height.h,
      );
    } else {
      content = const _LocalPlaceholderAsset();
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

/// Fetches a meal photo from Pexels for [query] and renders it with
/// [CachedNetworkImage], falling back to a local placeholder asset on failure.
class PexelsQueryImage extends StatefulWidget {
  const PexelsQueryImage({
    required this.query,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    super.key,
  });

  final String query;
  final double? width;
  final double? height;
  final BoxFit fit;

  @override
  State<PexelsQueryImage> createState() => _PexelsQueryImageState();
}

class _PexelsQueryImageState extends State<PexelsQueryImage> {
  late Future<String?> _urlFuture;

  @override
  void initState() {
    super.initState();
    _urlFuture = _fetchUrl();
  }

  @override
  void didUpdateWidget(covariant PexelsQueryImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.query != widget.query) {
      _urlFuture = _fetchUrl();
    }
  }

  Future<String?> _fetchUrl() {
    if (!getIt.isRegistered<PexelsImageService>()) {
      return Future.value(null);
    }
    return getIt<PexelsImageService>().fetchImageUrl(widget.query);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: _urlFuture,
      builder: (context, snapshot) {
        final url = snapshot.data;
        if (url == null || url.isEmpty) {
          return _LocalPlaceholderAsset(
            width: widget.width,
            height: widget.height,
            fit: widget.fit,
          );
        }

        return CachedNetworkImage(
          imageUrl: url,
          width: widget.width,
          height: widget.height,
          fit: widget.fit,
          placeholder: (_, _) => _LocalPlaceholderAsset(
            width: widget.width,
            height: widget.height,
            fit: widget.fit,
          ),
          errorWidget: (_, _, _) => _LocalPlaceholderAsset(
            width: widget.width,
            height: widget.height,
            fit: widget.fit,
          ),
        );
      },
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
            PositionedDirectional(
              top: 12.h,
              end: 12.w,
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
