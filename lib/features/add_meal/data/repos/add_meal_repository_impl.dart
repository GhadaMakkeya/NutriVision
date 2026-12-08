import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/app_result.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/services/imagebb/imagebb_service.dart';
import '../../domain/repos/add_meal_repository.dart';
import '../models/meal_analysis.dart';
import '../services/meal_analysis_service.dart';

class AddMealRepositoryImpl implements AddMealRepository {
  const AddMealRepositoryImpl(
    this._service, {
    FirestoreService? firestoreService,
    ImageBBService? imageBBService,
    FirebaseAuthService? authService,
  })  : _firestoreService = firestoreService,
        _imageBBService = imageBBService,
        _authService = authService;

  final MealAnalysisService _service;
  final FirestoreService? _firestoreService;
  final ImageBBService? _imageBBService;
  final FirebaseAuthService? _authService;

  @override
  Future<AppResult<MealAnalysis>> analyzeMeal({
    String? imagePath,
    String? description,
  }) async {
    final hasImage = imagePath != null && imagePath.trim().isNotEmpty;
    final hasDescription =
        description != null && description.trim().isNotEmpty;

    if (!hasImage && !hasDescription) {
      return const Err(AppFailure(code: FailureCode.invalidInput));
    }

    // Enforce one input method per request.
    if (hasImage && hasDescription) {
      return const Err(AppFailure(code: FailureCode.invalidInput));
    }

    try {
      final result = await _service.analyze(
        description: hasDescription ? description.trim() : null,
        image: hasImage ? File(imagePath) : null,
      );
      return Success(result);
    } on MealAnalysisException catch (e) {
      return Err(
        AppFailure(
          code: e.code,
          statusCode: e.statusCode,
          customMessage: e.serverMessage,
        ),
      );
    } catch (e) {
      return Err(
        AppFailure(
          code: FailureCode.unknown,
          debugDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<AppResult<String>> saveMeal({
    required MealAnalysis analysis,
    String? imagePath,
    String? existingImageUrl,
  }) async {
    final userId = _authService?.currentUser?.uid;
    if (userId == null || userId.trim().isEmpty) {
      return const Err(AppFailure(code: FailureCode.unknown));
    }
    final firestore = _firestoreService;
    if (firestore == null) {
      return const Err(AppFailure(code: FailureCode.unknown));
    }

    try {
      String? imageUrl = existingImageUrl?.trim().isNotEmpty == true
          ? existingImageUrl!.trim()
          : null;

      if (imageUrl == null && imagePath != null && imagePath.trim().isNotEmpty) {
        final trimmedPath = imagePath.trim();
        if (trimmedPath.startsWith('http://') ||
            trimmedPath.startsWith('https://')) {
          imageUrl = trimmedPath;
        } else if (_imageBBService != null) {
          debugPrint('[SaveMeal] Uploading image to ImageBB...');
          imageUrl = await _imageBBService.uploadImage(trimmedPath);
          debugPrint('[SaveMeal] ImageBB upload succeeded.');
        }
      }

      debugPrint('[SaveMeal] Saving meal to Firestore...');
      final mealId = await firestore.saveMeal(
        userId: userId,
        analysis: analysis,
        imageUrl: imageUrl,
      );
      debugPrint('[SaveMeal] Firestore save succeeded (mealId: $mealId).');
      return Success(mealId);
    } on ImageBBException catch (e) {
      debugPrint(
        '[SaveMeal] ImageBB upload failed: code=${e.code}, status=${e.statusCode}',
      );
      return Err(
        AppFailure(
          code: e.code,
          statusCode: e.statusCode,
          customMessage: e.serverMessage,
        ),
      );
    } on FirestoreServiceException catch (e) {
      debugPrint(
        '[SaveMeal] Firestore save failed: code=${e.code}, details=${e.debugDetails}',
      );
      return Err(
        AppFailure(
          code: e.code,
          statusCode: e.statusCode,
          debugDetails: e.debugDetails,
        ),
      );
    } catch (e) {
      debugPrint('[SaveMeal] Unexpected error: $e');
      return Err(
        AppFailure(
          code: FailureCode.unknown,
          debugDetails: e.toString(),
        ),
      );
    }
  }
}
