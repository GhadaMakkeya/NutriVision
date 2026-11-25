import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'macro_summary_row.dart';

/// Displays the circular health score gauge alongside label and assessment.
class HealthScoreCard extends StatelessWidget {
  const HealthScoreCard({
    required this.score,
    required this.label,
    required this.assessment,
    super.key,
  });

  final num score;
  final String label;
  final String assessment;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isDark = context.isDarkMode;
    final maxScore = score > 10 ? 100 : 10;
    final progress = (score / maxScore).clamp(0.0, 1.0);
    final ringColor = isDark ? colors.primary400 : colors.primary700;
    final trackColor = isDark ? colors.divider : colors.primary100;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colors.border),
        boxShadow: [
          BoxShadow(
            color: colors.text.withValues(alpha: 0.03),
            blurRadius: 8.r,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox.square(
            dimension: 68.r,
            child: CustomPaint(
              painter: _ScoreRingPainter(
                progress: progress,
                ringColor: ringColor,
                trackColor: trackColor,
                strokeWidth: 6.r,
              ),
              child: Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: formatNutritionValue(score),
                        style: AppTextStyles.font16Bold.copyWith(
                          color: colors.text,
                        ),
                      ),
                      TextSpan(
                        text: '/$maxScore',
                        style: AppTextStyles.labelSmall.copyWith(
                          color: colors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (label.trim().isNotEmpty)
                  Text(
                    label.trim(),
                    style: AppTextStyles.font16Bold.copyWith(
                      color: colors.text,
                    ),
                  ),
                if (label.trim().isNotEmpty && assessment.trim().isNotEmpty)
                  SizedBox(height: 4.h),
                if (assessment.trim().isNotEmpty)
                  Text(
                    assessment.trim(),
                    style: AppTextStyles.font13Regular.copyWith(
                      color: colors.muted,
                      height: 1.4,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreRingPainter extends CustomPainter {
  const _ScoreRingPainter({
    required this.progress,
    required this.ringColor,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color ringColor;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final ringPaint = Paint()
      ..color = ringColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        ringPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ScoreRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.ringColor != ringColor ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
