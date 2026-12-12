import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:nutrivision/core/animations/app_motion.dart';
import 'package:nutrivision/generated/l10n.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final shouldAnimate = !AppMotion.isReduced(context);

    return NavigationBar(
      animationDuration: shouldAnimate
          ? AppMotion.navigationDuration
          : Duration.zero,
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      destinations: [
        NavigationDestination(
          icon: const Icon(Icons.home_outlined),
          selectedIcon: _selectedIcon(Icons.home, 0, shouldAnimate),
          label: S.of(context).navHome,
        ),
        NavigationDestination(
          icon: const Icon(Icons.history_outlined),
          selectedIcon: _selectedIcon(Icons.history, 1, shouldAnimate),
          label: S.of(context).navHistory,
        ),
        NavigationDestination(
          icon: const Icon(Icons.stacked_bar_chart),
          selectedIcon: _selectedIcon(
            Icons.stacked_bar_chart,
            2,
            shouldAnimate,
          ),
          label: S.of(context).navCharts,
        ),
        NavigationDestination(
          icon: const Icon(Icons.person_outline_rounded),
          selectedIcon: _selectedIcon(Icons.person_rounded, 3, shouldAnimate),
          label: S.of(context).navProfile,
        ),
      ],
    );
  }

  Widget _selectedIcon(IconData icon, int index, bool shouldAnimate) {
    final child = Icon(icon);
    if (!shouldAnimate) return child;

    return child
        .animate(key: ValueKey('bottom-nav-icon-$index'))
        .scaleXY(
          begin: 0.92,
          end: 1,
          duration: AppMotion.navigationDuration,
          curve: AppMotion.enterCurve,
        );
  }
}
