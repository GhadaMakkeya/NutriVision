import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/generated/l10n.dart';

class SelectedImagePreview extends StatelessWidget {
  const SelectedImagePreview({
    required this.imagePath,
    required this.onRemove,
    this.isEnabled = true,
    super.key,
  });

  final String imagePath;
  final VoidCallback onRemove;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final strings = S.of(context);

    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 180.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: colors.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.file(
            File(imagePath),
            width: double.infinity,
            height: 180.h,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Center(
              child: Icon(
                Icons.broken_image_outlined,
                size: 40.r,
                color: colors.muted,
              ),
            ),
          ),
        ),
        if (isEnabled)
          PositionedDirectional(
            top: 8.h,
            end: 8.w,
            child: IconButton.filled(
              tooltip: strings.removePhoto,
              onPressed: onRemove,
              style: IconButton.styleFrom(
                backgroundColor: colors.text.withValues(alpha: 0.65),
                foregroundColor: colors.surface,
                minimumSize: Size.square(32.r),
                padding: EdgeInsets.all(6.r),
              ),
              icon: Icon(Icons.close, size: 18.r),
            ),
          ),
      ],
    );
  }
}
