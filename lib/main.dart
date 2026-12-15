//simport 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:nutrivision/core/localization/locale_cubit.dart';
import 'package:nutrivision/core/quick_actions/launcher_quick_actions.dart';
import 'package:nutrivision/core/utils/bloc_observer.dart';
import 'core/di/service_locator.dart';
import 'core/theme/theme_manager/theme_cubit.dart';
import 'firebase_options.dart';
import 'my_app.dart';

export 'my_app.dart' show MyApp;

Future<void> main() async {
//  DevicePreview.enable();
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env', isOptional: true);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await configureDependencies();
  Bloc.observer = AppBlocObserver();
  final themeCubit = getIt<ThemeCubit>();
  await themeCubit.loadTheme();
  final localeCubit = getIt<LocaleCubit>();
  await localeCubit.loadLocale();
  await LauncherQuickActions.instance.initialize(
    authRepository: getIt(),
    localeCubit: localeCubit,
  );
  runApp(MyApp(themeCubit: themeCubit, localeCubit: localeCubit));
}
