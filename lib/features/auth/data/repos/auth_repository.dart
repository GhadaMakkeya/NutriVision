
import 'package:firebase_auth/firebase_auth.dart';

import 'package:nutrivision/core/error/app_result.dart';

abstract interface class AuthRepository {
  User? get currentUser;

  Stream<User?> get authStateChanges;

  Stream<User?> get userChanges;

  Future<AppResult<UserCredential>> login({
    required String email,
    required String password,
  });

  Future<AppResult<UserCredential>> register({
    required String email,
    required String password,
    String? displayName,
  });

  Future<AppResult<UserCredential>> signInWithGoogle();

  Future<AppResult<void>> logout();

  Future<AppResult<void>> sendResetPassword({
    required String email,
  });

  Future<AppResult<void>> verifyEmail();

  Future<AppResult<User?>> reloadUser();

  Future<AppResult<void>> deleteAccount();
}
