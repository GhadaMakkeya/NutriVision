import 'dart:math' as math;
import 'package:flutter/material.dart';

class MacronutrientsPainter extends CustomPainter {
  final double proteinPercent;
  final double carbsPercent;
  final double fatPercent;

  final Color proteinColor;
  final Color carbsColor;
  final Color fatColor;
  final Color backgroundColor;

  const MacronutrientsPainter({
    required this.proteinPercent,
    required this.carbsPercent,
    required this.fatPercent,
    required this.proteinColor,
    required this.carbsColor,
    required this.fatColor,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 11.0;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    final rect = Rect.fromCircle(
      center: center,
      radius: radius,
    );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    canvas.drawCircle(
      center,
      radius,
      paint..color = backgroundColor,
    );

    final total =
        proteinPercent + carbsPercent + fatPercent;

    if (total <= 0) return;

    final segments = [
      (proteinColor, proteinPercent),
      (carbsColor, carbsPercent),
      (fatColor, fatPercent),
    ];

    const gap = 0.045;
    double startAngle = -math.pi / 2;

    for (final segment in segments) {
      if (segment.$2 <= 0) continue;

      final sweep =
          (2 * math.pi * segment.$2 / total) - gap;

      if (sweep > 0) {
        canvas.drawArc(
          rect,
          startAngle,
          sweep,
          false,
          paint..color = segment.$1,
        );
      }

      startAngle += 2 * math.pi * segment.$2 / total;
    }
  }

  @override
  bool shouldRepaint(
    covariant MacronutrientsPainter oldDelegate,
  ) {
    return oldDelegate.proteinPercent != proteinPercent ||
        oldDelegate.carbsPercent != carbsPercent ||
        oldDelegate.fatPercent != fatPercent ||
        oldDelegate.proteinColor != proteinColor ||
        oldDelegate.carbsColor != carbsColor ||
        oldDelegate.fatColor != fatColor ||
        oldDelegate.backgroundColor != backgroundColor;
  }
}