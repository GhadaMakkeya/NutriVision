import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:intl/intl.dart';

class MealHistoryCalendar extends StatelessWidget {
  const MealHistoryCalendar({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
    required this.onMonthChanged,
  });

  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;
  final ValueChanged<int> onMonthChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<CustomAppColors>()!;
    final locale = Localizations.localeOf(context).languageCode;
    final monthName = DateFormat('MMMM yyyy', locale).format(selectedDate);

    final firstDay = selectedDate.subtract(
      Duration(days: selectedDate.weekday % 7),
    );

    return Column(
      children: [
        Row(
          children: [
            Text(
              monthName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: colors.text,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            IconButton(
              onPressed: () => onMonthChanged(-1),
              icon: Icon(
                Localizations.localeOf(context).languageCode == 'ar'
                    ? Icons.chevron_right
                    : Icons.chevron_left,
                color: colors.text,
              ),
            ),
            IconButton(
              onPressed: () => onMonthChanged(1),
              icon: Icon(
                Localizations.localeOf(context).languageCode == 'ar'
                    ? Icons.chevron_left
                    : Icons.chevron_right,
                color: colors.text,
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          children: List.generate(7, (index) {
            final date = firstDay.add(Duration(days: index));
            final isSelected =
                date.year == selectedDate.year &&
                date.month == selectedDate.month &&
                date.day == selectedDate.day;

            return Expanded(
              child: GestureDetector(
                onTap: () => onDateSelected(date),
                child: Column(
                  children: [
                    Text(
                      DateFormat(
                        'EEE',
                        locale,
                      ).format(firstDay.add(Duration(days: index))),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(
                        context,
                      ).textTheme.labelSmall?.copyWith(color: colors.muted),
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      width: 34.r,
                      height: 34.r,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? colors.primary500
                            : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${date.day}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isSelected ? Colors.white : colors.text,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
