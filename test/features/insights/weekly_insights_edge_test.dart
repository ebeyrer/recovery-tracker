import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/features/insights/weekly_insights.dart';
import 'package:recovery_tracker/models/activity_entry.dart';
import 'package:recovery_tracker/models/check_in.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/pain_entry.dart';
import 'package:recovery_tracker/models/symptom_log.dart';

PainEntry painAt(DateTime t, int score) =>
    PainEntry(timestamp: t, score: score, locations: const [PainLocation.neck], quality: PainQuality.dull);

CheckIn checkIn(DateTime t, CheckInPeriod p, {double? sleep, int mood = 5}) => CheckIn(
  timestamp: t, period: p,
  dateLocal: '${t.year}-${t.month.toString().padLeft(2, '0')}-${t.day.toString().padLeft(2, '0')}',
  overallFeel: 5, sleepHours: sleep, mood: mood);

WeeklyInsights compute(DateTime now, {
  List<PainEntry> pain = const [], List<CheckIn> checkIns = const [],
  List<SymptomLog> symptoms = const [], List<ActivityEntry> activities = const [],
}) => computeWeeklyInsights(now: now, pain: pain, checkIns: checkIns, symptoms: symptoms, activities: activities);

void main() {
  group('day bucketing across daylight saving', () {
    test('every day of a window spanning spring-forward is kept', () {
      final now = DateTime(2026, 3, 14, 20);
      final i = compute(now, pain: [for (int d = 1; d <= 14; d++) painAt(DateTime(2026, 3, d, 12), d % 10)]);
      expect(i.days.map((d) => d.day), [for (int d = 1; d <= 14; d++) DateTime(2026, 3, d)]);
      expect(i.days.where((d) => d.pain != null), hasLength(14));
    });

    test('every day of a window spanning fall-back is kept', () {
      final now = DateTime(2026, 11, 7, 20);
      final i = compute(now, pain: [for (int d = 0; d < 14; d++) painAt(DateTime(2026, 10, 25 + d, 12), 4)]);
      expect(i.days.where((d) => d.pain != null), hasLength(14));
      expect(i.pain.thisWeek, 4);
      expect(i.pain.lastWeek, 4);
    });
  });

  group('daily aggregation', () {
    final now = DateTime(2026, 6, 20, 20);
    test('averages several pain entries on the same day', () {
      final i = compute(now, pain: [painAt(DateTime(2026, 6, 20, 8), 2), painAt(DateTime(2026, 6, 20, 18), 6)]);
      expect(i.days.last.pain, 4);
    });
    test('entries after "now" today still count for today, tomorrow does not', () {
      final i = compute(now, pain: [painAt(DateTime(2026, 6, 20, 23, 30), 5), painAt(DateTime(2026, 6, 21, 1), 9)]);
      expect(i.days.last.pain, 5);
    });
    test('sleep comes from the AM check-in only, mood from both', () {
      final i = compute(now, checkIns: [
        checkIn(DateTime(2026, 6, 20, 8), CheckInPeriod.am, sleep: 7, mood: 4),
        checkIn(DateTime(2026, 6, 20, 21), CheckInPeriod.pm, sleep: 2, mood: 8),
      ]);
      expect(i.days.last.sleepHours, 7);
      expect(i.days.last.mood, 6);
    });
  });

  group('check-in count', () {
    final now = DateTime(2026, 6, 20, 20);
    test('counts the last 7 calendar days, inclusive', () {
      final i = compute(now, checkIns: [
        checkIn(DateTime(2026, 6, 14, 0, 5), CheckInPeriod.am),   // first day of the week
        checkIn(DateTime(2026, 6, 13, 23, 55), CheckInPeriod.pm), // day before: excluded
        checkIn(DateTime(2026, 6, 20, 21), CheckInPeriod.pm),
      ]);
      expect(i.checkInsDone, 2);
      expect(i.checkInsPossible, 14);
    });
    test('a corrected check-in for the same slot counts once', () {
      final i = compute(now, checkIns: [
        checkIn(DateTime(2026, 6, 19, 8), CheckInPeriod.am),
        checkIn(DateTime(2026, 6, 19, 9), CheckInPeriod.am),
      ]);
      expect(i.checkInsDone, 1);
    });
  });

  test('check-ins are bucketed by their recorded dateLocal', () {
    final now = DateTime(2026, 6, 20, 20);
    // Timestamp says 18 June here, but the check-in was recorded as the 19th
    // (e.g. made while travelling in another zone).
    final ci = CheckIn(timestamp: DateTime(2026, 6, 18, 23), period: CheckInPeriod.am,
      dateLocal: '2026-06-19', overallFeel: 5, sleepHours: 6.5, mood: 7);
    final i = compute(now, checkIns: [ci]);
    expect(i.days.firstWhere((d) => d.day == DateTime(2026, 6, 19)).sleepHours, 6.5);
    expect(i.days.firstWhere((d) => d.day == DateTime(2026, 6, 18)).sleepHours, isNull);
    // A check-in recorded for the day before the week starts is not counted.
    final early = CheckIn(timestamp: DateTime(2026, 6, 14, 8), period: CheckInPeriod.am,
      dateLocal: '2026-06-13', overallFeel: 5, mood: 5);
    expect(compute(now, checkIns: [early]).checkInsDone, 0);
  });

  test('hasEnoughData needs pain on at least 3 of the 14 days', () {
    final now = DateTime(2026, 6, 20, 20);
    expect(compute(now, pain: [for (int d = 0; d < 2; d++) painAt(DateTime(2026, 6, 20 - d, 12), 3)]).hasEnoughData,
      isFalse);
    expect(compute(now, pain: [for (int d = 0; d < 3; d++) painAt(DateTime(2026, 6, 20 - d, 12), 3)]).hasEnoughData,
      isTrue);
    // Old entries outside the 14 days do not count.
    expect(compute(now, pain: [for (int d = 20; d < 25; d++) painAt(DateTime(2026, 6, 20 - d, 12), 3)]).hasEnoughData,
      isFalse);
  });

  test('sleep/pain correlation ignores days outside the window', () {
    final now = DateTime(2026, 6, 30, 20);
    final inWindow = [for (int d = 0; d < 5; d++) DateTime(2026, 6, 30 - d, 8)];
    final old = DateTime(2026, 5, 1, 8);
    final i = compute(now,
      pain: [for (final t in [...inWindow, old]) painAt(t, 5 + t.day % 3)],
      checkIns: [for (final t in [...inWindow, old]) checkIn(t, CheckInPeriod.am, sleep: 6 + t.day % 2)]);
    expect(i.sleepPainPairs, 5);
  });

  group('activity impact', () {
    final now = DateTime(2026, 6, 20, 20);
    test('needs at least 2 days with and 2 days without the activity', () {
      final pain = [for (int d = 0; d < 6; d++) painAt(DateTime(2026, 6, 20 - d, 12), 5)];
      final once = compute(now, pain: pain, activities: [
        ActivityEntry(timestamp: DateTime(2026, 6, 20, 10), activityType: ActivityType.driving,
          effectOnSymptoms: EffectOnSymptoms.neutral),
      ]);
      expect(once.activityImpacts, isEmpty);
      final everyDay = compute(now, pain: pain, activities: [
        for (int d = 0; d < 6; d++) ActivityEntry(timestamp: DateTime(2026, 6, 20 - d, 10),
          activityType: ActivityType.driving, effectOnSymptoms: EffectOnSymptoms.neutral),
      ]);
      expect(everyDay.activityImpacts, isEmpty);
    });
    test('two entries on one day count as one day', () {
      final pain = [for (int d = 0; d < 6; d++) painAt(DateTime(2026, 6, 20 - d, 12), d < 3 ? 7 : 3)];
      final i = compute(now, pain: pain, activities: [
        for (int d = 0; d < 3; d++) ...[
          ActivityEntry(timestamp: DateTime(2026, 6, 20 - d, 9), activityType: ActivityType.reading,
            effectOnSymptoms: EffectOnSymptoms.worsened),
          ActivityEntry(timestamp: DateTime(2026, 6, 20 - d, 15), activityType: ActivityType.reading,
            effectOnSymptoms: EffectOnSymptoms.worsened),
        ],
      ]);
      expect(i.activityImpacts.single.daysWith, 3);
      expect(i.activityImpacts.single.worsenedCount, 6);
    });
  });

  group('most improved symptom', () {
    final now = DateTime(2026, 6, 20, 20);
    test('ignores drops of 0.5 or less', () {
      final i = compute(now, symptoms: [
        SymptomLog(timestamp: DateTime(2026, 6, 10, 12), symptoms: const {SymptomName.nausea: 3}),
        SymptomLog(timestamp: DateTime(2026, 6, 18, 12), symptoms: const {SymptomName.nausea: 3}),
      ]);
      expect(i.mostImprovedSymptom, isNull);
    });
    test('a symptom that disappeared this week counts as improved', () {
      final i = compute(now, symptoms: [
        SymptomLog(timestamp: DateTime(2026, 6, 10, 12), symptoms: const {SymptomName.dizziness: 4}),
      ]);
      expect(i.mostImprovedSymptom, SymptomName.dizziness);
      expect(i.mostImprovedSymptomChange, -4);
    });
    test('picks the biggest drop', () {
      final i = compute(now, symptoms: [
        SymptomLog(timestamp: DateTime(2026, 6, 10, 12),
          symptoms: const {SymptomName.headache: 6, SymptomName.fatigue: 8}),
        SymptomLog(timestamp: DateTime(2026, 6, 18, 12),
          symptoms: const {SymptomName.headache: 4, SymptomName.fatigue: 2}),
      ]);
      expect(i.mostImprovedSymptom, SymptomName.fatigue);
    });
  });

  group('WeekDelta', () {
    test('change is null when either week is missing', () {
      expect(const WeekDelta(3, null).change, isNull);
      expect(const WeekDelta(null, 3).change, isNull);
      expect(const WeekDelta(3, 5).change, -2);
    });
  });

  group('writeWeeklySummary', () {
    List<String> write({
      WeekDelta pain = const WeekDelta(null, null), WeekDelta sleep = const WeekDelta(null, null),
      WeekDelta mood = const WeekDelta(null, null), int checkIns = 0,
      double? r, int pairs = 0, List<ActivityImpact> impacts = const [], SymptomName? sym,
    }) => writeWeeklySummary(pain: pain, sleep: sleep, mood: mood, checkInsDone: checkIns,
        sleepPainCorrelation: r, sleepPainPairs: pairs, impacts: impacts, mostImprovedSymptom: sym);

    test('first week: reports the average without a comparison', () {
      expect(write(pain: const WeekDelta(4.25, null)).first, 'Your average pain this week was 4.3 out of 10.');
    });
    test('small changes read as steady, large ones as better or worse', () {
      expect(write(pain: const WeekDelta(4.1, 4.0)).first, contains('held steady'));
      expect(write(pain: const WeekDelta(6, 4)).first, contains('rose from 4.0 to 6.0, about 50% higher'));
    });
    test('does not divide by zero when last week averaged 0', () {
      expect(write(pain: const WeekDelta(2, 0)).first, contains('rose from 0.0 to 2.0'));
    });
    test('needs at least 5 paired days before talking about sleep and pain', () {
      expect(write(r: -0.9, pairs: 4).join(' '), isNot(contains('Sleep')));
      expect(write(r: -0.9, pairs: 5).join(' '), contains('Sleep clearly matters'));
    });
    test('sleep and mood changes', () {
      final text = write(sleep: const WeekDelta(6, 7), mood: const WeekDelta(4, 5)).join(' ');
      expect(text, contains('You slept 1.0 hours less per night on average (6.0 h).'));
      expect(text, contains('Your mood dipped by 1.0 points.'));
    });
    test('check-in line changes at 12 of 14', () {
      expect(write(checkIns: 11).last, contains('More check-ins'));
      expect(write(checkIns: 12).last, contains('That consistency'));
    });
    test('small activity effects are not reported', () {
      const tiny = ActivityImpact(type: ActivityType.driving, daysWith: 3, painWith: 5, painWithout: 5,
        painDifference: 0.4, helpedCount: 0, worsenedCount: 0);
      expect(write(impacts: const [tiny]).join(' '), isNot(contains('Driving')));
    });
  });
}
