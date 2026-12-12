import 'package:animate_do/animate_do.dart' as animate_do;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:nutrivision/core/animations/app_motion.dart';

enum AppEntranceEffect { fadeDown, fadeUp, fadeSlide }

class AppEntranceAnimation extends StatelessWidget {
  const AppEntranceAnimation({
    super.key,
    required this.id,
    required this.index,
    required this.child,
    this.effect = AppEntranceEffect.fadeSlide,
    this.enabled = true,
  });

  final String id;
  final int index;
  final Widget child;
  final AppEntranceEffect effect;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (!enabled || AppMotion.isReduced(context)) return child;

    final animationKey = ValueKey('app-entrance-$id');
    final delay = AppMotion.delayFor(index);

    return switch (effect) {
      AppEntranceEffect.fadeDown => animate_do.FadeInDown(
        key: animationKey,
        duration: AppMotion.sectionDuration,
        delay: delay,
        curve: AppMotion.enterCurve,
        from: AppMotion.slideDistance,
        child: child,
      ),
      AppEntranceEffect.fadeUp => animate_do.FadeInUp(
        key: animationKey,
        duration: AppMotion.sectionDuration,
        delay: delay,
        curve: AppMotion.enterCurve,
        from: AppMotion.slideDistance,
        child: child,
      ),
      AppEntranceEffect.fadeSlide =>
        child
            .animate(key: animationKey, delay: delay)
            .fadeIn(
              duration: AppMotion.sectionDuration,
              curve: AppMotion.enterCurve,
            )
            .slideY(
              begin: 0.04,
              end: 0,
              duration: AppMotion.sectionDuration,
              curve: AppMotion.enterCurve,
            ),
    };
  }
}
