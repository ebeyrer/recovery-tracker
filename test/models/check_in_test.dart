import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/models/check_in.dart';
import 'package:recovery_tracker/models/enums.dart';

void main() {
  test('AM check-in round-trips with sleep fields', () {
    final ci = CheckIn(
      id: '2026-04-11-AM',
      timestamp: DateTime.utc(2026, 4, 11, 8, 12),
      period: CheckInPeriod.am,
      dateLocal: '2026-04-11',
      overallFeel: 6,
      sleepHours: 7.5,
      sleepQuality: 7,
      mood: 6,
    );
    final back = CheckIn.fromJson(ci.toJson()).copyWith(id: '2026-04-11-AM');
    expect(back, ci);
  });

  test('PM check-in round-trips without sleep fields', () {
    final ci = CheckIn(
      id: '2026-04-11-PM',
      timestamp: DateTime.utc(2026, 4, 11, 21),
      period: CheckInPeriod.pm,
      dateLocal: '2026-04-11',
      overallFeel: 5,
      mood: 5,
      notes: 'long day',
    );
    final back = CheckIn.fromJson(ci.toJson()).copyWith(id: '2026-04-11-PM');
    expect(back, ci);
  });

  test('buildDocId concatenates date and period wire', () {
    expect(CheckIn.buildDocId('2026-04-11', CheckInPeriod.am), '2026-04-11-AM');
    expect(CheckIn.buildDocId('2026-04-11', CheckInPeriod.pm), '2026-04-11-PM');
  });
}
