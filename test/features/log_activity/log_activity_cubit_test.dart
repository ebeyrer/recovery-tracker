import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/features/log_activity/log_activity_cubit.dart';
import 'package:recovery_tracker/features/log_activity/log_activity_state.dart';
import 'package:recovery_tracker/models/activity_entry.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';

class _MockEntries extends Mock implements EntriesRepository {}

void main() {
  late _MockEntries entries;
  setUpAll(() => registerFallbackValue(ActivityEntry(
    timestamp: DateTime(2026,4,11), activityType: ActivityType.driving,
    effectOnSymptoms: EffectOnSymptoms.neutral,
  )));
  setUp(() => entries = _MockEntries());

  blocTest<LogActivityCubit, LogActivityState>(
    'submit calls repo and emits done',
    build: () {
      when(() => entries.addActivity(any(), any())).thenAnswer((_) async => const Ok('a1'));
      return LogActivityCubit(uid: 'u1', entries: entries);
    },
    act: (c) async {
      c.setType(ActivityType.driving);
      c.setEffect(EffectOnSymptoms.worsened);
      await c.submit();
    },
    skip: 2,
    expect: () => [
      isA<LogActivityState>().having((s) => s.submitting, 'submitting', true),
      isA<LogActivityState>().having((s) => s.done, 'done', true),
    ],
  );

  blocTest<LogActivityCubit, LogActivityState>(
    'cannot submit without type and effect',
    build: () => LogActivityCubit(uid: 'u1', entries: entries),
    act: (c) => c.submit(),
    expect: () => const <LogActivityState>[],
  );
}
