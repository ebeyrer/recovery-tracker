import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/models/timestamp_converter.dart';

void main() {
  const c = TimestampConverter();
  test('Timestamp -> DateTime', () {
    final ts = Timestamp.fromMillisecondsSinceEpoch(1700000000000);
    final result = c.fromJson(ts)!;
    expect(result.isUtc, true);
    expect(result.millisecondsSinceEpoch, 1700000000000);
  });
  test('DateTime -> Timestamp', () {
    final dt = DateTime.utc(2023, 11, 14, 17, 13, 20);
    final ts = c.toJson(dt)!;
    expect(ts.millisecondsSinceEpoch, dt.millisecondsSinceEpoch);
  });
  test('null roundtrip', () {
    expect(c.fromJson(null), isNull);
    expect(c.toJson(null), isNull);
  });
}
