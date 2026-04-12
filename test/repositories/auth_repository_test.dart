import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/failures.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/repositories/auth_repository.dart';

class _FakeApple extends Fake implements AppleSignInPort {
  bool throwIt = false;
  @override
  Future<AppleCredential> requestCredential() async {
    if (throwIt) throw const AppleSignInCancelled();
    return const AppleCredential(idToken: 'tok', rawNonce: 'n');
  }
}

void main() {
  late MockFirebaseAuth auth;
  late _FakeApple apple;
  late AuthRepository repo;

  setUp(() {
    auth = MockFirebaseAuth();
    apple = _FakeApple();
    repo = AuthRepository(auth: auth, apple: apple);
  });

  test('signInWithApple returns Ok with uid', () async {
    final res = await repo.signInWithApple();
    expect(res.isOk, true);
    expect(res.valueOrNull, isNotEmpty);
  });

  test('user-cancelled returns AuthFailure', () async {
    apple.throwIt = true;
    final res = await repo.signInWithApple();
    expect(res, isA<Err<String, Failure>>());
    expect(res.failureOrNull, isA<AuthFailure>());
  });

  test('signOut clears current user', () async {
    await repo.signInWithApple();
    expect(auth.currentUser, isNotNull);
    await repo.signOut();
    expect(auth.currentUser, isNull);
  });

  test('currentUid returns null when signed out', () {
    expect(repo.currentUid, isNull);
  });
}
