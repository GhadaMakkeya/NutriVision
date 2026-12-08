import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_analysis_image.dart';
import 'package:nutrivision/features/healthy_alternatives/data/models/alternative_suggestion.dart';
import 'package:nutrivision/generated/l10n.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AlternativeListTile extends StatelessWidget {
  const AlternativeListTile({
    super.key,
    required this.item,
    required this.onTap,
  });

  final AlternativeSuggestion item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final strings = S.of(context);
    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(22.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22.r),
        child: Container(
          constraints: BoxConstraints(minHeight: 100.h),
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22.r),
            border: Border.all(color: colors.border.withValues(alpha: 0.55)),
          ),
          child: Row(
            children: [
              Skeleton.replace(
                width: 74.r,
                height: 74.r,
                replacement: Bone.circle(size: 74.r),
                child: ClipOval(
                  child: FoodPhotoImage(
                    imageUrl: item.imageUrl,
                    width: 74.r,
                    height: 74.r,
                  ),
                ),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.font16Bold.copyWith(
                        color: colors.text,
                      ),
                    ),
                    if (item.subtitle.isNotEmpty) ...[
                      SizedBox(height: 3.h),
                      Text(
                        item.subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.font14Regular.copyWith(
                          color: colors.muted,
                        ),
                      ),
                    ],
                    if (item.estimatedCalories > 0) ...[
                      SizedBox(height: 3.h),
                      Text(
                        strings.caloriesWithUnit(
                          item.estimatedCalories.toString(),
                        ),
                        style: AppTextStyles.font12Regular.copyWith(
                          color: colors.muted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Icon(Icons.chevron_right_rounded, color: colors.muted),
            ],
          ),
        ),
      ),
    );
  }
}
