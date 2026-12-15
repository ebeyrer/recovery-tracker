import 'dart:math' as math;

import 'package:equatable/equatable.dart';

import '../../core/constants.dart';
import '../../models/activity_entry.dart';
import '../../models/check_in.dart';
import '../../models/enums.dart';
import '../../models/pain_entry.dart';
import '../../models/symptom_log.dart';

/// One calendar day of aggregated data. Any field may be null when nothing
/// was logged that day.
class DaySummary extends Equatable {
  final DateTime day;
  final double? pain;
  final double? sleepHours;
  final double? mood;
  const DaySummary({required this.day, this.pain, this.sleepHours, this.mood});
  @override List<Object?> get props => [day, pain, sleepHours, mood];
}

/// A metric compared between this week and the week before.
class WeekDelta extends Equatable {
  final double? thisWeek;
  final double? lastWeek;
  const WeekDelta(this.thisWeek, this.lastWeek);
  double? get change => (thisWeek == null || lastWeek == null) ? null : thisWeek! - lastWeek!;
  @override List<Object?> get props => [thisWeek, lastWeek];
}

/// How pain looked on days with an activity versus days without it.
///
/// [painDifference] is trend-adjusted: each day's pain is compared with the
/// user's overall recovery trend line, so an activity that happened to be
/// logged mostly early in recovery (when pain was higher anyway) is not
/// blamed for it.
class ActivityImpact extends Equatable {
  final ActivityType type;
  final int daysWith;
  final double painWith;
  final double painWithout;
  /// Positive means pain ran higher than the trend on days with this activity.
  final double painDifference;
  final int helpedCount;
  final int worsenedCount;
  const ActivityImpact({
    required this.type, required this.daysWith, required this.painWith,
    required this.painWithout, required this.painDifference,
    required this.helpedCount, required this.worsenedCount,
  });
  @override List<Object?> get props => [type, daysWith, painWith, painWithout, painDifference, helpedCount, worsenedCount];
}

class WeeklyInsights extends Equatable {
  /// The last 14 days, oldest first. Index 7..13 is "this week".
  final List<DaySummary> days;
  final WeekDelta pain;
  final WeekDelta sleep;
  final WeekDelta mood;
  /// Check-ins completed in the last 7 days, out of 14 possible (AM + PM).
  final int checkInsDone;
  final int checkInsPossible;
  /// Pearson correlation between sleep hours and same-day pain over the
  /// analysis window, or null when there are too few paired days.
  final double? sleepPainCorrelation;
  final int sleepPainPairs;
  /// (sleep hours, pain) pairs used for the correlation.
  final List<(double, double)> sleepPainPoints;
  /// Sorted from most aggravating to most helpful.
  final List<ActivityImpact> activityImpacts;
  final SymptomName? mostImprovedSymptom;
  final double? mostImprovedSymptomChange;
  final List<String> summary;

  const WeeklyInsights({
    required this.days, required this.pain, required this.sleep, required this.mood,
    required this.checkInsDone, required this.checkInsPossible,
    required this.sleepPainCorrelation, required this.sleepPainPairs,
    required this.sleepPainPoints, required this.activityImpacts,
    required this.mostImprovedSymptom, required this.mostImprovedSymptomChange,
    required this.summary,
  });

  bool get hasEnoughData => days.where((d) => d.pain != null).length >= 3;

  @override
  List<Object?> get props => [
    days, pain, sleep, mood, checkInsDone, checkInsPossible, sleepPainCorrelation,
    sleepPainPairs, sleepPainPoints, activityImpacts, mostImprovedSymptom,
    mostImprovedSymptomChange, summary,
  ];
}

/// Pearson correlation coefficient, or null when undefined.
double? pearson(List<double> xs, List<double> ys) {
  final n = math.min(xs.length, ys.length);
  if (n < 3) return null;
  final mx = xs.take(n).reduce((a, b) => a + b) / n;
  final my = ys.take(n).reduce((a, b) => a + b) / n;
  double sxy = 0, sxx = 0, syy = 0;
  for (int i = 0; i < n; i++) {
    final dx = xs[i] - mx, dy = ys[i] - my;
    sxy += dx * dy; sxx += dx * dx; syy += dy * dy;
  }
  if (sxx == 0 || syy == 0) return null;
  return sxy / math.sqrt(sxx * syy);
}

