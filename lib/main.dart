import 'package:flutter/material.dart';

import 'core/di/service_locator.dart';
import 'my_app.dart';

export 'my_app.dart' show MyApp;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}
