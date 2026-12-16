import 'package:fl_chart/fl_chart.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../core/dates.dart';
import '../../../core/theme.dart';

import '../../../models/pain_entry.dart';

class PainTrendChart extends StatelessWidget {
  final List<PainEntry> entries;
  final int days;
  const PainTrendChart({super.key, required this.entries, required this.days});

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(child: Text('No pain entries yet')),
      );
    }
    final averages = dailyPainAverages(entries, days: days, now: DateTime.now());
    final spots = <FlSpot>[
      for (int i = 0; i < days; i++) if (averages[i] != null) FlSpot(i.toDouble(), averages[i]!),
    ];
    final labelStyle = TextStyle(fontSize: 11, color: Theme.of(context).colorScheme.onSurfaceVariant);
    return Semantics(
      container: true,
      label: describePainTrend(averages),
      child: ExcludeSemantics(child: SizedBox(
      height: 240,
      child: LineChart(LineChartData(
        minY: 0, maxY: 10, minX: 0, maxX: (days - 1).toDouble(),
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          drawVerticalLine: false, horizontalInterval: 2.5,
          getDrawingHorizontalLine: (_) => const FlLine(color: AppColors.outline, strokeWidth: 1),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(), rightTitles: const AxisTitles(), bottomTitles: const AxisTitles(),
          leftTitles: AxisTitles(sideTitles: SideTitles(
            showTitles: true, reservedSize: 28, interval: 5,
            getTitlesWidget: (v, _) => Text(v.toInt().toString(), style: labelStyle),
          )),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            curveSmoothness: 0.2,
            preventCurveOverShooting: true,
            color: AppColors.pain,
            barWidth: 3,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(show: true, gradient: LinearGradient(
              begin: Alignment.topCenter, end: Alignment.bottomCenter,
              colors: [AppColors.pain.withValues(alpha: 0.25), AppColors.pain.withValues(alpha: 0.0)],
            )),
          ),
        ],
      )),
    )));
  }
}

/// Average pain per calendar day for the [days] days ending today, oldest
/// first; null where nothing was logged.
List<double?> dailyPainAverages(List<PainEntry> entries, {required int days, required DateTime now}) {
  final startDay = addDays(dateOnly(now), -(days - 1));
  final byDay = <int, List<int>>{};
  for (final e in entries) {
    final idx = daysBetween(startDay, e.timestamp);
    if (idx < 0 || idx >= days) continue;
    byDay.putIfAbsent(idx, () => []).add(e.score);
  }
  return [
    for (int i = 0; i < days; i++)
      byDay[i] == null ? null : byDay[i]!.reduce((a, b) => a + b) / byDay[i]!.length,
  ];
}

/// Screen-reader text for [PainTrendChart].
String describePainTrend(List<double?> averages) {
  final logged = averages.whereType<double>().toList();
  final base = 'Pain trend chart, last ${averages.length} days.';
  if (logged.isEmpty) return '$base No pain logged.';
  final mean = logged.reduce((a, b) => a + b) / logged.length;
  final lo = logged.reduce((a, b) => a < b ? a : b), hi = logged.reduce((a, b) => a > b ? a : b);
  String f(double v) => v.toStringAsFixed(1);
  return '$base Logged on ${logged.length} days. Average ${f(mean)} out of 10, '
      'lowest ${f(lo)}, highest ${f(hi)}, most recent ${f(logged.last)}.';
}