double? _mean(Iterable<num> v) => v.isEmpty ? null : v.fold<double>(0, (a, b) => a + b) / v.length;

DateTime _dayOf(DateTime t) { final l = t.toLocal(); return DateTime(l.year, l.month, l.day); }

/// Builds the weekly insights entirely on-device from the user's own entries.
/// No network calls; the summary is assembled from deterministic templates.
WeeklyInsights computeWeeklyInsights({
  required DateTime now,
  required List<PainEntry> pain,
  required List<CheckIn> checkIns,
  required List<SymptomLog> symptoms,
  required List<ActivityEntry> activities,
  int correlationWindowDays = 28,
}) {
  final today = _dayOf(now);
  final windowStart = today.subtract(Duration(days: correlationWindowDays - 1));

  final painByDay = <DateTime, List<int>>{};
  for (final p in pain) { painByDay.putIfAbsent(_dayOf(p.timestamp), () => []).add(p.score); }
  final sleepByDay = <DateTime, double>{};
  final moodByDay = <DateTime, List<int>>{};
  for (final c in checkIns) {
    final d = _dayOf(c.timestamp);
    if (c.period == CheckInPeriod.am && c.sleepHours != null) sleepByDay[d] = c.sleepHours!;
    moodByDay.putIfAbsent(d, () => []).add(c.mood);
  }
  double? painOn(DateTime d) => _mean(painByDay[d] ?? const []);

  final days = [
    for (int i = 13; i >= 0; i--)
      () {
        final d = today.subtract(Duration(days: i));
        return DaySummary(day: d, pain: painOn(d), sleepHours: sleepByDay[d], mood: _mean(moodByDay[d] ?? const []));
      }(),
  ];
  WeekDelta delta(double? Function(DaySummary) f) => WeekDelta(
    _mean(days.sublist(7).map(f).whereType<double>()),
    _mean(days.sublist(0, 7).map(f).whereType<double>()),
  );

  final weekStart = today.subtract(const Duration(days: 6));
  final checkInsDone = checkIns
      .where((c) => !_dayOf(c.timestamp).isBefore(weekStart) && !_dayOf(c.timestamp).isAfter(today))
      .map((c) => '${c.dateLocal}-${c.period.wire}').toSet().length;

  // Sleep vs same-day pain across the window.
  final points = <(double, double)>[];
  sleepByDay.forEach((d, s) {
    if (d.isBefore(windowStart) || d.isAfter(today)) return;
    final p = painOn(d);
    if (p != null) points.add((s, p));
  });
  points.sort((a, b) => a.$1.compareTo(b.$1));
  final r = pearson([for (final p in points) p.$1], [for (final p in points) p.$2]);

  // Activity impact: average pain on days with vs. without each activity.
  final painDays = painByDay.keys.where((d) => !d.isBefore(windowStart) && !d.isAfter(today)).toSet();
  final actDays = <ActivityType, Set<DateTime>>{};
  final helped = <ActivityType, int>{}, worsened = <ActivityType, int>{};
  for (final a in activities) {
    final d = _dayOf(a.timestamp);
    if (d.isBefore(windowStart) || d.isAfter(today)) continue;
    actDays.putIfAbsent(a.activityType, () => {}).add(d);
    if (a.effectOnSymptoms == EffectOnSymptoms.helped) helped[a.activityType] = (helped[a.activityType] ?? 0) + 1;
    if (a.effectOnSymptoms == EffectOnSymptoms.worsened) worsened[a.activityType] = (worsened[a.activityType] ?? 0) + 1;
  }
  // Residual of each day's pain from a least-squares trend line, so the
  // comparison is not confounded by overall improvement over time.
  final sortedPainDays = painDays.toList()..sort();
  final dayX = [for (final d in sortedPainDays) d.difference(windowStart).inDays.toDouble()];
  final dayY = [for (final d in sortedPainDays) painOn(d)!];
  final residual = <DateTime, double>{};
  if (sortedPainDays.isNotEmpty) {
    final mx = _mean(dayX)!, my = _mean(dayY)!;
    double sxy = 0, sxx = 0;
    for (int k = 0; k < dayX.length; k++) { sxy += (dayX[k] - mx) * (dayY[k] - my); sxx += (dayX[k] - mx) * (dayX[k] - mx); }
    final slope = sxx == 0 ? 0.0 : sxy / sxx;
    for (int k = 0; k < dayX.length; k++) { residual[sortedPainDays[k]] = dayY[k] - (my + slope * (dayX[k] - mx)); }
  }
  final impacts = <ActivityImpact>[];
  actDays.forEach((type, set) {
    final withDays = painDays.intersection(set);
    final withoutDays = painDays.difference(set);
    if (withDays.length < 2 || withoutDays.length < 2) return;
    impacts.add(ActivityImpact(
      type: type, daysWith: withDays.length,
      painWith: _mean(withDays.map((d) => painOn(d)!))!,
      painWithout: _mean(withoutDays.map((d) => painOn(d)!))!,
      painDifference: _mean(withDays.map((d) => residual[d]!))! - _mean(withoutDays.map((d) => residual[d]!))!,
      helpedCount: helped[type] ?? 0, worsenedCount: worsened[type] ?? 0,
    ));
  });
  impacts.sort((a, b) => b.painDifference.compareTo(a.painDifference));

  // Most improved symptom: biggest drop in average daily max severity.
  final lastWeekStart = today.subtract(const Duration(days: 13));
  final symThis = <SymptomName, List<int>>{}, symLast = <SymptomName, List<int>>{};
  for (final s in symptoms) {
    final d = _dayOf(s.timestamp);
    if (d.isBefore(lastWeekStart) || d.isAfter(today)) continue;
    final bucket = d.isBefore(weekStart) ? symLast : symThis;
    s.symptoms.forEach((k, v) => bucket.putIfAbsent(k, () => []).add(v));
  }
  SymptomName? bestSym; double? bestChange;
  for (final k in symLast.keys) {
    final before = _mean(symLast[k]!)!;
    final after = _mean(symThis[k] ?? const []) ?? 0;
    final change = after - before;
    if (change < -0.5 && (bestChange == null || change < bestChange)) { bestSym = k; bestChange = change; }
  }

  final painDelta = delta((d) => d.pain);
  final sleepDelta = delta((d) => d.sleepHours);
  final moodDelta = delta((d) => d.mood);

  return WeeklyInsights(
    days: days, pain: painDelta, sleep: sleepDelta, mood: moodDelta,
    checkInsDone: checkInsDone, checkInsPossible: 14,
    sleepPainCorrelation: r, sleepPainPairs: points.length, sleepPainPoints: points,
    activityImpacts: impacts,
    mostImprovedSymptom: bestSym, mostImprovedSymptomChange: bestChange,
    summary: writeWeeklySummary(
      pain: painDelta, sleep: sleepDelta, mood: moodDelta,
      checkInsDone: checkInsDone, sleepPainCorrelation: r, sleepPainPairs: points.length,
      impacts: impacts, mostImprovedSymptom: bestSym,
    ),
  );
}

