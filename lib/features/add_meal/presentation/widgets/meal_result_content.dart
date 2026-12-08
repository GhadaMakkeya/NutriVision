import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/presentation/models/meal_result_args.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_save_button.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_sections.dart';

class MealResultContent extends StatelessWidget {
  const MealResultContent({super.key, 
    required this.analysis,
    required this.args,
    required this.imagePath,
    required this.imageUrl,
    required this.isAlternative,
    required this.availableHeight,
  });

  final MealAnalysis analysis;
  final MealResultArgs? args;
  final String? imagePath;
  final String? imageUrl;
  final bool isAlternative;
  final double availableHeight;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 20.h),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: availableHeight - 28.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MealResultSections(
              analysis: analysis,
              imagePath: imagePath,
              imageUrl: imageUrl,
              isAlternative: isAlternative,
            ),
            SizedBox(height: 24.h),
            MealResultSaveButton(
              analysis: analysis,
              args: args,
              imagePath: imagePath,
              imageUrl: imageUrl,
              isAlternative: isAlternative,
            ),
          ],
        ),
      ),
    );
  }
}