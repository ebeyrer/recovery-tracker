import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/features/today/today_bloc.dart';
import 'package:recovery_tracker/features/today/today_event.dart';
import 'package:recovery_tracker/features/today/today_state.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/user_profile.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';
import 'package:recovery_tracker/repositories/user_repository.dart';

class _MockUsers extends Mock implements UserRepository {}
class _MockEntries extends Mock implements EntriesRepository {}

void main() {
  late _MockUsers users;
  late _MockEntries entries;
  setUpAll(() => registerFallbackValue(CheckInPeriod.am));
  setUp(() { users = _MockUsers(); entries = _MockEntries(); });

  UserProfile profile({String pm = '21:00', DateTime? injury}) => UserProfile(
    uid: 'u1', displayName: 'Evan', injuryStartDate: injury ?? DateTime(2026, 3, 1),
    timezone: 'America/New_York', amCheckinTime: '08:00', pmCheckinTime: pm,
    notificationsEnabled: true, createdAt: DateTime(2026, 3, 1));

  blocTest<TodayBloc, TodayState>(
    'a missed AM check-in gives way to PM once the PM time has come',
    build: () {
      when(() => users.getProfile('u1')).thenAnswer((_) async => Ok(profile(pm: '20:30')));
      when(() => entries.getCheckIn('u1', any(), any())).thenAnswer((_) async => const Ok(null));
      return TodayBloc(uid: 'u1', users: users, entries: entries, clock: () => DateTime(2026, 4, 11, 20, 5));
    },
    act: (b) => b.add(const TodayRefresh()),
    skip: 1,
    expect: () => [isA<TodayLoaded>().having((s) => s.heroPeriod, 'hero', CheckInPeriod.pm)],
  );

  blocTest<TodayBloc, TodayState>(
    'looks up check-ins by the local calendar date',
    build: () {
      when(() => users.getProfile('u1')).thenAnswer((_) async => Ok(profile()));
      when(() => entries.getCheckIn('u1', any(), any())).thenAnswer((_) async => const Ok(null));
      return TodayBloc(uid: 'u1', users: users, entries: entries, clock: () => DateTime(2026, 4, 11, 23, 59));
    },
    act: (b) => b.add(const TodayRefresh()),
    verify: (_) {
      verify(() => entries.getCheckIn('u1', '2026-04-11', CheckInPeriod.am)).called(1);
      verify(() => entries.getCheckIn('u1', '2026-04-11', CheckInPeriod.pm)).called(1);
    },
  );

  blocTest<TodayBloc, TodayState>(
    'day of recovery is right after the spring DST switch',
    build: () {
      when(() => users.getProfile('u1')).thenAnswer((_) async => Ok(profile(injury: DateTime(2026, 3, 1))));
      when(() => entries.getCheckIn('u1', any(), any())).thenAnswer((_) async => const Ok(null));
      return TodayBloc(uid: 'u1', users: users, entries: entries, clock: () => DateTime(2026, 3, 10, 9));
    },
    act: (b) => b.add(const TodayRefresh()),
    skip: 1,
    expect: () => [isA<TodayLoaded>().having((s) => s.dayOfRecovery, 'day', 10)],
  );

  blocTest<TodayBloc, TodayState>(
    'shows an error when the profile is missing',
    build: () {
      when(() => users.getProfile('u1')).thenAnswer((_) async => const Ok(null));
      return TodayBloc(uid: 'u1', users: users, entries: entries, clock: () => DateTime(2026, 4, 11, 9));
    },
    act: (b) => b.add(const TodayRefresh()),
    expect: () => [const TodayLoading(), const TodayError('Profile not found')],
  );
}
