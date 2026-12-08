import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/features/healthy_alternatives/data/models/alternative_suggestion.dart';
import 'package:nutrivision/features/healthy_alternatives/presentation/widgets/alternative_list_tile.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HealthyAlternativesLoading extends StatelessWidget {
  const HealthyAlternativesLoading({super.key});

  static const _placeholderItems = [
    AlternativeSuggestion(
      name: 'Grilled chicken salad',
      subtitle: 'Lean protein with fresh vegetables',
      imageQuery: 'grilled chicken salad',
      estimatedCalories: 420,
    ),
    AlternativeSuggestion(
      name: 'Greek yogurt with berries',
      subtitle: 'A light, protein-rich snack',
      imageQuery: 'Greek yogurt berries',
      estimatedCalories: 230,
    ),
    AlternativeSuggestion(
      name: 'Roasted chickpeas',
      subtitle: 'A crunchy source of plant protein',
      imageQuery: 'roasted chickpeas',
      estimatedCalories: 180,
    ),
    AlternativeSuggestion(
      name: 'Oatmeal with fruit',
      subtitle: 'Whole grains with natural sweetness',
      imageQuery: 'oatmeal fruit',
      estimatedCalories: 310,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      ignorePointers: true,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 24.h),
        children: [
          for (final item in _placeholderItems) ...[
            AlternativeListTile(item: item, onTap: _ignoreTap),
            SizedBox(height: 12.h),
          ],
        ],
      ),
    );
  }

  static void _ignoreTap() {}
}
