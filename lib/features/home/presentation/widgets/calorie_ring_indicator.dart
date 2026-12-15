import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';

class CalorieRingIndicator extends StatelessWidget {
  const CalorieRingIndicator({
    super.key,
    required this.progress,
    required this.valueText,
    required this.unitText,
    this.size = 124,
    this.strokeWidth = 11,
    this.progressColor,
    this.trackColor,
  });

  final double progress;
  final String valueText;
  final String unitText;
  final double size;
  final double strokeWidth;
  final Color? progressColor;
  final Color? trackColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<CustomAppColors>()!;
    final isDark = theme.brightness == Brightness.dark;

    final activeColor =
        progressColor ?? (isDark ? colors.success : colors.primary700);
    final bgColor = trackColor ?? colors.divider;

    return SizedBox(
      width: size.r,
      height: size.r,
      child: CustomPaint(
        painter: _CalorieRingPainter(
          progress: progress.clamp(0.0, 1.0),
          progressColor: activeColor,
          trackColor: bgColor,
          strokeWidth: strokeWidth.r,
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                valueText,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                unitText,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colors.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CalorieRingPainter extends CustomPainter {
  const _CalorieRingPainter({
    required this.progress,
    required this.progressColor,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color progressColor;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        math.pi,
        2 * math.pi * progress,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _CalorieRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
