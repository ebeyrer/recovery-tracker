import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/failures.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/features/check_in/check_in_cubit.dart';
import 'package:recovery_tracker/features/check_in/check_in_state.dart';
import 'package:recovery_tracker/models/check_in.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';

class _MockEntries extends Mock implements EntriesRepository {}

void main() {
  late _MockEntries entries;
  setUpAll(() => registerFallbackValue(CheckIn(
    timestamp: DateTime(2026,4,11), period: CheckInPeriod.am,
    dateLocal: '2026-04-11', overallFeel: 5, mood: 5,
  )));
  setUp(() => entries = _MockEntries());

  blocTest<CheckInCubit, CheckInState>(
    'AM submit writes with sleep fields',
    build: () {
      when(() => entries.addCheckIn(any(), any())).thenAnswer((_) async => const Ok(null));
      return CheckInCubit(uid: 'u1', entries: entries, period: CheckInPeriod.am,
          clock: () => DateTime(2026,4,11,8))
        ..setSleepHours(7.5)..setSleepQuality(7)..setOverall(6)..setMood(6);
    },
    act: (c) async => await c.submit(),
    skip: 4,
    verify: (_) {
      final captured = verify(() => entries.addCheckIn('u1', captureAny())).captured.single as CheckIn;
      expect(captured.period, CheckInPeriod.am);
      expect(captured.sleepHours, 7.5);
      expect(captured.sleepQuality, 7);
    },
  );

  blocTest<CheckInCubit, CheckInState>(
    'PM submit omits sleep fields',
    build: () {
      when(() => entries.addCheckIn(any(), any())).thenAnswer((_) async => const Ok(null));
      return CheckInCubit(uid: 'u1', entries: entries, period: CheckInPeriod.pm,
          clock: () => DateTime(2026,4,11,21))
        ..setOverall(5)..setMood(5);
    },
    act: (c) async => await c.submit(),
    skip: 2,
    verify: (_) {
      final captured = verify(() => entries.addCheckIn('u1', captureAny())).captured.single as CheckIn;
      expect(captured.period, CheckInPeriod.pm);
      expect(captured.sleepHours, isNull);
      expect(captured.sleepQuality, isNull);
    },
  );

  blocTest<CheckInCubit, CheckInState>(
    'permission-denied on duplicate emits already-logged message',
    build: () {
      when(() => entries.addCheckIn(any(), any())).thenAnswer((_) async =>
        const Err(PermissionDeniedFailure('rule denied')));
      return CheckInCubit(uid: 'u1', entries: entries, period: CheckInPeriod.am,
          clock: () => DateTime(2026,4,11,8));
    },
    act: (c) async {
      c.setOverall(5);
      c.setMood(5);
      await c.submit();
    },
    skip: 1,
    expect: () => [
      isA<CheckInState>().having((s) => s.submitting, 'submitting', true),
      isA<CheckInState>()
        .having((s) => s.errorMessage, 'errorMessage', contains('Already logged')),
    ],
  );
}
