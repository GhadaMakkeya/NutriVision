import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/app_result.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this.repository) : super(const AuthInitial());

  final AuthRepository repository;

  User? get currentUser => repository.currentUser;

  Future<void> login({required String email, required String password}) {
    return execute(
      AuthAction.login,
      () => repository.login(email: email, password: password),
    );
  }

  Future<void> register({
    required String email,
    required String password,
    String? displayName,
  }) {
    return execute(
      AuthAction.register,
      () => repository.register(
        email: email,
        password: password,
        displayName: displayName,
      ),
    );
  }

  Future<void> signInWithGoogle() {
    return execute(AuthAction.signInWithGoogle, repository.signInWithGoogle);
  }

  Future<void> logout() {
    return execute(AuthAction.logout, repository.logout);
  }

  Future<void> sendResetPassword({required String email}) {
    return execute(
      AuthAction.sendResetPassword,
      () => repository.sendResetPassword(email: email),
    );
  }

  Future<void> verifyEmail() {
    return execute(AuthAction.verifyEmail, repository.verifyEmail);
  }

  Future<void> reloadUser() {
    return execute(AuthAction.reloadUser, repository.reloadUser);
  }

  Future<void> deleteAccount() {
    return execute(AuthAction.deleteAccount, repository.deleteAccount);
  }

  Future<void> execute<T>(
    AuthAction action,
    Future<AppResult<T>> Function() operation,
  ) async {
    if (isClosed || state is AuthLoading) return;

    emit(AuthLoading(action: action));

    late final AppResult<T> result;

    try {
      result = await operation();
    } catch (error) {
      if (isClosed) return;

      emit(
        AuthFailure(
          action: action,
          failure: AppFailure(
            code: FailureCode.unknown,
            debugDetails:
                'Unexpected authentication error: ${error.runtimeType}',
          ),
        ),
      );

      return;
    }

    if (isClosed) return;

    result.when<void>(
      onSuccess: (value) {
        final isNewUser =
            action == AuthAction.register ||
            (action == AuthAction.signInWithGoogle &&
                value is UserCredential &&
                value.additionalUserInfo?.isNewUser == true);
        emit(AuthSuccess(action: action, isNewUser: isNewUser));
      },
      onError: (failure) {
        emit(AuthFailure(action: action, failure: failure));
      },
    );
  }
}
