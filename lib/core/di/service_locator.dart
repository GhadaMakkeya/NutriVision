import 'package:dio/dio.dart';
import 'package:nutrivision/core/helpers/cach_helper.dart';
import 'package:nutrivision/core/services/groq/groq_chat_service.dart';
import 'package:nutrivision/core/services/groq/groq_client.dart';
import 'package:nutrivision/core/services/groq/groq_dio_factory.dart';
import 'package:get_it/get_it.dart';
import 'package:nutrivision/core/services/groq/groq_nutrition_service.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_cubit.dart';

final getIt = GetIt.instance;
Future<void> configureDependencies() async {
  if (!getIt.isRegistered<Dio>(instanceName: 'groq')) {
    getIt.registerLazySingleton<Dio>(createGroqDio, instanceName: 'groq');
  }

  if (!getIt.isRegistered<GroqClient>()) {
    getIt.registerLazySingleton<GroqClient>(
      () => GroqClient(getIt<Dio>(instanceName: 'groq')),
    );
  }

  if (!getIt.isRegistered<GroqNutritionService>()) {
    getIt.registerLazySingleton<GroqNutritionService>(
      () => GroqNutritionService(getIt<GroqClient>()),
    );
  }

  if (!getIt.isRegistered<GroqChatService>()) {
    getIt.registerLazySingleton<GroqChatService>(
      () => GroqChatService(getIt<GroqClient>()),
    );
  }
if (!getIt.isRegistered<CachHelper>()) {
    getIt.registerLazySingleton<CachHelper>(CachHelper.new);
  }

  if (!getIt.isRegistered<ThemeCubit>()) {
    getIt.registerFactory<ThemeCubit>(
      () => ThemeCubit(getIt<CachHelper>()),
    );
  }
}