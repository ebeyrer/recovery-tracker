import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/core/failures.dart';
import 'package:recovery_tracker/core/result.dart';

void main() {
  test('Ok holds value', () {
    const r = Ok<int, Failure>(42);
    expect(r.isOk, true);
    expect(r.valueOrNull, 42);
    expect(r.failureOrNull, isNull);
  });

  test('Err holds failure', () {
    const r = Err<int, Failure>(NetworkFailure('offline'));
    expect(r.isOk, false);
    expect(r.failureOrNull, isA<NetworkFailure>());
    expect(r.valueOrNull, isNull);
  });

  test('failure subtypes', () {
    expect(const NetworkFailure('x'), isA<Failure>());
    expect(const AuthFailure('x'), isA<Failure>());
    expect(const PermissionDeniedFailure('x'), isA<Failure>());
    expect(const NotFoundFailure('x'), isA<Failure>());
    expect(const UnknownFailure('x'), isA<Failure>());
  });
}
