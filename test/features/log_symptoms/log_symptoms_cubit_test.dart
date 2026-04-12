import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/features/log_symptoms/log_symptoms_cubit.dart';
import 'package:recovery_tracker/features/log_symptoms/log_symptoms_state.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/symptom_log.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';

class _MockEntries extends Mock implements EntriesRepository {}

void main() {
  late _MockEntries entries;
  setUpAll(() => registerFallbackValue(SymptomLog(
    timestamp: DateTime(2026,4,11), symptoms: const {SymptomName.headache: 1},
  )));
  setUp(() => entries = _MockEntries());

  blocTest<LogSymptomsCubit, LogSymptomsState>(
    'submit writes only enabled symptoms',
    build: () {
      when(() => entries.addSymptomLog(any(), any())).thenAnswer((_) async => const Ok('s1'));
      return LogSymptomsCubit(uid: 'u1', entries: entries);
    },
    act: (c) async {
      c.setSeverity(SymptomName.headache, 5);
      c.setSeverity(SymptomName.brainFog, 3);
      await c.submit();
    },
    skip: 2,
    verify: (_) {
      final captured = verify(() => entries.addSymptomLog('u1', captureAny())).captured.single as SymptomLog;
      expect(captured.symptoms, {SymptomName.headache: 5, SymptomName.brainFog: 3});
    },
  );

  blocTest<LogSymptomsCubit, LogSymptomsState>(
    'cannot submit with no symptoms enabled',
    build: () => LogSymptomsCubit(uid: 'u1', entries: entries),
    act: (c) => c.submit(),
    expect: () => const <LogSymptomsState>[],
  );
}
