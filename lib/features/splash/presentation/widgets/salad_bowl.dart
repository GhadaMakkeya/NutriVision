import 'package:flutter/material.dart';
import 'package:nutrivision/core/constants/app_assets.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';

class SaladBowl extends StatelessWidget {
  const SaladBowl({super.key, required this.colors, required this.size});

  final CustomAppColors colors;
  final double size;

  @override
  Widget build(BuildContext context) {
    final imageFrameSize = size * (342.3 / 340);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: colors.surface,
        shape: BoxShape.circle,
        border: Border.all(color: colors.divider, width: size * (7 / 340)),
        boxShadow: [
          BoxShadow(
            color: colors.primary700.withValues(alpha: 0.18),
            blurRadius: size * (50 / 340),
            offset: Offset(0, size * (24 / 340)),
          ),
        ],
      ),
      child: ClipOval(
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            PositionedDirectional(
              start: -size * (8.15 / 340),
              top: -size * (8.15 / 340),
              width: imageFrameSize,
              height: imageFrameSize,
              child: Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  PositionedDirectional(
                    start: imageFrameSize * -0.4176,
                    top: 0,
                    width: imageFrameSize * 1.8351,
                    height: imageFrameSize,
                    child: Image.asset(
                      AppAssets.imagesSplashSalad,
                      fit: BoxFit.fill,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
