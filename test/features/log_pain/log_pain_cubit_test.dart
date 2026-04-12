import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/features/log_pain/log_pain_cubit.dart';
import 'package:recovery_tracker/features/log_pain/log_pain_state.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/pain_entry.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';

class _MockEntries extends Mock implements EntriesRepository {}

void main() {
  late _MockEntries entries;
  setUpAll(() => registerFallbackValue(PainEntry(
    timestamp: DateTime(2026,4,11), score: 0,
    locations: const [PainLocation.neck], quality: PainQuality.dull,
  )));
  setUp(() => entries = _MockEntries());

  blocTest<LogPainCubit, LogPainState>(
    'submit calls repo and emits done',
    build: () {
      when(() => entries.addPain(any(), any())).thenAnswer((_) async => const Ok('p1'));
      return LogPainCubit(uid: 'u1', entries: entries);
    },
    act: (c) async {
      c.setScore(6);
      c.toggleLocation(PainLocation.neck);
      c.setQuality(PainQuality.sharp);
      await c.submit();
    },
    skip: 3,
    expect: () => [
      isA<LogPainState>().having((s) => s.submitting, 'submitting', true),
      isA<LogPainState>().having((s) => s.done, 'done', true),
    ],
  );

  blocTest<LogPainCubit, LogPainState>(
    'cannot submit without locations or quality',
    build: () => LogPainCubit(uid: 'u1', entries: entries),
    act: (c) async { await c.submit(); },
    expect: () => const <LogPainState>[],
  );
}
