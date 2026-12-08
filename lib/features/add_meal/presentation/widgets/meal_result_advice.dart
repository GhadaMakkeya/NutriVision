import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/bullet_notes_card.dart';
import 'package:nutrivision/generated/l10n.dart';

class MealResultAdvice extends StatelessWidget {
  const MealResultAdvice({super.key, required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isDark = context.isDarkMode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          S.of(context).aiAdviceTitle,
          style: AppTextStyles.font16SemiBold.copyWith(color: colors.text),
        ),
        SizedBox(height: 10.h),
        BulletNotesCard(
          items: items,
          bulletColor: isDark ? colors.primary300 : colors.primary700,
          borderColor: colors.border,
        ),
      ],
    );
  }
}