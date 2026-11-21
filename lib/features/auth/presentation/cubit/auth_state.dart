import 'package:equatable/equatable.dart';
import 'package:nutrivision/core/error/app_failure.dart';

enum AuthAction {
  login,
  register,
  signInWithGoogle,
  logout,
  sendResetPassword,
  verifyEmail,
  reloadUser,
  deleteAccount,
}

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => const [];
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

final class AuthLoading extends AuthState {
  const AuthLoading({required this.action});

  final AuthAction action;

  @override
  List<Object?> get props => [action];
}

final class AuthSuccess extends AuthState {
  const AuthSuccess({required this.action});

  final AuthAction action;

  @override
  List<Object?> get props => [action];
}

final class AuthFailure extends AuthState {
  const AuthFailure({
    required this.action,
    required this.failure,
  });

  final AuthAction action;
  final AppFailure failure;

  @override
  List<Object?> get props => [
        action,
        failure.code,
        failure.statusCode,
        failure.retryAfter,
        failure.debugDetails,
      ];
}