String correlationStrength(double r) {
  final a = r.abs();
  if (a >= 0.6) return 'strong';
  if (a >= 0.35) return 'moderate';
  if (a >= 0.15) return 'weak';
  return 'no clear';
}

String _fmt(double v) => v.toStringAsFixed(1);

/// One sentence on how sleep and same-day pain move together. The claim grows
/// with the correlation: only a moderate or strong link says sleep "matters";
/// a weak one is reported as a hint, so a noisy r of -0.2 is never sold as a
/// finding.
String describeSleepPainLink(double r, int days) {
  final strength = correlationStrength(r);
  if (r <= -0.6) {
    return 'Sleep clearly matters for you: across $days days there is a $strength link between more sleep '
        'and lower pain the same day.';
  }
  if (r <= -0.35) {
    return 'Sleep seems to matter for you: across $days days there is a $strength link between more sleep '
        'and lower pain the same day.';
  }
  if (r <= -0.15) {
    return 'Across $days days, more sleep has gone with slightly lower pain, but the link is weak. '
        'Keep logging to see if it holds.';
  }
  if (r >= 0.35) {
    return 'Unusually, longer sleep has gone with higher pain across $days days ($strength link). '
        'This can be a sign of rough nights after bad days.';
  }
  if (r >= 0.15) {
    return 'Across $days days, longer sleep has gone with slightly higher pain, but the link is weak '
        'and may be noise.';
  }
  return 'Across $days days, sleep length and pain do not move together in a clear way.';
}

