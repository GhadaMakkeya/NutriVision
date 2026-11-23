
import 'app_failure.dart';

sealed class AppResult<T> {
  const AppResult();

  bool get isSuccess => this is Success<T>;

  bool get isFailure => this is Err<T>;

  T? get dataOrNull => switch (this) {
        Success<T>(:final data) => data,
        Err<T>() => null,
      };

  AppFailure? get failureOrNull => switch (this) {
        Success<T>() => null,
        Err<T>(:final failure) => failure,
      };

  R when<R>({
    required R Function(T data) onSuccess,
    required R Function(AppFailure failure) onError,
  }) {
    return switch (this) {
      Success<T>(:final data) => onSuccess(data),
      Err<T>(:final failure) => onError(failure),
    };
  }
}

final class Success<T> extends AppResult<T> {
  const Success(this.data);

  final T data;
}

final class Err<T> extends AppResult<T> {
  const Err(this.failure);

  final AppFailure failure;
}
