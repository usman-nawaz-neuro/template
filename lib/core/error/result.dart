import 'package:template/core/error/failure.dart';

sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;

  bool get isFailure => this is Err<T>;

  T? get dataOrNull => switch (this) {
    Success<T>(:final data) => data,
    Err<T>() => null,
  };

  Failure? get failureOrNull => switch (this) {
    Success<T>() => null,
    Err<T>(:final failure) => failure,
  };

  R fold<R>(R Function(T data) onSuccess, R Function(Failure f) onFailure) =>
      switch (this) {
        Success<T>(:final data) => onSuccess(data),
        Err<T>(:final failure) => onFailure(failure),
      };

  Result<R> map<R>(R Function(T data) transform) => switch (this) {
    Success<T>(:final data) => Success<R>(transform(data)),
    Err<T>(:final failure) => Err<R>(failure),
  };
}

final class Success<T> extends Result<T> {
  final T data;

  const Success(this.data);

  @override
  String toString() => 'Success<$T>($data)';
}

final class Err<T> extends Result<T> {
  final Failure failure;

  const Err(this.failure);

  @override
  String toString() => 'Err<$T>($failure)';
}