/// Plain-language summary, written from templates. Hedged on purpose: these
/// are patterns in self-reported data, not medical conclusions.
List<String> writeWeeklySummary({
  required WeekDelta pain,
  required WeekDelta sleep,
  required WeekDelta mood,
  required int checkInsDone,
  required double? sleepPainCorrelation,
  required int sleepPainPairs,
  required List<ActivityImpact> impacts,
  required SymptomName? mostImprovedSymptom,
}) {
  final out = <String>[];

  if (pain.thisWeek == null) {
    out.add('You did not log any pain this week. A few quick entries will unlock trends here.');
  } else if (pain.change == null) {
    out.add('Your average pain this week was ${_fmt(pain.thisWeek!)} out of 10.');
  } else {
    final c = pain.change!;
    final pct = pain.lastWeek! == 0 ? 0 : (c.abs() / pain.lastWeek! * 100).round();
    if (c <= -0.3) {
      out.add('Good week. Your average pain fell from ${_fmt(pain.lastWeek!)} to ${_fmt(pain.thisWeek!)}, '
          'about $pct% lower than the week before.');
    } else if (c >= 0.3) {
      out.add('A harder week. Your average pain rose from ${_fmt(pain.lastWeek!)} to ${_fmt(pain.thisWeek!)}, '
          'about $pct% higher than the week before.');
    } else {
      out.add('Your pain held steady this week at about ${_fmt(pain.thisWeek!)} out of 10.');
    }
  }

  if (sleepPainCorrelation != null && sleepPainPairs >= 5) {
    out.add(describeSleepPainLink(sleepPainCorrelation, sleepPainPairs));
  }
  if (sleep.change != null && sleep.change!.abs() >= 0.3) {
    out.add('You slept ${_fmt(sleep.change!.abs())} hours ${sleep.change! > 0 ? 'more' : 'less'} per night on average '
        '(${_fmt(sleep.thisWeek!)} h).');
  }

  final worst = impacts.where((i) => i.painDifference >= 0.5).toList();
  final best = impacts.where((i) => i.painDifference <= -0.5).toList().reversed.toList();
  if (worst.isNotEmpty) {
    final w = worst.first;
    out.add('${activityTypeLabels[w.type]} looks like your biggest trigger: on days you logged it, pain ran about '
        '${_fmt(w.painDifference)} points above your recovery trend.');
  }
  if (best.isNotEmpty) {
    final b = best.first;
    out.add('${activityTypeLabels[b.type]} seems to help, with pain about ${_fmt(-b.painDifference)} points below '
        'your trend on days you did it.');
  }

  if (mostImprovedSymptom != null) {
    out.add('${symptomLabels[mostImprovedSymptom]} eased the most compared with last week.');
  }
  if (mood.change != null && mood.change!.abs() >= 0.5) {
    out.add('Your mood ${mood.change! > 0 ? 'lifted' : 'dipped'} by ${_fmt(mood.change!.abs())} points.');
  }

  out.add(checkInsDone >= 12
      ? 'You completed $checkInsDone of 14 check-ins. That consistency is what makes these patterns reliable.'
      : 'You completed $checkInsDone of 14 check-ins. More check-ins make these patterns more reliable.');
  return out;
}
