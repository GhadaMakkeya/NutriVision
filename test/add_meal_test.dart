
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nutrivision/core/config/app_config.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/app_result.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/services/imagebb/imagebb_service.dart';
import 'package:nutrivision/core/services/pexels/pexels_image_service.dart';
import 'package:nutrivision/core/theme/theme_data/dark_theme_data.dart';
import 'package:nutrivision/core/theme/theme_data/light_theme_data.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/data/repos/add_meal_repository_impl.dart';
import 'package:nutrivision/features/add_meal/data/services/meal_analysis_service.dart';
import 'package:nutrivision/features/add_meal/domain/repos/add_meal_repository.dart';
import 'package:nutrivision/features/add_meal/presentation/cubit/add_meal_cubit.dart';
import 'package:nutrivision/features/add_meal/presentation/cubit/add_meal_state.dart';
import 'package:nutrivision/features/add_meal/presentation/cubit/meal_result_cubit.dart';
import 'package:nutrivision/features/add_meal/presentation/models/meal_result_args.dart';
import 'package:nutrivision/features/add_meal/presentation/views/add_meal_screen.dart';
import 'package:nutrivision/features/add_meal/presentation/views/meal_details_screen.dart';
import 'package:nutrivision/features/add_meal/presentation/views/meal_result_screen.dart';
import 'package:nutrivision/generated/l10n.dart';

class _FakeAddMealRepository implements AddMealRepository {
  String? lastImagePath;
  String? lastDescription;
  int callCount = 0;
  AppResult<MealAnalysis>? nextResult;
  MealAnalysis? lastSavedAnalysis;
  String? lastSavedImagePath;
  String? lastSavedImageUrl;
  int saveCallCount = 0;
  AppResult<String>? nextSaveResult;

  @override
  Future<AppResult<MealAnalysis>> analyzeMeal({
    String? imagePath,
    String? description,
  }) async {
    callCount++;
    lastImagePath = imagePath;
    lastDescription = description;
    if (nextResult != null) return nextResult!;
    return const Success(
      MealAnalysis(
        name: 'Grilled Chicken Bowl',
        calories: 420,
        healthLabel: 'Healthy Choice',
        imageQuery: 'grilled chicken bowl',
        macros: Macros(proteinG: 52, carbsG: 45, fatG: 15),
        macrosPercent: MacrosPercent(protein: 45, carbs: 35, fat: 20),
        healthScore: 8.5,
        healthHeadline: 'Great choice!',
        healthSummary: 'Balanced protein and carbs.',
        advice: ['Great source of lean protein.'],
        alternatives: [
          Alternative(
            name: 'Quinoa Bowl',
            calories: 400,
            imageQuery: 'quinoa bowl',
          ),
        ],
      ),
    );
  }

  @override
  Future<AppResult<String>> saveMeal({
    required MealAnalysis analysis,
    String? imagePath,
    String? imageUrl,
  }) async {
    saveCallCount++;
    lastSavedAnalysis = analysis;
    lastSavedImagePath = imagePath;
    lastSavedImageUrl = imageUrl;
    if (nextSaveResult != null) return nextSaveResult!;
    return const Success('fake-meal-id');
  }
}

class _FakeFirebaseAuthService extends Fake implements FirebaseAuthService {
  @override
  User? get currentUser => null;

  @override
  bool get isLoggedIn => currentUser != null;
}

class _FakeFirestoreService extends Fake implements FirestoreService {
  @override
  Future<String> saveMeal({
    required String userId,
    required MealAnalysis analysis,
    String? imageUrl,
    String? mealId,
  }) async {
    return mealId ?? 'fake-meal-id';
  }
}

class _FakeImageBBService extends Fake implements ImageBBService {
  @override
  Future<String> uploadImage(String imagePath) async {
    return 'https://example.com/fake-meal.jpg';
  }
}

class _FakeImagePicker extends ImagePicker {
  _FakeImagePicker(this.file);

  final XFile? file;

  @override
  Future<XFile?> pickImage({
    required ImageSource source,
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
    CameraDevice preferredCameraDevice = CameraDevice.rear,
    bool requestFullMetadata = true,
  }) async {
    return file;
  }
}

class _StubHttpClientAdapter implements HttpClientAdapter {
  _StubHttpClientAdapter(this.handler);

  final Future<ResponseBody> Function(RequestOptions options) handler;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) =>
      handler(options);

  @override
  void close({bool force = false}) {}
}

