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
import 'package:nutrivision/core/theme/theme_manager/theme_cubit.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository_impl.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_cubit.dart';

import 'package:nutrivision/features/add_meal/data/repos/add_meal_repository_impl.dart';
import 'package:nutrivision/features/add_meal/data/services/meal_analysis_service.dart';
import 'package:nutrivision/features/add_meal/domain/repos/add_meal_repository.dart';
import 'package:nutrivision/features/add_meal/presentation/cubit/add_meal_cubit.dart';
import 'package:nutrivision/features/add_meal/presentation/cubit/meal_result_cubit.dart';
import 'package:nutrivision/features/ai_chat/data/repos/ai_chat_repository_impl.dart';
import 'package:nutrivision/features/ai_chat/domain/repos/ai_chat_repository.dart';
import 'package:nutrivision/features/dietary_preferences/data/repos/dietary_preferences_store.dart';
import 'package:nutrivision/features/dietary_preferences/presentation/cubits/dietary_preferences_cubit.dart';
import 'package:nutrivision/features/profile/presentation/cubits/profile_cubit.dart';
import 'package:nutrivision/features/healthy_alternatives/presentation/cubit/healthy_alternatives_cubit.dart';
import 'package:nutrivision/features/meal_history/data/repositories/meal_history_repository_impl.dart';
import 'package:nutrivision/features/meal_history/domain/repositories/meal_history_repository.dart';
import 'package:nutrivision/features/meal_history/presentation/cubit/meal_history_cubit/meal_history_cubit.dart';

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
      () => ImageBBService(
        apiKey: imagebbApiKey.isEmpty ? null : imagebbApiKey,
      ),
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

  if (!getIt.isRegistered<DietaryPreferencesStore>()) {
    getIt.registerLazySingleton<DietaryPreferencesStore>(
      () => DietaryPreferencesStore(
        getIt<CachHelper>(),
        getIt<FirestoreService>(),
        getIt<AuthRepository>(),
      ),
    );
  }

  if (!getIt.isRegistered<DietaryPreferencesCubit>()) {
    getIt.registerFactory<DietaryPreferencesCubit>(
      () => DietaryPreferencesCubit(getIt<DietaryPreferencesStore>()),
    );
  }

  if (!getIt.isRegistered<ProfileCubit>()) {
    getIt.registerFactory<ProfileCubit>(
      () => ProfileCubit(
        getIt<FirestoreService>(),
        getIt<ImageBBService>(),
        getIt<AuthRepository>(),
      ),
    );
  }

  // Meal Analysis (n8n webhook)
  if (!getIt.isRegistered<MealAnalysisService>()) {
    getIt.registerLazySingleton<MealAnalysisService>(
      () => MealAnalysisService(
        preferencesStore: getIt<DietaryPreferencesStore>(),
      ),
    );
  }

  if (!getIt.isRegistered<AddMealRepository>()) {
    getIt.registerLazySingleton<AddMealRepository>(
      () => AddMealRepositoryImpl(
        getIt<MealAnalysisService>(),
        authService: getIt<FirebaseAuthService>(),
        firestoreService: getIt<FirestoreService>(),
        imageBBService: getIt<ImageBBService>(),
      ),
    );
  }

  if (!getIt.isRegistered<AddMealCubit>()) {
    getIt.registerFactory<AddMealCubit>(
      () => AddMealCubit(getIt<AddMealRepository>()),
    );
  }

  if (!getIt.isRegistered<MealResultCubit>()) {
    getIt.registerFactory<MealResultCubit>(
      () => MealResultCubit(getIt<AddMealRepository>()),
    );
  }

  if (!getIt.isRegistered<AiChatRepository>()) {
    getIt.registerLazySingleton<AiChatRepository>(
      () => AiChatRepositoryImpl(getIt<MealAnalysisService>()),
    );
  }

  if (!getIt.isRegistered<HealthyAlternativesCubit>()) {
    getIt.registerFactory<HealthyAlternativesCubit>(
      () => HealthyAlternativesCubit(getIt<MealAnalysisService>()),
    );
  }
  // Meal History Repository
  if (!getIt.isRegistered<MealHistoryRepository>()) {
    getIt.registerLazySingleton<MealHistoryRepository>(
      () => MealHistoryRepositoryImpl(getIt<FirestoreService>()),
    );
  }

  // Meal History Cubit
  if (!getIt.isRegistered<MealHistoryCubit>()) {
    getIt.registerFactory<MealHistoryCubit>(
      () => MealHistoryCubit(
        repository: getIt<MealHistoryRepository>(),
        authService: getIt<FirebaseAuthService>(),
      ),
    );
  }
}
