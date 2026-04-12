import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/models/user_profile.dart';

void main() {
  test('round-trips through Firestore JSON', () {
    final injury = DateTime.utc(2026, 4, 1);
    final created = DateTime.utc(2026, 4, 11);
    final profile = UserProfile(
      uid: 'abc',
      displayName: 'Evan',
      injuryStartDate: injury,
      timezone: 'America/Chicago',
      amCheckinTime: '08:00',
      pmCheckinTime: '21:00',
      notificationsEnabled: true,
      createdAt: created,
    );
    final json = profile.toJson();
    expect(json['injuryStartDate'], isA<Timestamp>());
    final back = UserProfile.fromJson(json).copyWith(uid: 'abc');
    expect(back, profile);
  });
}
