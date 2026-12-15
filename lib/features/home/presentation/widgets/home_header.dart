import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.emoji = '☀️',
    this.avatar,
    this.avatarUrl,
    this.onAvatarTap,
  });

  final String title;
  final String subtitle;
  final String? emoji;
  final Widget? avatar;
  final String? avatarUrl;
  final VoidCallback? onAvatarTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<CustomAppColors>()!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (emoji != null) ...[
                    SizedBox(width: 6.w),
                    Text(emoji!, style: TextStyle(fontSize: 20.sp)),
                  ],
                ],
              ),
              SizedBox(height: 2.h),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.muted,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 12.w),
        GestureDetector(
          onTap: onAvatarTap,
          child: Container(
            width: 46.r,
            height: 46.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.surface,
              border: Border.all(color: colors.divider, width: 1.5),
            ),
            clipBehavior: Clip.antiAlias,
            child: avatar ?? _buildAvatar(colors),
          ),
        ),
      ],
    );
  }

  Widget _buildAvatar(CustomAppColors colors) {
    final url = avatarUrl?.trim();
    if (url == null || url.isEmpty) {
      return Icon(Icons.person_rounded, color: colors.muted, size: 26.r);
    }

    Widget placeholder() => Icon(
      Icons.person_rounded,
      color: colors.muted,
      size: 26.r,
    );

    return CachedNetworkImage(
      key: ValueKey(url),
      imageUrl: url,
      fit: BoxFit.cover,
      fadeInDuration: Duration.zero,
      fadeOutDuration: Duration.zero,
      placeholderFadeInDuration: Duration.zero,
      placeholder: (context, url) => Skeletonizer(
        enabled: true,
        child: Bone(
          width: 46.r,
          height: 46.r,
          borderRadius: BorderRadius.circular(23.r),
        ),
      ),
      errorWidget: (context, url, error) => placeholder(),
    );
  }
}
