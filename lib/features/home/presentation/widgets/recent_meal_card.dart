import 'package:flutter/material.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';

class RecentMealCard extends StatelessWidget {
  const RecentMealCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.imageUrl,
    this.leading,
    this.trailing,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final String? imageUrl;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<CustomAppColors>()!;
    final isDark = theme.brightness == Brightness.dark;

    final softBg = isDark ? const Color(0xFF23402C) : colors.primary100;

    final iconColor = isDark ? colors.success : colors.primary700;

    Widget mealImage() {
      if (imageUrl == null || imageUrl!.trim().isEmpty) {
        return Icon(Icons.restaurant_rounded, color: iconColor);
      }

      return Image.network(
        imageUrl!,
        width: 58,
        height: 58,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Icon(Icons.restaurant_rounded, color: iconColor);
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;

          return Center(
            child: SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: iconColor,
              ),
            ),
          );
        },
      );
    }

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: softBg,
                ),
                clipBehavior: Clip.antiAlias,
                child: leading ?? mealImage(),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.muted,
                      ),
                    ),
                  ],
                ),
              ),

              trailing ??
                  Icon(
                    Icons.chevron_right_rounded,
                    color: colors.text,
                    size: 22,
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
