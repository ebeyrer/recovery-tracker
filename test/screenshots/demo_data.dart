import 'dart:math';

import 'package:recovery_tracker/core/formatters.dart';
import 'package:recovery_tracker/models/activity_entry.dart';
import 'package:recovery_tracker/models/check_in.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/pain_entry.dart';
import 'package:recovery_tracker/models/symptom_log.dart';
import 'package:recovery_tracker/models/user_profile.dart';

/// Deterministic, realistic demo data: ~5 weeks of a recovering neck/head
/// injury. Pain trends down, poor sleep tends to precede worse days, screen
/// time tends to make things worse and walking tends to help.
class DemoData {
  DemoData({DateTime? now, int days = 35}) : now = now ?? DateTime.now() {
    _generate(days);
  }

  final DateTime now;
  late final UserProfile profile;
  final List<PainEntry> pain = [];
  final List<CheckIn> checkIns = [];
  final List<SymptomLog> symptoms = [];
  final List<ActivityEntry> activities = [];

  void _generate(int days) {
    final rnd = Random(7);
    final today = DateTime(now.year, now.month, now.day);
    profile = UserProfile(
      uid: 'demo',
      displayName: 'Evan',
      injuryStartDate: today.subtract(Duration(days: days + 3)),
      timezone: 'America/Chicago',
      amCheckinTime: '08:00',
      pmCheckinTime: '21:00',
      notificationsEnabled: true,
      createdAt: today.subtract(Duration(days: days + 2)),
    );

    for (int i = days - 1; i >= 0; i--) {
      final day = today.subtract(Duration(days: i));
      final progress = 1 - i / days; // 0 -> 1 over the period
      final sleepHours = (6.2 + rnd.nextDouble() * 2.3 + progress * 0.4).clamp(4.5, 9.0);
      final poorSleep = sleepHours < 6.8;
      final screenHeavy = rnd.nextDouble() < 0.35;
      final walked = rnd.nextDouble() < 0.5 + progress * 0.3;

      var base = 7.2 - progress * 4.0 + (rnd.nextDouble() - 0.5) * 1.4;
      final drove = i % 6 == 3;
      if (poorSleep) base += 1.3;
      if (screenHeavy) base += 1.6;
      if (drove) base += 1.0;
      if (walked) base -= 1.0;
      final score = base.round().clamp(1, 10);

      final sleepQuality = ((sleepHours - 4.5) * 1.8 + rnd.nextDouble()).round().clamp(1, 10);
      final mood = (9.0 - score * 0.6 + (rnd.nextDouble() - 0.3) * 2).round().clamp(1, 10);
      final dateLocal = localDateString(day);

      checkIns.add(CheckIn(
        id: '$dateLocal-AM',
        timestamp: day.add(const Duration(hours: 8, minutes: 5)),
        period: CheckInPeriod.am,
        dateLocal: dateLocal,
        overallFeel: (10 - score).clamp(1, 10),
        sleepHours: double.parse(sleepHours.toStringAsFixed(1)),
        sleepQuality: sleepQuality,
        mood: mood,
      ));
      if (i > 0) {
        checkIns.add(CheckIn(
          id: '$dateLocal-PM',
          timestamp: day.add(const Duration(hours: 21, minutes: 10)),
          period: CheckInPeriod.pm,
          dateLocal: dateLocal,
          overallFeel: (10 - score).clamp(1, 10),
          mood: mood,
        ));
      }

      pain.add(PainEntry(
        id: 'p$i',
        timestamp: day.add(const Duration(hours: 13)),
        score: score,
        locations: score > 5
            ? const [PainLocation.neck, PainLocation.head]
            : const [PainLocation.neck],
        quality: score > 5 ? PainQuality.throbbing : PainQuality.tight,
      ));

      final h = (score * 0.9 + rnd.nextDouble() * 2 - 1).round().clamp(0, 10);
      symptoms.add(SymptomLog(
        id: 's$i',
        timestamp: day.add(const Duration(hours: 15)),
        symptoms: {
          if (h > 0) SymptomName.headache: h,
          SymptomName.fatigue: (score * 0.7 + (poorSleep ? 2 : 0)).round().clamp(1, 10),
          if (screenHeavy) SymptomName.lightSensitivity: (score * 0.8).round().clamp(1, 10),
          if (progress < 0.5) SymptomName.brainFog: (score * 0.6).round().clamp(1, 10),
          if (poorSleep) SymptomName.sleepDisturbance: 5,
        },
      ));

      if (screenHeavy) {
        activities.add(ActivityEntry(
          id: 'a-screen-$i',
          timestamp: day.add(const Duration(hours: 11)),
          activityType: ActivityType.screenTime,
          durationMinutes: 120,
          effectOnSymptoms: EffectOnSymptoms.worsened,
        ));
      }
      if (walked) {
        activities.add(ActivityEntry(
          id: 'a-walk-$i',
          timestamp: day.add(const Duration(hours: 17)),
          activityType: ActivityType.walking,
          durationMinutes: 30,
          effectOnSymptoms: rnd.nextDouble() < 0.75 ? EffectOnSymptoms.helped : EffectOnSymptoms.neutral,
        ));
      }
      if (i % 2 == 0) {
        activities.add(ActivityEntry(
          id: 'a-pt-$i',
          timestamp: day.add(const Duration(hours: 10)),
          activityType: ActivityType.ptExercises,
          durationMinutes: 20,
          effectOnSymptoms: EffectOnSymptoms.helped,
        ));
      }
      if (drove) {
        activities.add(ActivityEntry(
          id: 'a-drive-$i',
          timestamp: day.add(const Duration(hours: 9)),
          activityType: ActivityType.driving,
          durationMinutes: 45,
          effectOnSymptoms: EffectOnSymptoms.worsened,
        ));
      }
    }
  }
}
