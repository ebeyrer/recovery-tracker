import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/models/user_profile.dart';
import 'package:recovery_tracker/repositories/user_repository.dart';

void main() {
  late FakeFirebaseFirestore fs;
  late UserRepository repo;

  setUp(() {
    fs = FakeFirebaseFirestore();
    repo = UserRepository(firestore: fs);
  });

  UserProfile sampleProfile() => UserProfile(
    uid: 'u1',
    displayName: 'Evan',
    injuryStartDate: DateTime.utc(2026, 4, 1),
    timezone: 'America/Chicago',
    amCheckinTime: '08:00',
    pmCheckinTime: '21:00',
    notificationsEnabled: true,
    createdAt: DateTime.utc(2026, 4, 11),
  );

  test('createProfile writes doc with uid', () async {
    final res = await repo.createProfile(sampleProfile());
    expect(res.isOk, true);
    final snap = await fs.collection('users').doc('u1').get();
    expect(snap.exists, true);
    expect(snap.data()!['displayName'], 'Evan');
  });

  test('getProfile returns null when missing', () async {
    final res = await repo.getProfile('nope');
    expect(res.valueOrNull, isNull);
  });

  test('getProfile returns profile with uid populated', () async {
    await repo.createProfile(sampleProfile());
    final res = await repo.getProfile('u1');
    expect(res.valueOrNull?.uid, 'u1');
    expect(res.valueOrNull?.displayName, 'Evan');
  });

  test('updateProfile patches partial fields', () async {
    await repo.createProfile(sampleProfile());
    final res = await repo.updateProfile('u1', {'amCheckinTime': '07:30'});
    expect(res.isOk, true);
    final back = await repo.getProfile('u1');
    expect(back.valueOrNull?.amCheckinTime, '07:30');
  });

  test('watchProfile emits updates', () async {
    final stream = repo.watchProfile('u1');
    final emissions = <UserProfile?>[];
    final sub = stream.listen(emissions.add);
    await repo.createProfile(sampleProfile());
    await Future.delayed(const Duration(milliseconds: 50));
    expect(emissions.last?.displayName, 'Evan');
    await sub.cancel();
  });
}
