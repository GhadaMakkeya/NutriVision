import 'dart:io';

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
    required this._authService,
    required this._firestoreService,
    required this._imageBBService,
  });

  final MealAnalysisService _service;
  final FirebaseAuthService _authService;
  final FirestoreService _firestoreService;
  final ImageBBService _imageBBService;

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
    String? imageUrl,
  }) async {
    final userId = _authService.currentUser?.uid.trim();
    if (userId == null || userId.isEmpty) {
      return const Err(AppFailure(code: FailureCode.unauthorized));
    }

    try {
      final localPath = _normalizeLocalPath(imagePath);
      final String? finalImageUrl;

      if (localPath != null) {
        // Case 1: User selected a local image from their device — ALWAYS
        // takes priority over any remote image URL returned by AI analysis.
        finalImageUrl = await _imageBBService.uploadImage(localPath);
      } else {
        // Case 2: No local image — reuse an existing remote HTTP(S) URL
        // from the analysis result without re-uploading to ImageBB.
        finalImageUrl = _firstValidHostedUrl([
          imageUrl,
          analysis.imageUrl,
          imagePath,
        ]);
      }

      final mealId = await _firestoreService.saveMeal(
        userId: userId,
        analysis: analysis.withoutAlternatives(),
        imageUrl: finalImageUrl,
      );
      return Success(mealId);
    } on ImageBBException catch (e) {
      return Err(
        AppFailure(
          code: e.code,
          statusCode: e.statusCode,
          debugDetails: e.serverMessage,
        ),
      );
    } on FirestoreServiceException catch (e) {
      return Err(
        AppFailure(
          code: e.code,
          statusCode: e.statusCode,
          debugDetails: e.debugDetails,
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

  String? _normalizeLocalPath(String? candidate) {
    final trimmed = candidate?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    if (_isRemoteHttpUrl(trimmed)) return null;

    final uri = Uri.tryParse(trimmed);
    if (uri != null && uri.scheme.toLowerCase() == 'file') {
      final filePath = uri.toFilePath().trim();
      return filePath.isEmpty ? null : filePath;
    }
    return trimmed;
  }

  bool _isRemoteHttpUrl(String value) {
    final uri = Uri.tryParse(value);
    if (uri == null) return false;
    final scheme = uri.scheme.toLowerCase();
    return (scheme == 'http' || scheme == 'https') && uri.host.isNotEmpty;
  }

  String? _firstValidHostedUrl(List<String?> candidates) {
    for (final candidate in candidates) {
      final trimmed = candidate?.trim();
      if (trimmed == null || trimmed.isEmpty) continue;
      if (_isRemoteHttpUrl(trimmed)) {
        return trimmed;
      }
    }
    return null;
  }
}
