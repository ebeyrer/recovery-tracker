import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/models/activity_entry.dart';
import 'package:recovery_tracker/models/check_in.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/pain_entry.dart';
import 'package:recovery_tracker/models/symptom_log.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';

void main() {
  late FakeFirebaseFirestore fs;
  late EntriesRepository repo;
  const uid = 'u1';

  setUp(() {
    fs = FakeFirebaseFirestore();
    repo = EntriesRepository(firestore: fs);
  });

  test('addPain creates doc and returns id', () async {
    final res = await repo.addPain(uid, PainEntry(
      timestamp: DateTime.utc(2026,4,11,10),
      score: 6, locations: const [PainLocation.neck], quality: PainQuality.sharp,
    ));
    expect(res.isOk, true);
    final list = await fs.collection('users/$uid/painEntries').get();
    expect(list.docs, hasLength(1));
  });

  test('addCheckIn uses deterministic ID', () async {
    final ci = CheckIn(
      timestamp: DateTime.utc(2026,4,11,8),
      period: CheckInPeriod.am, dateLocal: '2026-04-11',
      overallFeel: 6, mood: 5, sleepHours: 7, sleepQuality: 7,
    );
    await repo.addCheckIn(uid, ci);
    final snap = await fs.collection('users/$uid/checkIns').doc('2026-04-11-AM').get();
    expect(snap.exists, true);
  });

  test('addSymptomLog stores symptom map', () async {
    await repo.addSymptomLog(uid, SymptomLog(
      timestamp: DateTime.utc(2026,4,11), symptoms: const {SymptomName.headache: 5},
    ));
    final list = await fs.collection('users/$uid/symptomLogs').get();
    expect(list.docs, hasLength(1));
    expect(list.docs.first.data()['symptoms'], {'headache': 5});
  });

  test('addActivity stores entry', () async {
    await repo.addActivity(uid, ActivityEntry(
      timestamp: DateTime.utc(2026,4,11,12),
      activityType: ActivityType.driving, effectOnSymptoms: EffectOnSymptoms.worsened,
    ));
    final list = await fs.collection('users/$uid/activities').get();
    expect(list.docs, hasLength(1));
  });

  test('correctPain creates new doc with correctsEntryId set', () async {
    final orig = await repo.addPain(uid, PainEntry(
      timestamp: DateTime.utc(2026,4,11,10), score: 6,
      locations: const [PainLocation.neck], quality: PainQuality.sharp,
    ));
    final origId = orig.valueOrNull!;
    final corrected = await repo.correctPain(uid, origId, PainEntry(
      timestamp: DateTime.utc(2026,4,11,10), score: 4,
      locations: const [PainLocation.neck], quality: PainQuality.sharp,
    ));
    expect(corrected.isOk, true);
    final list = await fs.collection('users/$uid/painEntries').orderBy('timestamp').get();
    expect(list.docs, hasLength(2));
    expect(list.docs.last.data()['correctsEntryId'], origId);
  });

  test('listPainSince returns entries newer than cutoff', () async {
    await repo.addPain(uid, PainEntry(
      timestamp: DateTime.utc(2026,3,1), score: 5, locations: const [PainLocation.neck], quality: PainQuality.dull,
    ));
    await repo.addPain(uid, PainEntry(
      timestamp: DateTime.utc(2026,4,10), score: 3, locations: const [PainLocation.neck], quality: PainQuality.dull,
    ));
    final res = await repo.listPainSince(uid, DateTime.utc(2026,4,1));
    expect(res.valueOrNull, hasLength(1));
  });

  test('getCheckIn by date+period returns null when missing', () async {
    final res = await repo.getCheckIn(uid, '2026-04-11', CheckInPeriod.am);
    expect(res.valueOrNull, isNull);
  });

  test('getCheckIn returns existing doc', () async {
    await repo.addCheckIn(uid, CheckIn(
      timestamp: DateTime.utc(2026,4,11,8), period: CheckInPeriod.am,
      dateLocal: '2026-04-11', overallFeel: 6, mood: 5,
    ));
    final res = await repo.getCheckIn(uid, '2026-04-11', CheckInPeriod.am);
    expect(res.valueOrNull?.overallFeel, 6);
  });

  test('deleteAllForUser empties every entry subcollection for that user only', () async {
    for (final u in ['u1', 'u2']) {
      for (final name in EntriesRepository.userSubcollections) {
        await fs.collection('users/$u/$name').add({'x': 1});
      }
    }
    final res = await repo.deleteAllForUser(uid);
    expect(res.isOk, true);
    for (final name in EntriesRepository.userSubcollections) {
      expect((await fs.collection('users/$uid/$name').get()).docs, isEmpty, reason: name);
      expect((await fs.collection('users/u2/$name').get()).docs, hasLength(1), reason: name);
    }
  });
}
