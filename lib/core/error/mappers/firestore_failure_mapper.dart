// Intended path: lib/core/error/mappers/firestore_failure_mapper.dart
//
// Converts errors thrown by FirestoreService into AppFailure, following
// the exact pattern of FirebaseAuthFailureMapper and DioFailureMapper
// (abstract final class, one static map method, debugDetails for logs).
//
// Repositories / Cubits use it like AuthRepositoryImpl uses
// FirebaseAuthFailureMapper: catch FirestoreServiceException and
// return Err(FirestoreFailureMapper.map(e)).
//
// No new FailureCode values were needed: every Firestore error maps to
// an existing code, and AppFailure.message / messageKey already cover
// all of them — so app_failure.dart and failure_code.dart need NO change.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';

abstract final class FirestoreFailureMapper {
  static AppFailure map(Object error) {
    if (error is FirestoreServiceException) {
      return AppFailure(
        code: error.code,
        statusCode: error.statusCode,
        debugDetails: error.debugDetails,
      );
    }
    if (error is FirebaseException) {
      return AppFailure(
        code: codeFromFirebaseException(error.code),
        debugDetails: 'FirebaseException: ${error.code}',
      );
    }
    if (error is FormatException) {
      return AppFailure(
        code: FailureCode.invalidResponse,
        debugDetails: error.message,
      );
    }
    return AppFailure(
      code: FailureCode.unknown,
      debugDetails: error.toString(),
    );
  }

  /// Maps a FirebaseException.code string to a FailureCode.
  /// Same mapping as FirestoreService._mapFirebaseException — kept in
  /// sync deliberately so service and mapper never disagree.
  static FailureCode codeFromFirebaseException(String code) {
    return switch (code) {
      'permission-denied' => FailureCode.forbidden,
      'unauthenticated' => FailureCode.unauthorized,
      'not-found' => FailureCode.notFound,
      'unavailable' => FailureCode.network,
      'deadline-exceeded' => FailureCode.timeout,
      'resource-exhausted' => FailureCode.rateLimited,
      'invalid-argument' => FailureCode.invalidInput,
      'cancelled' => FailureCode.cancelled,
      _ => FailureCode.unknown,
    };
  }
}
