import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/features/today/today_bloc.dart';
import 'package:recovery_tracker/features/today/today_event.dart';
import 'package:recovery_tracker/features/today/today_state.dart';
import 'package:recovery_tracker/models/check_in.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/user_profile.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';
import 'package:recovery_tracker/repositories/user_repository.dart';

class _MockUsers extends Mock implements UserRepository {}
class _MockEntries extends Mock implements EntriesRepository {}

void main() {
  late _MockUsers users;
  late _MockEntries entries;

  setUpAll(() {
    registerFallbackValue(CheckInPeriod.am);
  });

  setUp(() { users = _MockUsers(); entries = _MockEntries(); });

  UserProfile profile() => UserProfile(
    uid: 'u1', displayName: 'Evan',
    injuryStartDate: DateTime(2026, 4, 1),
    timezone: 'America/Chicago',
    amCheckinTime: '08:00', pmCheckinTime: '21:00',
    notificationsEnabled: true, createdAt: DateTime(2026, 4, 11),
  );

  blocTest<TodayBloc, TodayState>(
    'Refresh emits loaded with computed dayOfRecovery',
    build: () {
      when(() => users.getProfile('u1')).thenAnswer((_) async => Ok(profile()));
      when(() => entries.getCheckIn('u1', any(), any())).thenAnswer((_) async => const Ok(null));
      return TodayBloc(uid: 'u1', users: users, entries: entries,
        clock: () => DateTime(2026, 4, 11, 9));
    },
    act: (b) => b.add(const TodayRefresh()),
    skip: 1,
    expect: () => [
      isA<TodayLoaded>()
        .having((s) => s.dayOfRecovery, 'day', 11)
        .having((s) => s.amDone, 'amDone', false)
        .having((s) => s.pmDone, 'pmDone', false)
        .having((s) => s.heroPeriod, 'hero', CheckInPeriod.am),
    ],
  );

  blocTest<TodayBloc, TodayState>(
    'switches hero to PM when AM done',
    build: () {
      when(() => users.getProfile('u1')).thenAnswer((_) async => Ok(profile()));
      when(() => entries.getCheckIn('u1', '2026-04-11', CheckInPeriod.am))
        .thenAnswer((_) async => Ok(CheckIn(
          timestamp: DateTime(2026,4,11,8), period: CheckInPeriod.am,
          dateLocal: '2026-04-11', overallFeel: 6, mood: 5,
        )));
      when(() => entries.getCheckIn('u1', '2026-04-11', CheckInPeriod.pm))
        .thenAnswer((_) async => const Ok(null));
      return TodayBloc(uid: 'u1', users: users, entries: entries,
        clock: () => DateTime(2026, 4, 11, 14));
    },
    act: (b) => b.add(const TodayRefresh()),
    skip: 1,
    expect: () => [
      isA<TodayLoaded>().having((s) => s.heroPeriod, 'hero', CheckInPeriod.pm),
    ],
  );

  blocTest<TodayBloc, TodayState>(
    'heroPeriod null when both done',
    build: () {
      when(() => users.getProfile('u1')).thenAnswer((_) async => Ok(profile()));
      when(() => entries.getCheckIn('u1', any(), any()))
        .thenAnswer((_) async => Ok(CheckIn(
          timestamp: DateTime(2026,4,11), period: CheckInPeriod.am,
          dateLocal: '2026-04-11', overallFeel: 6, mood: 5,
        )));
      return TodayBloc(uid: 'u1', users: users, entries: entries,
        clock: () => DateTime(2026, 4, 11, 22));
    },
    act: (b) => b.add(const TodayRefresh()),
    skip: 1,
    expect: () => [isA<TodayLoaded>().having((s) => s.heroPeriod, 'hero', isNull)],
  );
}
