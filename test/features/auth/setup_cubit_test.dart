import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/failures.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/features/auth/setup_cubit.dart';
import 'package:recovery_tracker/features/auth/setup_state.dart';
import 'package:recovery_tracker/models/user_profile.dart';
import 'package:recovery_tracker/repositories/notifications_repository.dart';
import 'package:recovery_tracker/repositories/user_repository.dart';

class _MockUsers extends Mock implements UserRepository {}

class _MockNotif extends Mock implements NotificationsRepository {
  @override Future<bool> requestPermission() async => true;
}

void main() {
  late _MockUsers users;
  setUp(() => users = _MockUsers());
  setUpAll(() => registerFallbackValue(UserProfile(
    uid: 'u', displayName: 'x', injuryStartDate: DateTime(2026,4,1),
    timezone: 'UTC', amCheckinTime: '08:00', pmCheckinTime: '21:00',
    notificationsEnabled: true, createdAt: DateTime(2026,4,11),
  )));

  blocTest<SetupCubit, SetupState>(
    'submit creates profile and emits done',
    build: () {
      when(() => users.createProfile(any())).thenAnswer((_) async => const Ok(null));
      return SetupCubit(users: users, uid: 'u1', notifications: _MockNotif());
    },
    act: (c) async {
      c.setDisplayName('Evan');
      c.setInjuryDate(DateTime(2026,4,1));
      c.setTimezone('America/Chicago');
      await c.submit();
    },
    skip: 3,
    expect: () => [
      isA<SetupState>().having((s) => s.submitting, 'submitting', true),
      isA<SetupState>().having((s) => s.done, 'done', true),
    ],
  );

  blocTest<SetupCubit, SetupState>(
    'submit emits error message on failure',
    build: () {
      when(() => users.createProfile(any())).thenAnswer((_) async =>
          const Err(NetworkFailure('offline')));
      return SetupCubit(users: users, uid: 'u1', notifications: _MockNotif());
    },
    seed: () => const SetupState(displayName: 'Evan', injuryDate: null, timezone: 'UTC',
                                 amCheckinTime: '08:00', pmCheckinTime: '21:00'),
    act: (c) async {
      c.setInjuryDate(DateTime(2026,4,1));
      await c.submit();
    },
    skip: 1,
    expect: () => [
      isA<SetupState>().having((s) => s.submitting, 'submitting', true),
      isA<SetupState>().having((s) => s.errorMessage, 'errorMessage', 'offline'),
    ],
  );
}
