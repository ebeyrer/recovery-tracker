import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/models/activity_entry.dart';
import 'package:recovery_tracker/models/check_in.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/pain_entry.dart';
import 'package:recovery_tracker/models/symptom_log.dart';
import 'package:recovery_tracker/models/user_profile.dart';
import 'package:recovery_tracker/repositories/pdf_repository.dart';

void main() {
  late PdfRepository repo;
  setUp(() => repo = PdfRepository());

  UserProfile profile() => UserProfile(
    uid: 'u', displayName: 'Evan', injuryStartDate: DateTime(2026,4,1),
    timezone: 'America/Chicago', amCheckinTime: '08:00', pmCheckinTime: '21:00',
    notificationsEnabled: true, createdAt: DateTime(2026,4,11),
  );

  test('builds non-empty PDF for empty data', () async {
    final bytes = await repo.build(
      profile: profile(),
      from: DateTime(2026,4,1), to: DateTime(2026,4,11),
      pain: const [], symptoms: const [], checkIns: const [], activities: const [],
      sections: const PdfSections(),
    );
    expect(bytes, isNotEmpty);
    expect(bytes.length, greaterThan(500));
  });

  test('builds non-empty PDF with sample data', () async {
    final bytes = await repo.build(
      profile: profile(),
      from: DateTime(2026,4,1), to: DateTime(2026,4,11),
      pain: [
        PainEntry(timestamp: DateTime(2026,4,5,10), score: 6,
          locations: const [PainLocation.neck], quality: PainQuality.sharp,
          notes: 'after laptop work'),
      ],
      symptoms: [
        SymptomLog(timestamp: DateTime(2026,4,5,11),
          symptoms: const {SymptomName.headache: 4}),
      ],
      checkIns: [
        CheckIn(timestamp: DateTime(2026,4,5,8), period: CheckInPeriod.am,
          dateLocal: '2026-04-05', overallFeel: 6, mood: 6, sleepHours: 7, sleepQuality: 7),
      ],
      activities: [
        ActivityEntry(timestamp: DateTime(2026,4,5,12),
          activityType: ActivityType.screenTime, durationMinutes: 120,
          effectOnSymptoms: EffectOnSymptoms.worsened),
      ],
      sections: const PdfSections(),
    );
    expect(bytes, isNotEmpty);
  });
}
