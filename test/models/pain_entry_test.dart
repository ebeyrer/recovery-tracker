import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/pain_entry.dart';

void main() {
  test('round-trips through JSON with required fields only', () {
    final entry = PainEntry(
      id: 'p1',
      timestamp: DateTime.utc(2026, 4, 11, 10, 30),
      score: 6,
      locations: const [PainLocation.neck, PainLocation.head],
      quality: PainQuality.sharp,
    );
    final back = PainEntry.fromJson(entry.toJson()).copyWith(id: 'p1');
    expect(back, entry);
  });

  test('preserves optional fields', () {
    final entry = PainEntry(
      id: 'p2',
      timestamp: DateTime.utc(2026, 4, 11),
      score: 4,
      locations: const [PainLocation.neck],
      quality: PainQuality.dull,
      notes: 'after laptop work',
      triggers: const [ActivityType.screenTime],
      relievedBy: 'rest',
      correctsEntryId: 'p1',
    );
    final back = PainEntry.fromJson(entry.toJson()).copyWith(id: 'p2');
    expect(back, entry);
  });
}
