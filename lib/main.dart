import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'core/di/service_locator.dart';
import 'core/theme/theme_manager/theme_cubit.dart';
import 'my_app.dart';

export 'my_app.dart' show MyApp;

Future<void> main() async {
  DevicePreview.enable();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await configureDependencies();
  final themeCubit = getIt<ThemeCubit>();
  await themeCubit.loadTheme();
  runApp(MyApp(themeCubit: themeCubit));
}