ResponseBody _jsonResponseBody(Map<String, dynamic> body, int statusCode) {
  return ResponseBody.fromString(
    jsonEncode(body),
    statusCode,
    headers: {
      Headers.contentTypeHeader: ['application/json'],
    },
  );
}

Widget _wrapScreen({
  required Widget child,
  Locale locale = const Locale('en'),
  ThemeData? theme,
}) {
  return ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (context, _) => MaterialApp(
      locale: locale,
      supportedLocales: S.delegate.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: theme ?? getLightTheme(),
      home: child,
    ),
  );
}

void main() {
  setUpAll(() {
    dotenv.loadFromString(
      envString: 'AI_WORKFLOW_BASE_URL=https://example.com',
    );
  });

  tearDown(() async {
    await getIt.reset();
  });

  group('AddMealCubit mutually exclusive input flow', () {
    test('text mode validates empty description and does not call repository', () async {
      final repo = _FakeAddMealRepository();
      final cubit = AddMealCubit(repo);

      await cubit.analyzeMeal(description: '   ');

      expect(repo.callCount, 0);
      expect(
        cubit.state,
        isA<AddMealFailure>().having(
          (s) => s.failure,
          'failure',
          const AppFailure(code: FailureCode.mealDescriptionRequired),
        ),
      );
      await cubit.close();
    });

    test('text mode sends only description even if an image was picked earlier', () async {
      final repo = _FakeAddMealRepository();
      final picker = _FakeImagePicker(XFile('/tmp/meal.jpg'));
      final cubit = AddMealCubit(repo, imagePicker: picker);

      await cubit.pickImage(ImageSource.gallery);
      expect(cubit.inputMethod, MealInputMethod.image);

      cubit.selectInputMethod(MealInputMethod.text);
      expect(cubit.inputMethod, MealInputMethod.text);

      await cubit.analyzeMeal(description: 'Grilled chicken with rice');

      expect(repo.callCount, 1);
      expect(repo.lastDescription, 'Grilled chicken with rice');
      expect(repo.lastImagePath, isNull);
      expect(cubit.state, isA<AddMealSuccess>());
      await cubit.close();
    });

    test('image mode validates missing image and does not call repository', () async {
      final repo = _FakeAddMealRepository();
      final cubit = AddMealCubit(repo);

      cubit.selectInputMethod(MealInputMethod.image);
      await cubit.analyzeMeal(description: 'Should be ignored in image mode');

      expect(repo.callCount, 0);
      expect(
        cubit.state,
        isA<AddMealFailure>().having(
          (s) => s.failure,
          'failure',
          const AppFailure(code: FailureCode.mealImageRequired),
        ),
      );
      await cubit.close();
    });

    test('image mode sends only imagePath and ignores typed description', () async {
      final repo = _FakeAddMealRepository();
      final picker = _FakeImagePicker(XFile('/tmp/meal.jpg'));
      final cubit = AddMealCubit(repo, imagePicker: picker);

      await cubit.pickImage(ImageSource.camera);
      await cubit.analyzeMeal(description: 'Text from text tab');

      expect(repo.callCount, 1);
      expect(repo.lastImagePath, '/tmp/meal.jpg');
      expect(repo.lastDescription, isNull);
      expect(cubit.state, isA<AddMealSuccess>());
      await cubit.close();
    });
  });

  group('MealAnalysisService & AddMealRepositoryImpl', () {
    test('text-only request sends only description to analyzeMealUrl', () async {
      RequestOptions? capturedOptions;
      final dio = Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 60),
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
          headers: const {'Content-Type': 'application/json'},
        ),
      )..httpClientAdapter = _StubHttpClientAdapter((options) async {
          capturedOptions = options;
          return _jsonResponseBody({
            'success': true,
            'meal': {
              'name': 'Grilled Chicken',
              'calories': 420,
              'health_label': 'Healthy',
              'image_query': 'grilled chicken',
              'macros': {'protein_g': 40, 'carbs_g': 20, 'fat_g': 10},
              'macros_percent': {'protein': 45, 'carbs': 30, 'fat': 25},
              'health_score': 8.5,
              'health_headline': 'Great!',
              'health_summary': 'Lean protein.',
              'advice': ['Add greens.'],
              'alternatives': [],
            },
          }, 200);
        });

      final service = MealAnalysisService(dio: dio);
      final result = await service.analyze(description: '  Grilled Chicken  ');

      expect(capturedOptions?.uri.toString(), analyzeMealUrl);
      expect(capturedOptions?.data, {'description': 'Grilled Chicken'});
      expect(result.name, 'Grilled Chicken');
      expect(result.calories, 420);
    });

    test('image-only request sends raw image_base64 and image_mime without description', () async {
      final tempDir = await Directory.systemTemp.createTemp('nutrivision_test_');
      addTearDown(() => tempDir.delete(recursive: true));
      final imageFile = File('${tempDir.path}/meal.jpg');
      final bytes = [1, 2, 3, 4, 5];
      await imageFile.writeAsBytes(bytes);

      RequestOptions? capturedOptions;
      final dio = Dio()
        ..httpClientAdapter = _StubHttpClientAdapter((options) async {
          capturedOptions = options;
          return _jsonResponseBody({
            'success': true,
            'meal': {'name': 'Salad', 'calories': 250},
          }, 200);
        });

      final service = MealAnalysisService(dio: dio);
      final result = await service.analyze(image: imageFile);

      expect(capturedOptions?.data, {
        'image_base64': base64Encode(bytes),
        'image_mime': 'image/jpeg',
      });
      expect((capturedOptions?.data as Map).containsKey('description'), isFalse);
      expect(result.name, 'Salad');
    });

    test('maps success:false, 400, 502, 500, timeout, and SocketException errors', () async {
      final dio = Dio();
      final service = MealAnalysisService(dio: dio);

      // 200 with success: false -> preserves server message
      dio.httpClientAdapter = _StubHttpClientAdapter((_) async {
        return _jsonResponseBody(
          {'success': false, 'message': 'Not a food item'},
          200,
        );
      });
      await expectLater(
        () => service.analyze(description: 'laptop'),
        throwsA(
          isA<MealAnalysisException>()
              .having((e) => e.code, 'code', FailureCode.invalidResponse)
              .having((e) => e.serverMessage, 'serverMessage', 'Not a food item'),
        ),
      );

      // 400 badResponse
      dio.httpClientAdapter = _StubHttpClientAdapter((_) async {
        return _jsonResponseBody(
          {'success': false, 'message': 'Missing input'},
          400,
        );
      });
      await expectLater(
        () => service.analyze(description: 'rice'),
        throwsA(
          isA<MealAnalysisException>()
              .having((e) => e.code, 'code', FailureCode.validation)
              .having((e) => e.serverMessage, 'serverMessage', 'Missing input'),
        ),
      );

      // 502 badResponse
      dio.httpClientAdapter = _StubHttpClientAdapter((_) async {
        return _jsonResponseBody({'message': 'Bad gateway'}, 502);
      });
      await expectLater(
        () => service.analyze(description: 'rice'),
        throwsA(
          isA<MealAnalysisException>().having(
            (e) => e.code,
            'code',
            FailureCode.aiServiceUnavailable,
          ),
        ),
      );

      // 500 badResponse
      dio.httpClientAdapter = _StubHttpClientAdapter((_) async {
        return _jsonResponseBody({'message': 'Internal error'}, 500);
      });
      await expectLater(
        () => service.analyze(description: 'rice'),
        throwsA(
          isA<MealAnalysisException>().having(
            (e) => e.code,
            'code',
            FailureCode.server,
          ),
        ),
      );

      // receiveTimeout
      dio.httpClientAdapter = _StubHttpClientAdapter((options) async {
        throw DioException(
          requestOptions: options,
          type: DioExceptionType.receiveTimeout,
        );
      });
      await expectLater(
        () => service.analyze(description: 'rice'),
        throwsA(
          isA<MealAnalysisException>().having(
            (e) => e.code,
            'code',
            FailureCode.timeout,
          ),
        ),
      );

      // DioExceptionType.unknown wrapping SocketException -> FailureCode.network
      dio.httpClientAdapter = _StubHttpClientAdapter((options) async {
        throw DioException(
          requestOptions: options,
          type: DioExceptionType.unknown,
          error: const SocketException('Failed host lookup'),
        );
      });
      await expectLater(
        () => service.analyze(description: 'rice'),
        throwsA(
          isA<MealAnalysisException>().having(
            (e) => e.code,
            'code',
            FailureCode.network,
          ),
        ),
      );
    });

    test('repository rejects simultaneous image and description', () async {
      final repo = AddMealRepositoryImpl(
        MealAnalysisService(dio: Dio()),
        authService: _FakeFirebaseAuthService(),
        firestoreService: _FakeFirestoreService(),
        imageBBService: _FakeImageBBService(),
      );
      final result = await repo.analyzeMeal(
        imagePath: '/tmp/meal.jpg',
        description: 'Chicken',
      );
      expect(
        result,
        const Err<MealAnalysis>(AppFailure(code: FailureCode.invalidInput)),
      );
    });
  });

  group('PexelsImageService', () {
    test('returns null when API key is empty and caches results when key is set', () async {
      var requestCount = 0;
      final dio = Dio(BaseOptions(baseUrl: 'https://api.pexels.com/v1'))
        ..httpClientAdapter = _StubHttpClientAdapter((options) async {
          requestCount++;
          return _jsonResponseBody({
            'photos': [
              {
                'src': {'medium': 'https://images.pexels.com/photos/1/medium.jpg'},
              },
            ],
          }, 200);
        });

      final emptyKeyService = PexelsImageService(dio: dio, apiKey: '');
      expect(await emptyKeyService.fetchImageUrl('chicken bowl'), isNull);
      expect(requestCount, 0);

      final keyedService = PexelsImageService(dio: dio, apiKey: 'test-key');
      final first = await keyedService.fetchImageUrl('Chicken Bowl');
      final second = await keyedService.fetchImageUrl('  chicken bowl ');
      expect(first, 'https://images.pexels.com/photos/1/medium.jpg');
      expect(second, first);
      expect(requestCount, 1);
    });
  });

  group('AddMeal UI validation, navigation, localization, and RTL', () {
    testWidgets('empty validation hides Retry button and server failure shows Retry button', (
      tester,
    ) async {
      final repo = _FakeAddMealRepository();
      getIt.registerFactory<AddMealCubit>(() => AddMealCubit(repo));

      await tester.pumpWidget(
        _wrapScreen(
          locale: const Locale('en'),
          child: const AddMealScreen(),
        ),
      );
      await tester.pumpAndSettle();

      final enStrings = await S.delegate.load(const Locale('en'));

      // BackButton is hidden when AddMealScreen cannot pop
      expect(find.byType(BackButton), findsNothing);

      // Tap Analyze with empty description -> local validation, no Retry button
      await tester.tap(find.text(enStrings.analyzeWithAi));
      await tester.pumpAndSettle();
      expect(find.text(enStrings.errorMealDescriptionRequired), findsWidgets);
      expect(find.text(enStrings.retry), findsNothing);

      // Wait for the top snackbar to dismiss before tapping the tab
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();

      // Switch to image mode, tap Analyze without photo -> local validation, no Retry button
      await tester.tap(find.text(enStrings.mealInputImageTab));
      await tester.pumpAndSettle();
      await tester.tap(find.text(enStrings.analyzeWithAi));
      await tester.pumpAndSettle();
      expect(find.text(enStrings.errorMealImageRequired), findsWidgets);
      expect(find.text(enStrings.retry), findsNothing);

      // Wait for the top snackbar to dismiss before tapping the tab
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();

      // Simulate network failure in text mode -> Retry button appears
      repo.nextResult = const Err(AppFailure(code: FailureCode.network));
      await tester.tap(find.text(enStrings.mealInputTextTab));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), 'Chicken');
      await tester.tap(find.text(enStrings.analyzeWithAi));
      await tester.pumpAndSettle();
      expect(find.text(enStrings.errorNetwork), findsWidgets);
      expect(find.text(enStrings.retry), findsOneWidget);
    });

    testWidgets('switching input methods toggles visible UI and supports Arabic RTL + dark theme', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final repo = _FakeAddMealRepository();
      getIt.registerFactory<AddMealCubit>(() => AddMealCubit(repo));

      await tester.pumpWidget(
        _wrapScreen(
          locale: const Locale('ar'),
          theme: getDarkTheme(),
          child: const AddMealScreen(),
        ),
      );
      await tester.pumpAndSettle();

      final arStrings = await S.delegate.load(const Locale('ar'));
      expect(find.text(arStrings.addMealTitle), findsOneWidget);
      expect(find.text(arStrings.describeMealLabel), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.text(arStrings.addMealTitle))),
        TextDirection.rtl,
      );

      await tester.tap(find.text(arStrings.mealInputImageTab));
      await tester.pumpAndSettle();
      expect(find.text(arStrings.describeMealLabel), findsNothing);
      expect(find.text(arStrings.mealPhotoPromptTitle), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('tapping alternative opens MealResultScreen in alternative mode and back restores original', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const original = MealAnalysis(
        name: 'Grilled Chicken Bowl',
        calories: 420,
        healthLabel: 'Healthy Choice',
        macros: Macros(proteinG: 52, carbsG: 45, fatG: 15),
        macrosPercent: MacrosPercent(protein: 45, carbs: 35, fat: 20),
        healthScore: 8.5,
        healthHeadline: 'Great choice!',
        healthSummary: 'Balanced meal.',
        advice: ['Eat slowly.'],
        alternatives: [
          Alternative(
            name: 'Quinoa Bowl',
            calories: 400,
            healthLabel: 'High Fiber',
            macros: Macros(proteinG: 32, carbsG: 50, fatG: 10),
            healthScore: 9.0,
            healthHeadline: 'Excellent!',
            healthSummary: 'Complete protein.',
            advice: ['Add avocado.'],
          ),
        ],
      );

      final repo = _FakeAddMealRepository()
        ..nextResult = Success<MealAnalysis>(original.alternatives.single);
      getIt.registerFactory<MealResultCubit>(() => MealResultCubit(repo));

      final router = GoRouter(
        initialLocation: Routes.mealResultScreen,
        routes: [
          GoRoute(
            path: Routes.mealResultScreen,
            builder: (context, state) => MealResultScreen(
              args: state.extra is MealResultArgs
                  ? state.extra as MealResultArgs
                  : const MealResultArgs(analysis: original),
            ),
          ),
        ],
      );

      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(390, 844),
          builder: (context, _) => MaterialApp.router(
            locale: const Locale('en'),
            supportedLocales: S.delegate.supportedLocales,
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: getLightTheme(),
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();

      final enStrings = await S.delegate.load(const Locale('en'));
      expect(find.text('Grilled Chicken Bowl'), findsOneWidget);
      expect(find.text(enStrings.healthyAlternativesTitle), findsOneWidget);

      await tester.ensureVisible(find.text('Quinoa Bowl'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Quinoa Bowl'));
      await tester.pumpAndSettle();

      expect(find.text('Quinoa Bowl'), findsOneWidget);
      expect(find.text('High Fiber'), findsOneWidget);
      expect(find.text(enStrings.healthyAlternativesTitle), findsNothing);

      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();

      expect(find.text('Grilled Chicken Bowl'), findsOneWidget);
      expect(find.text(enStrings.healthyAlternativesTitle), findsOneWidget);
    });

    testWidgets('MealResultScreen and MealDetailsScreen render localized Arabic RTL cleanly', (
      tester,
    ) async {
      const analysis = MealAnalysis(
        name: 'Grilled Chicken Bowl',
        calories: 420,
        healthLabel: 'Healthy Choice',
        imageQuery: '',
        macros: Macros(proteinG: 52, carbsG: 45, fatG: 15),
        macrosPercent: MacrosPercent(protein: 45, carbs: 35, fat: 20),
        healthScore: 8.5,
        healthHeadline: 'Great choice!',
        healthSummary: 'Balanced meal.',
        advice: ['Eat slowly.'],
        alternatives: [
          Alternative(name: 'Quinoa Bowl', calories: 400, imageQuery: ''),
        ],
      );

      final repo = _FakeAddMealRepository();
      getIt.registerFactory<MealResultCubit>(() => MealResultCubit(repo));

      final arStrings = await S.delegate.load(const Locale('ar'));

      await tester.pumpWidget(
        _wrapScreen(
          locale: const Locale('ar'),
          child: const MealResultScreen(
            args: MealResultArgs(analysis: analysis),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text(arStrings.aiAnalysisResultTitle), findsOneWidget);
      expect(find.text(arStrings.healthyAlternativesTitle), findsOneWidget);
      expect(
        Directionality.of(
          tester.element(find.text(arStrings.aiAnalysisResultTitle)),
        ),
        TextDirection.rtl,
      );

      await tester.pumpWidget(
        _wrapScreen(
          locale: const Locale('ar'),
          child: const MealDetailsScreen(
            args: MealResultArgs(analysis: analysis),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text(arStrings.mealDetailsTitle), findsOneWidget);
      expect(find.text(arStrings.detailedNutritionTitle), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  test('MealAnalysis and Alternative parsing handle legacy and rich payloads', () {
    final parsed = MealAnalysis.fromJson({
      'name': 'Chicken Bowl',
      'calories': 420,
      'alternatives': [
        {'name': 'Legacy Alt', 'calories': 300, 'image_query': 'salad'},
      ],
    });
    expect(parsed.name, 'Chicken Bowl');
    expect(parsed.alternatives.single.name, 'Legacy Alt');
    expect(parsed.alternatives.single.healthScore, 0);
    expect(parsed.alternatives.single.advice, isEmpty);











  });
}
