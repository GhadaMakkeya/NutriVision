import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nutrivision/core/constants/app_assets.dart';
import 'package:nutrivision/core/constants/splash_durations.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/splash/presentation/widgets/salad_bowl.dart';

class SplashScene extends StatelessWidget {
  const SplashScene({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final colors = context.customAppColors;

    return SizedBox.expand(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned.fill(
                child: ColoredBox(color: colors.background).animate().fadeIn(
                  duration: SplashDurations.sceneElements,
                  curve: Curves.easeOut,
                ),
              ),
              // Top-right large sage shape
              Positioned(
                right: -48.w,
                top: -24.h,
                width: 290.w,
                height: 340.h,
                child:
                    SvgPicture.asset(
                      isDark
                          ? AppAssets.imagesSplashDarkTopSage
                          : AppAssets.imagesSplashTopSage,
                      fit: BoxFit.fill,
                    ).animate().fadeIn(
                      duration: SplashDurations.sceneElements,
                      curve: Curves.easeOut,
                    ),
              ),

              // Top-right overlay
              Positioned(
                right: 0,
                top: 0,
                width: 180.w,
                height: 260.h,
                child:
                    SvgPicture.asset(
                      isDark
                          ? AppAssets.imagesSplashDarkTopOverlay
                          : AppAssets.imagesSplashTopOverlay,
                      fit: BoxFit.fill,
                    ).animate().fadeIn(
                      duration: SplashDurations.sceneElements,
                      curve: Curves.easeOut,
                    ),
              ),

              // Middle-left decorative flourish
              Positioned(
                left: -48.w,
                top: 310.h,
                width: 160.w,
                height: 200.h,
                child:
                    SvgPicture.asset(
                      isDark
                          ? AppAssets.imagesSplashDarkMidLeft
                          : AppAssets.imagesSplashMidLeft,
                      fit: BoxFit.fill,
                    ).animate().fadeIn(
                      duration: SplashDurations.sceneElements,
                      curve: Curves.easeOut,
                    ),
              ),

              // Bottom-right organic wave
              Positioned(
                right: 0,
                bottom: 0,
                width: 310.w,
                height: 420.h,
                child:
                    SvgPicture.asset(
                      isDark
                          ? AppAssets.imagesSplashDarkBottomWave
                          : AppAssets.imagesSplashBottomWave,
                      fit: BoxFit.fill,
                    ).animate().fadeIn(
                      duration: SplashDurations.sceneElements,
                      curve: Curves.easeOut,
                    ),
              ),

              // Bottom-right darker blade
              Positioned(
                right: 0,
                bottom: -40.h,
                width: 240.w,
                height: 370.h,
                child: SvgPicture.asset(
                  isDark
                      ? AppAssets.imagesSplashDarkBottomBlade
                      : AppAssets.imagesSplashBottomBlade,
                  fit: BoxFit.fill,
                ).animate().fadeIn(
                  duration: SplashDurations.sceneElements,
                  curve: Curves.easeOut,
                ),
              ),

              // Salad bowl container
              Positioned(
                left: -56.w,
                right: 0,
                top: 456.h,
                height: 410.h,
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: SaladBowl(colors: colors, size: 340.w)
                      .animate()
                      .fadeIn(
                        delay: SplashDurations.bowlDelay,
                        duration: SplashDurations.bowlAnimation,
                        curve: Curves.easeOutCubic,
                      )
                      .slideY(
                        begin: 0.25,
                        end: 0,
                        delay: SplashDurations.bowlDelay,
                        duration: SplashDurations.bowlAnimation,
                        curve: Curves.easeOutCubic,
                      ),
                ),
              ),

              // Brand identity group
              Positioned(
                left: 0,
                right: 0,
                top: constraints.maxHeight / 2 - 181.25.h,
                child: Transform.translate(
                  offset: Offset(0, -140.h),
                  child: Padding(
                    padding: EdgeInsets.only(top: 96.h),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Leaf logo
                        Padding(
                          padding: EdgeInsets.only(bottom: 20.h),
                          child:
                              SvgPicture.asset(
                                    isDark
                                        ? AppAssets.imagesSplashDarkLeafLogo
                                        : AppAssets.imagesSplashLeafLogo,
                                    width: 64.w,
                                    height: 64.h,
                                  )
                                  .animate()
                                  .fadeIn(
                                    delay: SplashDurations.logoDelay,
                                    duration: SplashDurations.logoAnimation,
                                    curve: Curves.easeOutBack,
                                  )
                                  .scaleXY(
                                    begin: 0.7,
                                    end: 1,
                                    delay: SplashDurations.logoDelay,
                                    duration: SplashDurations.logoAnimation,
                                    curve: Curves.easeOutBack,
                                  ),
                        ),

                        // App title
                        Padding(
                          padding: EdgeInsets.only(bottom: 16.h),
                          child:
                              Text(
                                    'NutriVision',
                                    textAlign: TextAlign.center,
                                    style: AppTextStyles.font32Bold.copyWith(
                                      fontSize: 34.sp,
                                      color: isDark
                                          ? colors.text
                                          : colors.primary700,
                                      height: 1,
                                      letterSpacing: -0.85.sp,
                                    ),
                                  )
                                  .animate()
                                  .fadeIn(
                                    delay: SplashDurations.titleDelay,
                                    duration: SplashDurations.titleAnimation,
                                    curve: Curves.easeOutCubic,
                                  )
                                  .slideY(
                                    begin: 0.2,
                                    end: 0,
                                    delay: SplashDurations.titleDelay,
                                    duration: SplashDurations.titleAnimation,
                                    curve: Curves.easeOutCubic,
                                  ),
                        ),

                        // Tagline
                        Text(
                          'Better Food\nBrighter You',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.font16Medium.copyWith(
                            color: isDark ? colors.text : colors.primary700,
                            fontSize: 17.sp,
                            height: 25 / 17,
                          ),
                        ).animate().fadeIn(
                          delay: SplashDurations.taglineDelay,
                          duration: SplashDurations.taglineAnimation,
                          curve: Curves.easeOut,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
