
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/google_sign_in_service.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';

import '../../../../core/error/app_failure.dart';
import '../../../../core/error/app_result.dart';
import '../../../../core/error/failure_code.dart';
import '../../../../core/error/mappers/firebase_auth_failure_mapper.dart';
import '../../../../core/error/mappers/google_sign_in_failure_mapper.dart';



class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this._firebaseAuthService,
    required this._googleSignInService,
  });

  final FirebaseAuthService _firebaseAuthService;
  final GoogleSignInService _googleSignInService;

  @override
  User? get currentUser => _firebaseAuthService.currentUser;

  @override
  Stream<User?> get authStateChanges =>
      _firebaseAuthService.authStateChanges;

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

      final verificationFailure = await _requireVerifiedEmail(credential);
      if (verificationFailure != null) return Err(verificationFailure);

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

      final verificationFailure = await _requireVerifiedEmail(credential);
      if (verificationFailure != null) return Err(verificationFailure);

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

      try {
        await _googleSignInService.signOut();
      } catch (_) {
        // Firebase session is already cleared.
      }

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

      try {
        await _googleSignInService.signOut();
      } catch (_) {
        // Account deletion has already succeeded.
      }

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
      return AppFailure(
        code: FailureCode.notConfigured,
        debugDetails: 'Unsupported authentication operation.',
      );
    }

    return AppFailure(
      code: FailureCode.unknown,
      debugDetails: 'Authentication error: ${error.runtimeType}',
    );
  }

  Future<AppFailure?> _requireVerifiedEmail(
    UserCredential credential,
  ) async {
    final user = credential.user;
    if (user == null) {
      return const AppFailure(code: FailureCode.invalidCredentials);
    }

    late final User? refreshedUser;
    try {
      refreshedUser = await _firebaseAuthService.reloadUser();
    } catch (_) {
      await _firebaseAuthService.logout();
      rethrow;
    }

    if (refreshedUser?.emailVerified == true) return null;

    await _firebaseAuthService.logout();
    return const AppFailure(code: FailureCode.emailNotVerified);
  }
}
