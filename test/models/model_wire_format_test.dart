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

  test('every enum value parses back from its own wire string', () {
    for (final v in PainLocation.values) { expect(PainLocation.fromWire(v.wire), v); }
    for (final v in PainQuality.values) { expect(PainQuality.fromWire(v.wire), v); }
    for (final v in SymptomName.values) { expect(SymptomName.fromWire(v.wire), v); }
    for (final v in ActivityType.values) { expect(ActivityType.fromWire(v.wire), v); }
    for (final v in CheckInPeriod.values) { expect(CheckInPeriod.fromWire(v.wire), v); }
    for (final v in EffectOnSymptoms.values) { expect(EffectOnSymptoms.fromWire(v.wire), v); }
  });
}
