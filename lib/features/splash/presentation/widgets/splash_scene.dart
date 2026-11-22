import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nutrivision/core/constants/app_assets.dart';
import 'package:nutrivision/core/constants/splash_durations.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/splash/presentation/widgets/salad_bowl.dart';
import 'package:nutrivision/generated/l10n.dart';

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
              // Top-end large sage shape
              PositionedDirectional(
                end: -48.w,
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

              // Top-end overlay
              PositionedDirectional(
                end: 0,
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

              // Middle-start decorative flourish
              PositionedDirectional(
                start: -48.w,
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

              // Bottom-end organic wave
              PositionedDirectional(
                end: 0,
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

              // Bottom-end darker blade
              PositionedDirectional(
                end: 0,
                bottom: -40.h,
                width: 240.w,
                height: 370.h,
                child:
                    SvgPicture.asset(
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
              PositionedDirectional(
                start: -56.w,
                end: 0,
                top: 456.h,
                height: 410.h,
                child: Align(
                  alignment: AlignmentDirectional.bottomStart,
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
              PositionedDirectional(
                start: 0,
                end: 0,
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
                                    S.of(context).appName,
                                    textAlign: TextAlign.center,
                                    style: AppTextStyles.font32Bold.copyWith(
                                      fontSize: 34.sp,
                                      color: colors.primary700,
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
                          S.of(context).splashTagline,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.font16Medium.copyWith(
                            color: colors.primary700,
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
