import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/generated/l10n.dart';

class MealResultEmptyState extends StatelessWidget {
  const MealResultEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Text(
          S.of(context).noAnalysisData,
          style: AppTextStyles.font14Regular.copyWith(color: colors.muted),
        ),
      ),
    );
  }
}