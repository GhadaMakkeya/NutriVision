import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/generated/l10n.dart';
import 'core/localization/locale_cubit.dart';
import 'core/di/service_locator.dart';
import 'core/routing/app_router.dart';
import 'core/theme/theme_data/dark_theme_data.dart';
import 'core/theme/theme_data/light_theme_data.dart';
import 'core/theme/theme_manager/theme_cubit.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.themeCubit, this.localeCubit});

  final ThemeCubit? themeCubit;
  final LocaleCubit? localeCubit;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MultiBlocProvider(
        providers: [
          BlocProvider<ThemeCubit>(
            create: (_) {
              final cubit = themeCubit ?? getIt<ThemeCubit>();
              if (themeCubit == null) cubit.loadTheme();
              return cubit;
            },
          ),
          BlocProvider<AuthCubit>(create: (_) => getIt<AuthCubit>()),
          BlocProvider<LocaleCubit>(
            create: (_) {
              final cubit = localeCubit ?? getIt<LocaleCubit>();
              if (localeCubit == null) cubit.loadLocale();
              return cubit;
            },
          ),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) => BlocBuilder<LocaleCubit, Locale?>(
            builder: (context, locale) => MaterialApp.router(
              locale: locale,
              localeResolutionCallback: (deviceLocale, supportedLocales) {
                if (deviceLocale == null) return const Locale('en');
                for (final supportedLocale in supportedLocales) {
                  if (supportedLocale.languageCode ==
                      deviceLocale.languageCode) {
                    return supportedLocale;
                  }
                }
                return const Locale('en');
              },
              localizationsDelegates: const [
                S.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: S.delegate.supportedLocales,
              title: 'NutriVision',
              debugShowCheckedModeBanner: false,
              theme: getLightTheme(),
              darkTheme: getDarkTheme(),
              themeMode: themeMode,
              routerConfig: AppRouter.router,
            ),
          ),
        ),
      ),
    );
  }
}
