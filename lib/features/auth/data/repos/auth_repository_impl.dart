
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/app_result.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/core/error/mappers/firebase_auth_failure_mapper.dart';
import 'package:nutrivision/core/error/mappers/google_sign_in_failure_mapper.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/google_sign_in_service.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required FirebaseAuthService firebaseAuthService,
    required GoogleSignInService googleSignInService,
  }) : this._(firebaseAuthService, googleSignInService);

  AuthRepositoryImpl._(
    this._firebaseAuthService,
    this._googleSignInService,
  );

  final FirebaseAuthService _firebaseAuthService;
  final GoogleSignInService _googleSignInService;

  @override
  User? get currentUser => _firebaseAuthService.currentUser;

  @override
  Stream<User?> get authStateChanges =>
      _firebaseAuthService.authStateChanges;

  @override
  Stream<User?> get userChanges => _firebaseAuthService.userChanges;

  // Login
  @override
  Future<AppResult<UserCredential>> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuthService.login(
        email: email.trim(),
        password: password,
      );

      final failure = await requireVerifiedEmail(credential);

      if (failure != null) {
        return Err(failure);
      }

      return Success(credential);
    } catch (error) {
      return Err(mapError(error));
    }
  }

  // Register
  @override
  Future<AppResult<UserCredential>> register({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      final credential = await _firebaseAuthService.register(
        email: email.trim(),
        password: password,
        displayName: displayName,
      );

      return Success(credential);
    } catch (error) {
      return Err(mapError(error));
    }
  }

  // Google Sign-In
  @override
  Future<AppResult<UserCredential>> signInWithGoogle() async {
    try {
      final idToken = await _googleSignInService.getIdToken();

      final googleCredential = GoogleAuthProvider.credential(
        idToken: idToken,
      );

      final credential =
          await _firebaseAuthService.signInWithCredential(
        googleCredential,
      );

      final failure = await requireVerifiedEmail(credential);

      if (failure != null) {
        return Err(failure);
      }

      return Success(credential);
    } catch (error) {
      return Err(mapError(error));
    }
  }

  // Logout
  @override
  Future<AppResult<void>> logout() async {
    try {
      await _firebaseAuthService.logout();

      await signOutGoogleSafely();

      return const Success<void>(null);
    } catch (error) {
      return Err(mapError(error));
    }
  }

  // Password Reset
  @override
  Future<AppResult<void>> sendResetPassword({
    required String email,
  }) async {
    try {
      await _firebaseAuthService.sendResetPassword(email.trim());

      return const Success<void>(null);
    } catch (error) {
      return Err(mapError(error));
    }
  }

  // Email Verification
  @override
  Future<AppResult<void>> verifyEmail() async {
    if (currentUser == null) {
      return const Err(
        AppFailure(code: FailureCode.unauthorized),
      );
    }

    try {
      await _firebaseAuthService.verifyEmail();

      return const Success<void>(null);
    } catch (error) {
      return Err(mapError(error));
    }
  }

  // Reload User
  @override
  Future<AppResult<User?>> reloadUser() async {
    if (currentUser == null) {
      return const Err(
        AppFailure(code: FailureCode.unauthorized),
      );
    }

    try {
      final user = await _firebaseAuthService.reloadUser();

      return Success(user);
    } catch (error) {
      return Err(mapError(error));
    }
  }

  // Delete Account
  @override
  Future<AppResult<void>> deleteAccount() async {
    if (currentUser == null) {
      return const Err(
        AppFailure(code: FailureCode.unauthorized),
      );
    }

    try {
      await _firebaseAuthService.deleteAccount();

      await signOutGoogleSafely();

      return const Success<void>(null);
    } catch (error) {
      return Err(mapError(error));
    }
  }

  // Error Mapping
  AppFailure mapError(Object error) {
    if (error is FirebaseAuthException) {
      return FirebaseAuthFailureMapper.map(error);
    }

    if (error is GoogleSignInException) {
      return GoogleSignInFailureMapper.map(error);
    }

    if (error is FormatException) {
      return AppFailure(
        code: FailureCode.invalidResponse,
        debugDetails: error.message,
      );
    }

    if (error is UnsupportedError) {
      return const AppFailure(
        code: FailureCode.notConfigured,
        debugDetails: 'Unsupported authentication operation.',
      );
    }

    return AppFailure(
      code: FailureCode.unknown,
      debugDetails: 'Authentication error: ${error.runtimeType}',
    );
  }

  // Email Verification
  Future<AppFailure?> requireVerifiedEmail(
    UserCredential credential,
  ) async {
    final user = credential.user;

    if (user == null) {
      return const AppFailure(
        code: FailureCode.invalidCredentials,
      );
    }

    late final User? refreshedUser;

    try {
      refreshedUser = await _firebaseAuthService.reloadUser();
    } catch (_) {
      await clearAuthSessionSafely();
      rethrow;
    }

    if (refreshedUser?.emailVerified == true) {
      return null;
    }

    return const AppFailure(
      code: FailureCode.emailNotVerified,
    );
  }

  // Best-effort cleanup without masking the original operation result.
  Future<void> clearAuthSessionSafely() async {
    try {
      await _firebaseAuthService.logout();
    } catch (_) {
      // Preserve the original error.
    }

    await signOutGoogleSafely();
  }

  Future<void> signOutGoogleSafely() async {
    try {
      await _googleSignInService.signOut();
    } catch (_) {
      // Firebase session may already be cleared.
    }
  }
}
