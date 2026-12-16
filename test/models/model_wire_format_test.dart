import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/models/activity_entry.dart';
import 'package:recovery_tracker/models/check_in.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/pain_entry.dart';
import 'package:recovery_tracker/models/symptom_log.dart';

// What actually goes to and comes back from Firestore. Round-trip tests alone
// would pass even if the stored shape changed, which would break existing
// users' data and the security rules.
void main() {
  group('PainEntry', () {
    final entry = PainEntry(
      id: 'p1', timestamp: DateTime.utc(2026, 4, 11, 10, 30), score: 6,
      locations: const [PainLocation.shoulderLeft, PainLocation.upperBack], quality: PainQuality.throbbing,
      triggers: const [ActivityType.ptExercises]);

    test('writes wire strings and a Timestamp, never the id', () {
      final json = entry.toJson();
      expect(json.containsKey('id'), isFalse);
      expect(json['timestamp'], Timestamp.fromDate(DateTime.utc(2026, 4, 11, 10, 30)));
      expect(json['locations'], ['shoulder_left', 'upper_back']);
      expect(json['quality'], 'throbbing');
      expect(json['triggers'], ['pt_exercises']);
    });

    test('stores local timestamps as the same instant, read back as UTC', () {
      final local = DateTime(2026, 4, 11, 10, 30);
      final back = PainEntry.fromJson(entry.copyWith(timestamp: local).toJson());
      expect(back.timestamp.isUtc, isTrue);
      expect(back.timestamp, local.toUtc());
    });

    test('reads a document without optional fields', () {
      final back = PainEntry.fromJson({
        'timestamp': Timestamp.fromDate(DateTime.utc(2026, 4, 11)), 'score': 3,
        'locations': ['neck'], 'quality': 'dull',
      });
      expect(back.triggers, isNull);
      expect(back.notes, isNull);
      expect(back.id, '');
    });

    test('rejects unknown enum values instead of guessing', () {
      expect(() => PainEntry.fromJson({
        'timestamp': Timestamp.fromDate(DateTime.utc(2026)), 'score': 3,
        'locations': ['knee'], 'quality': 'dull',
      }), throwsArgumentError);
    });
  });

  group('CheckIn', () {
    test('reads whole-number sleep hours that Firestore returns as int', () {
      final back = CheckIn.fromJson({
        'timestamp': Timestamp.fromDate(DateTime.utc(2026, 4, 11, 8)), 'period': 'AM',
        'dateLocal': '2026-04-11', 'overallFeel': 6, 'sleepHours': 7, 'sleepQuality': 6, 'mood': 5,
      });
      expect(back.sleepHours, 7.0);
      expect(back.period, CheckInPeriod.am);
    });

    test('writes the period as AM/PM', () {
      final json = CheckIn(timestamp: DateTime.utc(2026), period: CheckInPeriod.pm, dateLocal: '2026-01-01',
        overallFeel: 5, mood: 5).toJson();
      expect(json['period'], 'PM');
      expect(json.containsKey('id'), isFalse);
    });

    test('day comes from the persisted dateLocal, not the timestamp', () {
      // Logged late on 10 April in Tokyo; read on a device now in New York.
      final ci = CheckIn(timestamp: DateTime.utc(2026, 4, 10, 14, 30), period: CheckInPeriod.pm,
        dateLocal: '2026-04-10', overallFeel: 5, mood: 5);
      expect(ci.day, DateTime(2026, 4, 10));
      expect(CheckIn(timestamp: DateTime.utc(2026, 4, 11, 23), period: CheckInPeriod.am,
        dateLocal: '2026-04-12', overallFeel: 5, mood: 5).day, DateTime(2026, 4, 12));
    });

    test('day falls back to the local timestamp when dateLocal is malformed', () {
      final t = DateTime(2026, 4, 10, 8);
      expect(CheckIn(timestamp: t.toUtc(), period: CheckInPeriod.am, dateLocal: '10/04/2026',
        overallFeel: 5, mood: 5).day, DateTime(2026, 4, 10));
    });

    test('doc id matches the slot used for de-duplication', () {
      final ci = CheckIn(timestamp: DateTime.utc(2026), period: CheckInPeriod.am, dateLocal: '2026-01-01',
        overallFeel: 5, mood: 5);
      expect(CheckIn.buildDocId(ci.dateLocal, ci.period), '2026-01-01-AM');
    });
  });

  test('SymptomLog rejects unknown symptom keys', () {
    expect(() => SymptomLog.fromJson({
      'timestamp': Timestamp.fromDate(DateTime.utc(2026)), 'symptoms': {'hiccups': 2},
    }), throwsArgumentError);
  });

  test('ActivityEntry writes wire strings', () {
    final json = ActivityEntry(timestamp: DateTime.utc(2026), activityType: ActivityType.screenTime,
      effectOnSymptoms: EffectOnSymptoms.helped).toJson();
    expect(json['activityType'], 'screen_time');
    expect(json['effectOnSymptoms'], 'helped');
  });

  // Explicit fixtures: a round trip alone would pass if writing and parsing
  // changed together, which would orphan every stored document.
  group('persisted wire strings', () {
    void check<T extends Enum>(Map<T, String> fixture, List<T> values, String Function(T) wire, T Function(String) parse) {
      expect(fixture.keys.toSet(), values.toSet(), reason: 'fixture must cover every value');
      fixture.forEach((v, s) {
        expect(wire(v), s);
        expect(parse(s), v);
      });
    }

    test('PainLocation', () => check({
      PainLocation.neck: 'neck', PainLocation.shoulderLeft: 'shoulder_left',
      PainLocation.shoulderRight: 'shoulder_right', PainLocation.upperBack: 'upper_back',
      PainLocation.head: 'head', PainLocation.other: 'other',
    }, PainLocation.values, (v) => v.wire, PainLocation.fromWire));

    test('PainQuality', () => check({
      PainQuality.sharp: 'sharp', PainQuality.dull: 'dull', PainQuality.throbbing: 'throbbing',
      PainQuality.tight: 'tight', PainQuality.burning: 'burning', PainQuality.other: 'other',
    }, PainQuality.values, (v) => v.wire, PainQuality.fromWire));

    test('SymptomName', () => check({
      SymptomName.headache: 'headache', SymptomName.dizziness: 'dizziness', SymptomName.nausea: 'nausea',
      SymptomName.lightSensitivity: 'light_sensitivity', SymptomName.soundSensitivity: 'sound_sensitivity',
      SymptomName.brainFog: 'brain_fog', SymptomName.memoryIssues: 'memory_issues',
      SymptomName.irritability: 'irritability', SymptomName.fatigue: 'fatigue',
      SymptomName.sleepDisturbance: 'sleep_disturbance', SymptomName.blurredVision: 'blurred_vision',
    }, SymptomName.values, (v) => v.wire, SymptomName.fromWire));

    test('ActivityType', () => check({
      ActivityType.screenTime: 'screen_time', ActivityType.driving: 'driving', ActivityType.reading: 'reading',
      ActivityType.exercise: 'exercise', ActivityType.walking: 'walking', ActivityType.social: 'social',
      ActivityType.sleep: 'sleep', ActivityType.ptExercises: 'pt_exercises', ActivityType.other: 'other',
    }, ActivityType.values, (v) => v.wire, ActivityType.fromWire));

    test('CheckInPeriod', () => check({CheckInPeriod.am: 'AM', CheckInPeriod.pm: 'PM'},
      CheckInPeriod.values, (v) => v.wire, CheckInPeriod.fromWire));

    test('EffectOnSymptoms', () => check({
      EffectOnSymptoms.helped: 'helped', EffectOnSymptoms.neutral: 'neutral', EffectOnSymptoms.worsened: 'worsened',
    }, EffectOnSymptoms.values, (v) => v.wire, EffectOnSymptoms.fromWire));
  });
}
