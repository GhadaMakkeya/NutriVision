import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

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

    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: double.infinity,
            height: 180.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: colors.border),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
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
          ),
          if (isEnabled)
            Positioned(
              top: 8.h,
              right: 8.w,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  padding: EdgeInsets.all(6.r),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.close,
                    size: 18.r,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
