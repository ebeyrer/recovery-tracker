import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/features/insights/weekly_insights.dart';
import 'package:recovery_tracker/features/insights/widgets/insight_widgets.dart';
import 'package:recovery_tracker/features/trends/widgets/pain_trend_chart.dart';
import 'package:recovery_tracker/features/trends/widgets/symptom_heatmap.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/pain_entry.dart';

// Screen readers get these sentences instead of the drawn charts, so the
// numbers in them have to be right.
void main() {
  group('dailyPainAverages', () {
    PainEntry p(DateTime t, int s) =>
        PainEntry(timestamp: t, score: s, locations: const [PainLocation.neck], quality: PainQuality.dull);

    test('buckets by local day, oldest first, across DST', () {
      final now = DateTime(2026, 3, 10, 9);
      final avgs = dailyPainAverages([
        p(DateTime(2026, 3, 7, 12), 8),
        p(DateTime(2026, 3, 8, 0, 30), 6), // just after midnight on switch day
        p(DateTime(2026, 3, 10, 8), 2),
        p(DateTime(2026, 3, 10, 20), 4),
        p(DateTime(2026, 3, 1, 12), 9),    // outside a 4-day window
      ], days: 4, now: now);
      expect(avgs, [8, 6, null, 3]);
    });

    test('a late-evening entry read back from Firestore stays on its local day', () {
      // 23:30 local is the next day in UTC anywhere west of Greenwich; CI also
      // runs this under America/New_York.
      final t = DateTime(2026, 6, 5, 23, 30);
      final back = PainEntry.fromJson({
        'timestamp': Timestamp.fromDate(t), 'score': 5, 'locations': ['neck'], 'quality': 'dull',
      });
      expect(back.timestamp.isUtc, isTrue);
      expect(dailyPainAverages([back], days: 2, now: DateTime(2026, 6, 6, 9)), [5, null]);
    });
  });

  test('describePainTrend', () {
    expect(describePainTrend([null, null]), 'Pain trend chart, last 2 days. No pain logged.');
    expect(describePainTrend([6, null, 4, 2]),
      'Pain trend chart, last 4 days. Logged on 3 days. Average 4.0 out of 10, lowest 2.0, highest 6.0, most recent 2.0.');
  });

  test('describeSymptomHeatmap lists symptoms by frequency, then severity', () {
    final grid = {
      for (final s in SymptomName.values) s: List<int>.filled(3, 0),
    };
    grid[SymptomName.headache] = [3, 0, 5];
    grid[SymptomName.nausea] = [0, 7, 0];
    expect(describeSymptomHeatmap(grid, 3),
      'Symptom heatmap, last 3 days. Headache: 2 days, worst 5 out of 10. Nausea: 1 day, worst 7 out of 10.');
    expect(heatmapCellLabel(SymptomName.brainFog, 'Dec 3', 0), 'Brain fog, Dec 3: none');
    expect(heatmapCellLabel(SymptomName.brainFog, 'Dec 3', 6), 'Brain fog, Dec 3: 6 out of 10');
    expect(describeSymptomHeatmap({SymptomName.fatigue: [0, 0]}, 2),
      'Symptom heatmap, last 2 days. No symptoms logged.');
  });

  group('insight charts', () {
    test('describePainSleepChart compares this week with the week before', () {
      final days = [
        for (int i = 0; i < 14; i++)
          DaySummary(day: DateTime(2026, 6, 1 + i), pain: i < 7 ? 6 : 3, sleepHours: i < 7 ? null : 7.5),
      ];
      final s = describePainSleepChart(days);
      expect(s, contains('last 14 days, pain logged on 14 of them'));
      expect(s, contains('This week: average pain 3.0 out of 10, average sleep 7.5 hours.'));
      expect(s, contains('Week before: average pain 6.0 out of 10, average sleep not logged.'));
    });

    test('sleepPainSlope and describeSleepPainScatter', () {
      expect(sleepPainSlope([(5, 8), (6, 7), (7, 6)]), closeTo(-1, 1e-9));
      expect(sleepPainSlope([(6, 8), (6, 2)]), isNull);
      expect(describeSleepPainScatter([(5, 8), (6, 7), (7, 6)]),
        'Scatter plot of hours slept against same-day pain, 3 days. '
        'The trend line shows pain about 1.0 points lower for each extra hour of sleep.');
      expect(describeSleepPainScatter([(5, 4), (6, 4), (7, 4)]), endsWith('The trend line is flat.'));
      expect(describeSleepPainScatter([(7, 2), (7, 5), (7, 8)]),
        endsWith("The trend can't be calculated: every day has the same hours of sleep."));
    });

    test('describeActivityImpact agrees with the rounded label', () {
      ActivityImpact i(double d) => ActivityImpact(type: ActivityType.screenTime, daysWith: 5, painWith: 0,
        painWithout: 0, painDifference: d, helpedCount: 0, worsenedCount: 0);
      expect(describeActivityImpact(i(0.62)), 'Screen time, 5 days: pain 0.6 points above your trend');
      expect(describeActivityImpact(i(-1.04)), 'Screen time, 5 days: pain 1.0 points below your trend');
      expect(describeActivityImpact(i(-0.04)), 'Screen time, 5 days: no difference from your trend');
    });
  });
}
