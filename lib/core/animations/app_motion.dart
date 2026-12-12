import 'package:flutter/material.dart';

abstract final class AppMotion {
  static const sectionDuration = Duration(milliseconds: 220);
  static const navigationDuration = Duration(milliseconds: 180);
  static const staggerInterval = Duration(milliseconds: 55);
  static const enterCurve = Curves.easeOutCubic;
  static const slideDistance = 12.0;

  static bool isReduced(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context);

  static Duration delayFor(int index) =>
      Duration(milliseconds: staggerInterval.inMilliseconds * index);
}
