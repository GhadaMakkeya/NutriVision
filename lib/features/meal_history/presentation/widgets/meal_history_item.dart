
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';
import 'package:nutrivision/features/add_meal/presentation/models/meal_result_args.dart';

class MealHistoryItem extends StatelessWidget {
  const MealHistoryItem({
    super.key,
    required this.meal,
  });

  final SavedMeal meal;

  String _formatTime(DateTime date) {
    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final minute = date.minute.toString().padLeft(2, '0');
    final period = date.hour >= 12 ? 'PM' : 'AM';

    return '$hour:$minute $period';
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];

    return '${months[date.month - 1]} ${date.day}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<CustomAppColors>()!;
    final date = meal.createdAt;

    final subtitle = date == null
        ? '${meal.analysis.calories} kcal'
        : '${meal.analysis.calories} kcal • '
            '${_formatTime(date)}';

<<<<<<< HEAD
    return InkWell(
      onTap: () {
        context.push(
          Routes.mealDetailsScreen,
          extra: MealResultArgs(
            analysis: meal.analysis,
            imageUrl: meal.imageUrl,
          ),
        );
      },
      borderRadius: BorderRadius.circular(15),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: colors.border),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 42,
                height: 42,
                child: meal.imageUrl != null &&
                        meal.imageUrl!.isNotEmpty
                    ? Image.network(
                        meal.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            _imagePlaceholder(colors),
                      )
                    : _imagePlaceholder(colors),
              ),
=======
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 42,
              height: 42,
              child: meal.imageUrl != null
                  ? Image.network(
                      meal.imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) =>
                          _imagePlaceholder(colors),
                    )
                  : _imagePlaceholder(colors),
>>>>>>> origin/main
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    meal.analysis.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: colors.text,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date == null
                        ? subtitle
                        : '$subtitle • ${_formatDate(date)}',
                    style: TextStyle(
                      color: colors.muted,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: colors.text,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  Widget _imagePlaceholder(CustomAppColors colors) {
    return Container(
      color: colors.primary100,
      alignment: Alignment.center,
      child: Icon(
        Icons.restaurant,
        color: colors.primary600,
        size: 22,
      ),
    );
  }
}
