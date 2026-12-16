import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/core/dates.dart';
import 'package:recovery_tracker/core/formatters.dart';

// These spans cross US/EU daylight-saving switches (8 Mar and 1 Nov 2026 in
// the US, 29 Mar and 25 Oct in the EU). Duration-based arithmetic is off by
// one there in any DST time zone; run with e.g. TZ=America/New_York to see
// the old code fail.
void main() {
  group('daysBetween', () {
    test('counts calendar days across spring-forward', () {
      expect(daysBetween(DateTime(2026, 3, 1), DateTime(2026, 3, 10)), 9);
      expect(daysBetween(DateTime(2026, 3, 28), DateTime(2026, 3, 30)), 2);
    });
    test('counts calendar days across fall-back', () {
      expect(daysBetween(DateTime(2026, 10, 31), DateTime(2026, 11, 2)), 2);
    });
    test('ignores time of day', () {
      expect(daysBetween(DateTime(2026, 3, 7, 23, 59), DateTime(2026, 3, 8, 0, 1)), 1);
      expect(daysBetween(DateTime(2026, 3, 8, 0, 1), DateTime(2026, 3, 8, 23, 59)), 0);
    });
    test('is negative when going backwards', () {
      expect(daysBetween(DateTime(2026, 3, 10), DateTime(2026, 3, 1)), -9);
    });
  });

  group('addDays', () {
    test('lands on local midnight across DST', () {
      expect(addDays(DateTime(2026, 3, 9), -1), DateTime(2026, 3, 8));
      expect(addDays(DateTime(2026, 3, 9), -2), DateTime(2026, 3, 7));
      expect(addDays(DateTime(2026, 11, 2), -1), DateTime(2026, 11, 1));
    });
    test('rolls over months and years', () {
      expect(addDays(DateTime(2026, 1, 1), -1), DateTime(2025, 12, 31));
      expect(addDays(DateTime(2028, 2, 28), 1), DateTime(2028, 2, 29));
    });
  });

  test('dateOnly converts UTC timestamps to the local calendar day', () {
    final utc = DateTime.utc(2026, 6, 1, 12);
    final local = utc.toLocal();
    expect(dateOnly(utc), DateTime(local.year, local.month, local.day));
    expect(dateOnly(DateTime(2026, 6, 1, 23, 59)), DateTime(2026, 6, 1));
  });

  group('dayOfRecovery', () {
    test('is not one short after a DST switch', () {
      expect(dayOfRecovery(DateTime(2026, 3, 1), now: DateTime(2026, 3, 10)), 10);
      expect(dayOfRecovery(DateTime(2026, 10, 30), now: DateTime(2026, 11, 2, 23)), 4);
    });
    test('reads a UTC injury instant as its local calendar day', () {
      // The picker's local midnight comes back from Firestore as UTC. West of
      // UTC a late-evening local time is already the next day in UTC.
      expect(dayOfRecovery(DateTime(2026, 4, 1).toUtc(), now: DateTime(2026, 4, 1, 9)), 1);
      expect(dayOfRecovery(DateTime(2026, 4, 1, 22).toUtc(), now: DateTime(2026, 4, 2, 9)), 2);
    });
    test('ignores the time of the injury date', () {
      expect(dayOfRecovery(DateTime(2026, 4, 1, 22), now: DateTime(2026, 4, 2, 1)), 2);
    });
  });
}
