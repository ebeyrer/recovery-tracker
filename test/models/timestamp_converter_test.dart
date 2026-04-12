import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/models/timestamp_converter.dart';

void main() {
  const c = TimestampConverter();
  test('Timestamp -> DateTime', () {
    final ts = Timestamp.fromMillisecondsSinceEpoch(1700000000000);
    expect(c.fromJson(ts), DateTime.fromMillisecondsSinceEpoch(1700000000000));
  });
  test('DateTime -> Timestamp', () {
    final dt = DateTime.fromMillisecondsSinceEpoch(1700000000000);
    expect(c.toJson(dt), Timestamp.fromMillisecondsSinceEpoch(1700000000000));
  });
  test('null roundtrip', () {
    expect(c.fromJson(null), isNull);
    expect(c.toJson(null), isNull);
  });
}
