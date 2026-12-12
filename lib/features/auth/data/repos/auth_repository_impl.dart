import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/app_result.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/core/error/mappers/firebase_auth_failure_mapper.dart';
import 'package:nutrivision/core/error/mappers/google_sign_in_failure_mapper.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/services/firebase/google_sign_in_service.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required FirebaseAuthService firebaseAuthService,
    required GoogleSignInService googleSignInService,
    required FirestoreService firestoreService,
  }) : this._(firebaseAuthService, googleSignInService, firestoreService);

  AuthRepositoryImpl._(
    this._firebaseAuthService,
    this._googleSignInService,
    this._firestoreService,
  );

  final FirebaseAuthService _firebaseAuthService;
  final GoogleSignInService _googleSignInService;
  final FirestoreService _firestoreService;

  @override
  User? get currentUser => _firebaseAuthService.currentUser;

  @override
  Stream<User?> get authStateChanges => _firebaseAuthService.authStateChanges;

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

      final user = credential.user;
      if (user != null) {
        try {
          var name = displayName?.trim().isNotEmpty == true
              ? displayName!.trim()
              : user.displayName?.trim() ?? '';
          if (name.isEmpty) {
            name = (user.email ?? email.trim()).split('@').first;
          }
          await _firestoreService.createUserProfile(
            userId: user.uid,
            name: name,
            email: user.email ?? email.trim(),
            initialSetupComplete: false,
          );
        } catch (_) {
          // Auth account creation succeeded; profile creation is best-effort.
        }
      }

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

      final googleCredential = GoogleAuthProvider.credential(idToken: idToken);

      final credential = await _firebaseAuthService.signInWithCredential(
        googleCredential,
      );

      final user = credential.user;
      if (user != null) {
        final isNewUser = credential.additionalUserInfo?.isNewUser == true;
        if (isNewUser) {
          _firestoreService.markInitialSetupPending(user.uid);
        }
        try {
          final profile = await _firestoreService.getUserProfile(user.uid);
          if (profile == null) {
            final email = user.email ?? '';
            final displayName = user.displayName?.trim() ?? '';
            // A missing NutriVision profile means this user is new to the app,
            // even if Firebase recognizes the Google account already.
            _firestoreService.markInitialSetupPending(user.uid);
            await _firestoreService.createUserProfile(
              userId: user.uid,
              name: displayName.isNotEmpty
                  ? displayName
                  : email.split('@').first,
              email: email,
              initialSetupComplete: false,
            );
          } else if (isNewUser || !profile.hasInitialSetupStatus) {
            _firestoreService.markInitialSetupPending(user.uid);
            await _firestoreService.persistInitialSetupPending(user.uid);
          } else if (!profile.initialSetupComplete) {
            _firestoreService.markInitialSetupPending(user.uid);
          }
        } catch (_) {
          // Auth sign-in succeeded; profile creation is best-effort.
        }
      }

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
  Future<AppResult<void>> sendResetPassword({required String email}) async {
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
      return const Err(AppFailure(code: FailureCode.unauthorized));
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
      return const Err(AppFailure(code: FailureCode.unauthorized));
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
      return const Err(AppFailure(code: FailureCode.unauthorized));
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
  Future<AppFailure?> requireVerifiedEmail(UserCredential credential) async {
    final user = credential.user;

    if (user == null) {
      return const AppFailure(code: FailureCode.invalidCredentials);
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

    return const AppFailure(code: FailureCode.emailNotVerified);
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
