import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/features/splash/presentation/view/splash_screen.dart';
import 'core/di/service_locator.dart';
import 'core/theme/theme_data/dark_theme_data.dart';
import 'core/theme/theme_data/light_theme_data.dart';
import 'core/theme/theme_manager/theme_cubit.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.themeCubit});

  final ThemeCubit? themeCubit;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => BlocProvider(
        create: (_) {
          final cubit = themeCubit ?? getIt<ThemeCubit>();
          if (themeCubit == null) cubit.loadTheme();
          return cubit;
        },
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) => MaterialApp(
            title: 'NutriVision',
            debugShowCheckedModeBanner: false,
            theme: getLightTheme(),
            darkTheme: getDarkTheme(),
            themeMode: themeMode,
            home: const SplashScreen(),
          ),
        ),
      ),
    );
  }
}
