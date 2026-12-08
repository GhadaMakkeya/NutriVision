import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_analysis_image.dart';
import 'package:nutrivision/generated/l10n.dart';

class MealResultAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MealResultAppBar({super.key, required this.imagePath});

  final String? imagePath;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final hasImage = imagePath != null && imagePath!.trim().isNotEmpty;

    return AppBar(
      leading: BackButton(onPressed: () => context.pop()),
      title: Text(strings.aiAnalysisResultTitle),
      actions: [
        if (hasImage)
          IconButton(
            tooltip: strings.viewFullImage,
            icon: Icon(Icons.crop_free_rounded, size: 22.r),
            onPressed: () => showFullscreenMealImage(context, imagePath!),
          ),
      ],
    );
  }
}