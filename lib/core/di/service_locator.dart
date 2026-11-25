import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/google_sign_in_service.dart';
import 'package:nutrivision/core/utils/cach_helper.dart';
import 'package:nutrivision/core/services/groq/groq_chat_service.dart';
import 'package:nutrivision/core/services/groq/groq_client.dart';
import 'package:nutrivision/core/services/groq/groq_dio_factory.dart';
import 'package:get_it/get_it.dart';
import 'package:nutrivision/core/services/groq/groq_nutrition_service.dart';
import 'package:nutrivision/core/localization/locale_cubit.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_cubit.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository_impl.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_cubit.dart';


import 'package:nutrivision/core/services/meal_api/meal_api_dio_factory.dart';
import 'package:nutrivision/features/add_meal/data/data_sources/meal_analysis_remote_data_source.dart';
import 'package:nutrivision/features/add_meal/data/repos/add_meal_repository_impl.dart';
import 'package:nutrivision/features/add_meal/domain/repos/add_meal_repository.dart';
import 'package:nutrivision/features/add_meal/presentation/cubit/add_meal_cubit.dart';

final getIt = GetIt.instance;
Future<void> configureDependencies() async {
  // Firebase Auth Service
  getIt.registerLazySingleton<FirebaseAuthService>(
    () => FirebaseAuthService(FirebaseAuth.instance),
  );

  // Google Sign-In Service
  getIt.registerLazySingleton<GoogleSignInService>(() => GoogleSignInService());

  // Auth Repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      firebaseAuthService: getIt<FirebaseAuthService>(),
      googleSignInService: getIt<GoogleSignInService>(),
    ),
  );

  // Auth Cubit
  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt<AuthRepository>()));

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
    getIt.registerFactory<ThemeCubit>(() => ThemeCubit(getIt<CachHelper>()));
  }

  if (!getIt.isRegistered<LocaleCubit>()) {
    getIt.registerFactory<LocaleCubit>(() => LocaleCubit(getIt<CachHelper>()));
  }

  // Meal Analysis API Services & Add Meal Feature
  if (!getIt.isRegistered<Dio>(instanceName: 'mealApi')) {
    getIt.registerLazySingleton<Dio>(
      MealApiDioFactory.create,
      instanceName: 'mealApi',
    );
  }

  if (!getIt.isRegistered<MealAnalysisRemoteDataSource>()) {
    getIt.registerLazySingleton<MealAnalysisRemoteDataSource>(
      () => MealAnalysisRemoteDataSourceImpl(
        getIt<Dio>(instanceName: 'mealApi'),
      ),
    );
  }

  if (!getIt.isRegistered<AddMealRepository>()) {
    getIt.registerLazySingleton<AddMealRepository>(
      () => AddMealRepositoryImpl(getIt<MealAnalysisRemoteDataSource>()),
    );
  }

  if (!getIt.isRegistered<AddMealCubit>()) {
    getIt.registerFactory<AddMealCubit>(
      () => AddMealCubit(getIt<AddMealRepository>()),
    );
  }
}
