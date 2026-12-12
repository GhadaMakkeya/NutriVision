import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ChatHistoryLoading extends StatelessWidget {
  const ChatHistoryLoading({super.key, required this.semanticLabel});

  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;

    return Semantics(
      liveRegion: true,
      label: semanticLabel,
      child: ExcludeSemantics(
        child: Skeletonizer(
          enabled: true,
          ignorePointers: true,
          child: ListView(
            reverse: true,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            children: [
              _SkeletonBubble(
                alignment: AlignmentDirectional.centerStart,
                width: 210.w,
                colors: colors,
              ),
              _SkeletonBubble(
                alignment: AlignmentDirectional.centerEnd,
                width: 170.w,
                colors: colors,
              ),
              _SkeletonBubble(
                alignment: AlignmentDirectional.centerStart,
                width: 250.w,
                colors: colors,
              ),
              _SkeletonBubble(
                alignment: AlignmentDirectional.centerEnd,
                width: 195.w,
                colors: colors,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SkeletonBubble extends StatelessWidget {
  const _SkeletonBubble({
    required this.alignment,
    required this.width,
    required this.colors,
  });

  final AlignmentGeometry alignment;
  final double width;
  final CustomAppColors colors;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Container(
        width: width,
        margin: EdgeInsets.symmetric(vertical: 5.h),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: colors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 8.h, color: colors.border),
            SizedBox(height: 7.h),
            FractionallySizedBox(
              widthFactor: 0.68,
              alignment: AlignmentDirectional.centerStart,
              child: Container(height: 8.h, color: colors.border),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatHistoryLoadFailure extends StatelessWidget {
  const ChatHistoryLoadFailure({
    super.key,
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(28.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_outlined, color: colors.muted, size: 32.r),
            SizedBox(height: 12.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.font14Regular.copyWith(color: colors.muted),
            ),
            SizedBox(height: 8.h),
            TextButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(retryLabel),
            ),
          ],
        ),
      ),
    );
  }
}
