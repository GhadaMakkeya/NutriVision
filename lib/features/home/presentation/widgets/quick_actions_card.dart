
import 'package:flutter/material.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

class QuickActionsCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const QuickActionsCard({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;

    return Container(
      width: 110,
      height: 110,
      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colors.border,
        ),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.primary100,
            ),
            child: Icon(
              icon,
              size: 24,
              color: colors.primary700,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: colors.primary700,
            ),
          ),
        ],
      ),
    );
  }
}
