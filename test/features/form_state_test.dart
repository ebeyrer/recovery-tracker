import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/features/auth/setup_state.dart';
import 'package:recovery_tracker/features/check_in/check_in_state.dart';
import 'package:recovery_tracker/features/log_activity/log_activity_cubit.dart';
import 'package:recovery_tracker/features/log_activity/log_activity_state.dart';
import 'package:recovery_tracker/features/log_pain/log_pain_state.dart';
import 'package:recovery_tracker/features/log_symptoms/log_symptoms_state.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';

class _MockEntries extends Mock implements EntriesRepository {}

// canSubmit gates the Save buttons, and copyWith decides what survives each
// edit; both are easy to break silently.
void main() {
  group('LogPainState', () {
    test('needs a location and a quality, and not while submitting', () {
      const s = LogPainState();
      expect(s.canSubmit, isFalse);
      expect(s.copyWith(locations: {PainLocation.neck}).canSubmit, isFalse);
      final ready = s.copyWith(locations: {PainLocation.neck}, quality: PainQuality.dull);
      expect(ready.canSubmit, isTrue);
      expect(ready.copyWith(submitting: true).canSubmit, isFalse);
    });
    test('copyWith clears the error unless it is passed again', () {
      const s = LogPainState(errorMessage: 'offline');
      expect(s.copyWith(score: 3).errorMessage, isNull);
      expect(s.copyWith(score: 3).score, 3);
    });
  });

  group('LogSymptomsState', () {
    test('needs at least one symptom', () {
      expect(const LogSymptomsState().canSubmit, isFalse);
      expect(const LogSymptomsState(severities: {SymptomName.nausea: 2}).canSubmit, isTrue);
      expect(const LogSymptomsState(severities: {SymptomName.nausea: 2}, submitting: true).canSubmit, isFalse);
    });
  });

  group('LogActivityState', () {
    test('needs a type and an effect; duration is optional', () {
      expect(const LogActivityState(type: ActivityType.walking).canSubmit, isFalse);
      expect(const LogActivityState(type: ActivityType.walking, effect: EffectOnSymptoms.helped).canSubmit, isTrue);
    });
  });

  group('LogActivityCubit.setDuration', () {
    test('null clears the duration and keeps the rest', () {
      final cubit = LogActivityCubit(uid: 'u1', entries: _MockEntries())
        ..setType(ActivityType.walking)
        ..setEffect(EffectOnSymptoms.helped)
        ..setDuration(5);
      expect(cubit.state.durationMinutes, 5);
      cubit.setDuration(null);
      expect(cubit.state.durationMinutes, isNull);
      expect(cubit.state.type, ActivityType.walking);
      expect(cubit.state.effect, EffectOnSymptoms.helped);
      cubit.close();
    });
  });

  group('SetupState', () {
    test('a blank or whitespace name cannot be submitted', () {
      final withDate = SetupState(injuryDate: DateTime(2026, 4, 1));
      expect(withDate.canSubmit, isFalse);
      expect(withDate.copyWith(displayName: '   ').canSubmit, isFalse);
      expect(withDate.copyWith(displayName: 'Evan').canSubmit, isTrue);
      expect(const SetupState(displayName: 'Evan').canSubmit, isFalse);
    });
    test('defaults match the documented check-in times', () {
      const s = SetupState();
      expect(s.amCheckinTime, '08:00');
      expect(s.pmCheckinTime, '21:00');
    });
  });

  group('CheckInState', () {
    test('keeps its period through copyWith', () {
      const s = CheckInState(period: CheckInPeriod.pm);
      expect(s.copyWith(mood: 8).period, CheckInPeriod.pm);
      expect(s.copyWith(submitting: true).canSubmit, isFalse);
    });
  });
}
