import 'dart:async';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/features/auth/auth_bloc.dart';
import 'package:recovery_tracker/features/auth/auth_event.dart';
import 'package:recovery_tracker/features/auth/auth_state.dart';
import 'package:recovery_tracker/models/user_profile.dart';
import 'package:recovery_tracker/repositories/auth_repository.dart';
import 'package:recovery_tracker/repositories/user_repository.dart';

class _MockAuth extends Mock implements AuthRepository {}
class _MockUser extends Mock implements UserRepository {}

void main() {
  late _MockAuth auth;
  late _MockUser users;
  late StreamController<String?> uidStream;

  setUp(() {
    auth = _MockAuth();
    users = _MockUser();
    uidStream = StreamController<String?>.broadcast();
    when(() => auth.watchUid()).thenAnswer((_) => uidStream.stream);
  });
  tearDown(() => uidStream.close());

  blocTest<AuthBloc, AuthState>(
    'unauthenticated when uid stream emits null',
    build: () => AuthBloc(auth: auth, users: users),
    act: (b) => uidStream.add(null),
    expect: () => [const AuthState.unauthenticated()],
  );

  blocTest<AuthBloc, AuthState>(
    'needsSetup when uid present but no profile doc',
    build: () {
      when(() => users.getProfile('u1')).thenAnswer((_) async => const Ok(null));
      return AuthBloc(auth: auth, users: users);
    },
    act: (b) => uidStream.add('u1'),
    expect: () => [
      const AuthState.loading(),
      const AuthState.needsSetup(uid: 'u1'),
    ],
  );

  blocTest<AuthBloc, AuthState>(
    'authenticated when profile exists',
    build: () {
      final profile = UserProfile(
        uid: 'u1', displayName: 'E', injuryStartDate: DateTime(2026,4,1),
        timezone: 'America/Chicago', amCheckinTime: '08:00', pmCheckinTime: '21:00',
        notificationsEnabled: true, createdAt: DateTime(2026,4,11),
      );
      when(() => users.getProfile('u1')).thenAnswer((_) async => Ok(profile));
      return AuthBloc(auth: auth, users: users);
    },
    act: (b) => uidStream.add('u1'),
    expect: () => [
      const AuthState.loading(),
      isA<AuthState>().having((s) => s.runtimeType.toString(), 'state', contains('Authenticated')),
    ],
  );

  blocTest<AuthBloc, AuthState>(
    'SignInPressed dispatches Apple sign-in',
    build: () {
      when(() => auth.signInWithApple()).thenAnswer((_) async => const Ok('u1'));
      when(() => users.getProfile('u1')).thenAnswer((_) async => const Ok(null));
      return AuthBloc(auth: auth, users: users);
    },
    act: (b) => b.add(const SignInPressed()),
    verify: (_) => verify(() => auth.signInWithApple()).called(1),
  );
}
