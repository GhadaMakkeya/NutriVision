import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';
import 'package:nutrivision/features/add_meal/presentation/models/meal_result_args.dart';
import 'package:nutrivision/generated/l10n.dart';
import 'package:intl/intl.dart';

class MealHistoryItem extends StatelessWidget {
  const MealHistoryItem({super.key, required this.meal});

  final SavedMeal meal;

  String _formatTime(BuildContext context, DateTime date) {
    final locale = Localizations.localeOf(context).languageCode;
    return DateFormat.jm(locale).format(date);
  }

  String _formatDate(BuildContext context, DateTime date) {
    final locale = Localizations.localeOf(context).languageCode;
    return DateFormat('MMM d', locale).format(date);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<CustomAppColors>()!;
    final l10n = S.of(context);
    final date = meal.createdAt;

    final subtitle = date == null
        ? '${meal.analysis.calories} ${l10n.kcal}'
        : '${meal.analysis.calories} ${l10n.kcal} • '
              '${_formatTime(context, date)}';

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
      borderRadius: BorderRadius.circular(15.r),
      child: Container(
        margin: EdgeInsets.only(bottom: 10.h),
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(15.r),
          border: Border.all(color: colors.border),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: SizedBox(
                width: 42.r,
                height: 42.r,
                child: meal.imageUrl != null && meal.imageUrl!.isNotEmpty
                    ? Image.network(
                        meal.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => _imagePlaceholder(colors),
                      )
                    : _imagePlaceholder(colors),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    meal.analysis.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colors.text,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    date == null
                        ? subtitle
                        : '$subtitle • ${_formatDate(context, date)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(
                      context,
                    ).textTheme.labelSmall?.copyWith(color: colors.muted),
                  ),
                ],
              ),
            ),
            Icon(
              Localizations.localeOf(context).languageCode == 'ar'
                  ? Icons.chevron_left
                  : Icons.chevron_right,
              color: colors.text,
              size: 22.r,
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
      child: Icon(Icons.restaurant, color: colors.primary600, size: 22.r),
    );
  }
}
