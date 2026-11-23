import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

class RecentMeal extends StatelessWidget {
  const RecentMeal({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
       
      ),
    );
  }
}