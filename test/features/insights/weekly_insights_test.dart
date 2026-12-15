import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/features/insights/weekly_insights.dart';
import 'package:recovery_tracker/models/activity_entry.dart';
import 'package:recovery_tracker/models/check_in.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/pain_entry.dart';
import 'package:recovery_tracker/models/symptom_log.dart';

final now = DateTime(2026, 12, 15, 20);
DateTime day(int ago, [int hour = 12]) => DateTime(2026, 12, 15 - ago, hour);

PainEntry pain(int ago, int score) => PainEntry(
  timestamp: day(ago), score: score, locations: const [PainLocation.neck], quality: PainQuality.dull);

CheckIn am(int ago, double sleep, {int mood = 6}) => CheckIn(
  timestamp: day(ago, 8), period: CheckInPeriod.am,
  dateLocal: '2026-12-${(15 - ago).toString().padLeft(2, '0')}',
  overallFeel: 5, sleepHours: sleep, sleepQuality: 6, mood: mood);

ActivityEntry act(int ago, ActivityType t, EffectOnSymptoms e) => ActivityEntry(
  timestamp: day(ago, 10), activityType: t, effectOnSymptoms: e);

void main() {
  group('pearson', () {
    test('perfect negative correlation is -1', () {
      expect(pearson([1, 2, 3, 4], [8, 6, 4, 2]), closeTo(-1, 1e-9));
    });
    test('returns null for constant input or fewer than 3 points', () {
      expect(pearson([1, 1, 1], [1, 2, 3]), isNull);
      expect(pearson([1, 2], [1, 2]), isNull);
    });
  });

  test('compares this week with last week and writes a summary', () {
    final insights = computeWeeklyInsights(
      now: now,
      pain: [for (int i = 7; i < 14; i++) pain(i, 6), for (int i = 0; i < 7; i++) pain(i, 3)],
      checkIns: [for (int i = 0; i < 14; i++) am(i, i < 7 ? 8 : 6)],
      symptoms: [
        SymptomLog(timestamp: day(10), symptoms: const {SymptomName.headache: 7}),
        SymptomLog(timestamp: day(2), symptoms: const {SymptomName.headache: 2}),
      ],
      activities: const [],
    );
    expect(insights.days, hasLength(14));
    expect(insights.pain.thisWeek, 3);
    expect(insights.pain.lastWeek, 6);
    expect(insights.pain.change, -3);
    expect(insights.sleep.change, 2);
    expect(insights.checkInsDone, 7);
    expect(insights.sleepPainCorrelation, closeTo(-1, 1e-9));
    expect(insights.mostImprovedSymptom, SymptomName.headache);
    expect(insights.hasEnoughData, isTrue);
    expect(insights.summary.first, contains('fell from 6.0 to 3.0'));
    expect(insights.summary.join(' '), contains('strong link between more sleep and lower pain'));
    expect(insights.summary.join(' '), contains('Headache eased the most'));
  });

  test('ranks activities by how pain differed on days with them', () {
    final painEntries = [for (int i = 0; i < 10; i++) pain(i, i.isEven ? 7 : 3)];
    final insights = computeWeeklyInsights(
      now: now,
      pain: painEntries,
      checkIns: const [],
      symptoms: const [],
      activities: [
        for (int i = 0; i < 10; i += 2) act(i, ActivityType.screenTime, EffectOnSymptoms.worsened),
        for (int i = 1; i < 10; i += 2) act(i, ActivityType.walking, EffectOnSymptoms.helped),
      ],
    );
    expect(insights.activityImpacts.first.type, ActivityType.screenTime);
    expect(insights.activityImpacts.first.painDifference, closeTo(4, 0.5));
    expect(insights.activityImpacts.last.type, ActivityType.walking);
    expect(insights.activityImpacts.last.helpedCount, 5);
    final text = insights.summary.join(' ');
    expect(text, contains('Screen time looks like your biggest trigger'));
    expect(text, contains('Walking seems to help'));
  });

  test('adjusts activity impact for the overall recovery trend', () {
    // Pain falls steadily from 9 to 0; reading only happened early on.
    final insights = computeWeeklyInsights(
      now: now,
      pain: [for (int i = 0; i < 10; i++) pain(i, i)],
      checkIns: const [], symptoms: const [],
      activities: [for (int i = 6; i < 10; i++) act(i, ActivityType.reading, EffectOnSymptoms.neutral)],
    );
    final reading = insights.activityImpacts.single;
    expect(reading.painWith - reading.painWithout, greaterThan(4)); // raw comparison is confounded
    expect(reading.painDifference, closeTo(0, 1e-9));               // trend-adjusted is not
  });

  test('handles an empty history without throwing', () {
    final insights = computeWeeklyInsights(
      now: now, pain: const [], checkIns: const [], symptoms: const [], activities: const []);
    expect(insights.hasEnoughData, isFalse);
    expect(insights.sleepPainCorrelation, isNull);
    expect(insights.summary.first, contains('did not log any pain'));
  });

  test('correlationStrength labels', () {
    expect(correlationStrength(-0.7), 'strong');
    expect(correlationStrength(0.4), 'moderate');
    expect(correlationStrength(-0.2), 'weak');
    expect(correlationStrength(0.05), 'no clear');
  });

  group('describeSleepPainLink scales the claim with r', () {
    test('only moderate or strong negative links say sleep matters', () {
      expect(describeSleepPainLink(-0.7, 20), startsWith('Sleep clearly matters for you'));
      expect(describeSleepPainLink(-0.7, 20), contains('strong link'));
      expect(describeSleepPainLink(-0.45, 20), startsWith('Sleep seems to matter for you'));
      expect(describeSleepPainLink(-0.45, 20), contains('moderate link'));
    });

    test('a weak link is a hint, not a finding', () {
      final s = describeSleepPainLink(-0.22, 28);
      expect(s, isNot(contains('matter')));
      expect(s, contains('the link is weak'));
      expect(s, contains('28 days'));
    });

    test('positive and near-zero links', () {
      expect(describeSleepPainLink(0.5, 10), contains('moderate link'));
      expect(describeSleepPainLink(0.2, 10), contains('may be noise'));
      expect(describeSleepPainLink(0.05, 10), contains('do not move together'));
      expect(describeSleepPainLink(-0.1, 10), contains('do not move together'));
    });
  });
}
