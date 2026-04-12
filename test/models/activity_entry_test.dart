import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/models/activity_entry.dart';
import 'package:recovery_tracker/models/enums.dart';

void main() {
  test('round-trips with all fields', () {
    final a = ActivityEntry(
      id: 'a1',
      timestamp: DateTime.utc(2026, 4, 11, 12, 30),
      activityType: ActivityType.screenTime,
      durationMinutes: 120,
      effectOnSymptoms: EffectOnSymptoms.worsened,
      notes: 'made headache worse',
    );
    expect(ActivityEntry.fromJson(a.toJson()).copyWith(id: 'a1'), a);
  });
}
