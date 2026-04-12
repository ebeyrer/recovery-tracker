import 'failures.dart';

sealed class Result<T, F extends Failure> {
  const Result();
  bool get isOk => this is Ok<T, F>;
  T? get valueOrNull => switch (this) { Ok<T, F>(value: final v) => v, Err<T, F>() => null };
  F? get failureOrNull => switch (this) { Ok<T, F>() => null, Err<T, F>(failure: final f) => f };
}

class Ok<T, F extends Failure> extends Result<T, F> {
  final T value;
  const Ok(this.value);
}

class Err<T, F extends Failure> extends Result<T, F> {
  final F failure;
  const Err(this.failure);
}
