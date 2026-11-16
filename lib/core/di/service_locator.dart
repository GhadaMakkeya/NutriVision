import 'package:get_it/get_it.dart';

import '../helpers/cach_helper.dart';
import '../theme/theme_manager/theme_cubit.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  if (!getIt.isRegistered<CachHelper>()) {
    getIt.registerLazySingleton<CachHelper>(CachHelper.new);
  }

  if (!getIt.isRegistered<ThemeCubit>()) {
    getIt.registerFactory<ThemeCubit>(
      () => ThemeCubit(getIt<CachHelper>()),
    );
  }
}
