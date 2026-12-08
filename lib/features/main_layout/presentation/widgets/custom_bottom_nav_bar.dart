import 'package:flutter/material.dart';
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
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      destinations: [
        NavigationDestination(
          icon: const Icon(Icons.home_outlined),
          selectedIcon: const Icon(Icons.home),
          label: S.of(context).navHome,
        ),
        NavigationDestination(
          icon: const Icon(Icons.chat_bubble_outline_rounded),
          selectedIcon: const Icon(Icons.chat_bubble_rounded),
          label: S.of(context).navChat,
        ),
        NavigationDestination(
          icon: const Icon(Icons.history_outlined),
          selectedIcon: const Icon(Icons.history),
          label: S.of(context).navHistory,
        ),
        NavigationDestination(
          icon: const Icon(Icons.stacked_bar_chart),
          selectedIcon: const Icon(Icons.stacked_bar_chart),
          label: S.of(context).navCharts,
        ),
      ],
    );
  }
}
