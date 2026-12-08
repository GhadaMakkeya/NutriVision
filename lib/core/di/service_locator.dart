import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:nutrivision/core/config/app_config.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/google_sign_in_service.dart';
import 'package:nutrivision/core/services/imagebb/imagebb_service.dart';
import 'package:nutrivision/core/utils/cach_helper.dart';
import 'package:get_it/get_it.dart';
import 'package:nutrivision/core/localization/locale_cubit.dart';
import 'package:nutrivision/core/services/pexels/pexels_image_service.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_cubit.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository_impl.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_cubit.dart';

import 'package:nutrivision/features/add_meal/data/repos/add_meal_repository_impl.dart';
import 'package:nutrivision/features/add_meal/data/services/meal_analysis_service.dart';
import 'package:nutrivision/features/add_meal/domain/repos/add_meal_repository.dart';
import 'package:nutrivision/features/add_meal/presentation/cubit/add_meal_cubit.dart';
import 'package:nutrivision/features/add_meal/presentation/cubit/save_meal_cubit.dart';

final getIt = GetIt.instance;
Future<void> configureDependencies() async {
  // Firebase Auth Service
  getIt.registerLazySingleton<FirebaseAuthService>(
    () => FirebaseAuthService(FirebaseAuth.instance),
  );

  if (!getIt.isRegistered<FirestoreService>()) {
    getIt.registerLazySingleton<FirestoreService>(
      () => FirestoreService(firestore: FirebaseFirestore.instance),
    );
  }

  if (!getIt.isRegistered<ImageBBService>()) {
    getIt.registerLazySingleton<ImageBBService>(
      () => ImageBBService(apiKey: imagebbApiKey),
    );
  }

  // Google Sign-In Service
  getIt.registerLazySingleton<GoogleSignInService>(() => GoogleSignInService());

  // Auth Repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      firebaseAuthService: getIt<FirebaseAuthService>(),
      googleSignInService: getIt<GoogleSignInService>(),
      firestoreService: getIt<FirestoreService>(),
    ),
  );

  // Auth Cubit
  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt<AuthRepository>()));

  if (!getIt.isRegistered<CachHelper>()) {
    getIt.registerLazySingleton<CachHelper>(CachHelper.new);
  }

  if (!getIt.isRegistered<ThemeCubit>()) {
    getIt.registerFactory<ThemeCubit>(() => ThemeCubit(getIt<CachHelper>()));
  }

  if (!getIt.isRegistered<LocaleCubit>()) {
    getIt.registerFactory<LocaleCubit>(() => LocaleCubit(getIt<CachHelper>()));
  }

  // Meal Analysis (n8n webhook) & Pexels Image Service
  if (!getIt.isRegistered<PexelsImageService>()) {
    getIt.registerLazySingleton<PexelsImageService>(PexelsImageService.new);
  }

  if (!getIt.isRegistered<MealAnalysisService>()) {
    getIt.registerLazySingleton<MealAnalysisService>(MealAnalysisService.new);
  }

  if (!getIt.isRegistered<AddMealRepository>()) {
    getIt.registerLazySingleton<AddMealRepository>(
      () => AddMealRepositoryImpl(
        getIt<MealAnalysisService>(),
        firestoreService: getIt<FirestoreService>(),
        imageBBService: getIt<ImageBBService>(),
        authService: getIt<FirebaseAuthService>(),
      ),
    );
  }

  if (!getIt.isRegistered<AddMealCubit>()) {
    getIt.registerFactory<AddMealCubit>(
      () => AddMealCubit(getIt<AddMealRepository>()),
    );
  }

  if (!getIt.isRegistered<SaveMealCubit>()) {
    getIt.registerFactory<SaveMealCubit>(
      () => SaveMealCubit(getIt<AddMealRepository>()),
    );
  }
}
