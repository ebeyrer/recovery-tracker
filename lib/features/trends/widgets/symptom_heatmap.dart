// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/constants.dart';
import '../../../core/dates.dart';
import '../../../models/enums.dart';
import '../../../models/symptom_log.dart';

class SymptomHeatmap extends StatelessWidget {
  final List<SymptomLog> logs;
  final int days;
  const SymptomHeatmap({super.key, required this.logs, required this.days});

  @override
  Widget build(BuildContext context) {
    if (logs.isEmpty) {
      return const Padding(padding: EdgeInsets.all(24),
        child: Center(child: Text('No symptom logs yet')));
    }
    final startDay = addDays(dateOnly(DateTime.now()), -(days - 1));
    final maxByDayBySymptom = <SymptomName, List<int>>{
      for (final s in SymptomName.values) s: List<int>.filled(days, 0),
    };
    for (final log in logs) {
      final idx = daysBetween(startDay, log.timestamp);
      if (idx < 0 || idx >= days) continue;
      log.symptoms.forEach((s, sev) {
        if (sev > maxByDayBySymptom[s]![idx]) {
          maxByDayBySymptom[s]![idx] = sev;
        }
      });
    }
    // The summary is the container's label; the scroll view and every cell
    // stay in the tree so screen readers can still scroll and read each day.
    final dayLabels = [for (int i = 0; i < days; i++) DateFormat.MMMd().format(addDays(startDay, i))];
    return Semantics(
      container: true,
      label: describeSymptomHeatmap(maxByDayBySymptom, days),
      child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        for (final s in SymptomName.values) Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(children: [
            SizedBox(width: 130, child: Text(symptomLabels[s]!,
              style: Theme.of(context).textTheme.bodySmall)),
            for (int i = 0; i < days; i++) Semantics(
              container: true,
              label: heatmapCellLabel(s, dayLabels[i], maxByDayBySymptom[s]![i]),
              child: Container(
                width: 14, height: 14, margin: const EdgeInsets.only(right: 1),
                decoration: BoxDecoration(
                  color: _color(maxByDayBySymptom[s]![i]),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ]),
        ),
      ]),
    ));
  }

  Color _color(int sev) {
    if (sev == 0) return const Color(0xFFE5E7EB);
    final t = sev / 10;
    return Color.lerp(const Color(0xFFFEF3C7), const Color(0xFFB91C1C), t)!;
  }
}

/// Screen-reader text for one heatmap cell.
String heatmapCellLabel(SymptomName s, String day, int severity) =>
    '${symptomLabels[s]}, $day: ${severity == 0 ? 'none' : '$severity out of 10'}';

/// Screen-reader text for [SymptomHeatmap]: each symptom that showed up, how
/// many days, and its worst severity, most frequent first.
String describeSymptomHeatmap(Map<SymptomName, List<int>> maxByDay, int days) {
  final rows = [
    for (final e in maxByDay.entries)
      if (e.value.any((v) => v > 0))
        (e.key, e.value.where((v) => v > 0).length, e.value.reduce((a, b) => a > b ? a : b)),
  ]..sort((a, b) => b.$2 != a.$2 ? b.$2.compareTo(a.$2) : b.$3.compareTo(a.$3));
  final base = 'Symptom heatmap, last $days days.';
  if (rows.isEmpty) return '$base No symptoms logged.';
  return '$base ${rows.map((r) => '${symptomLabels[r.$1]}: ${r.$2} ${r.$2 == 1 ? 'day' : 'days'}, '
      'worst ${r.$3} out of 10').join('. ')}.';
}
