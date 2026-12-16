import 'package:fl_chart/fl_chart.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../core/dates.dart';
import '../../../core/theme.dart';

import '../../../models/check_in.dart';
import '../../../models/enums.dart';

class SleepMoodChart extends StatelessWidget {
  final List<CheckIn> checkIns;
  final int days;
  const SleepMoodChart({super.key, required this.checkIns, required this.days});

  @override
  Widget build(BuildContext context) {
    if (checkIns.isEmpty) {
      return const SizedBox(height: 200, child: Center(child: Text('No check-ins yet')));
    }
    final startDay = addDays(dateOnly(DateTime.now()), -(days - 1));
    final sleepByDay = List<double?>.filled(days, null);
    final moodByDay = List<int?>.filled(days, null);
    for (final c in checkIns) {
      final idx = daysBetween(startDay, c.day);
      if (idx < 0 || idx >= days) continue;
      if (c.period == CheckInPeriod.am && c.sleepQuality != null) {
        sleepByDay[idx] = c.sleepQuality!.toDouble();
      }
      moodByDay[idx] = c.mood;
    }
    final sleepSpots = [
      for (int i = 0; i < days; i++) if (sleepByDay[i] != null) FlSpot(i.toDouble(), sleepByDay[i]!),
    ];
    final moodSpots = [
      for (int i = 0; i < days; i++) if (moodByDay[i] != null) FlSpot(i.toDouble(), moodByDay[i]!.toDouble()),
    ];
    Widget legend(Color c, String l) => Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 14, height: 4, decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(2))),
      const SizedBox(width: 6),
      Flexible(child: Text(l, style: Theme.of(context).textTheme.bodySmall)),
    ]);
    final labelStyle = TextStyle(fontSize: 11, color: Theme.of(context).colorScheme.onSurfaceVariant);
    String avg(List<num?> v) {
      final xs = v.whereType<num>().toList();
      return xs.isEmpty ? 'not logged' : '${(xs.reduce((a, b) => a + b) / xs.length).toStringAsFixed(1)} out of 10';
    }
    final label = 'Sleep quality and mood chart, last $days days. '
        'Average sleep quality ${avg(sleepByDay)}, average mood ${avg(moodByDay)}.';
    return Semantics(container: true, label: label, child: ExcludeSemantics(child:
     Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
     Wrap(spacing: 16, children: [legend(AppColors.sleep, 'Sleep quality'), legend(AppColors.mood, 'Mood')]),
     const SizedBox(height: 12),
     SizedBox(
      height: 220,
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
          LineChartBarData(spots: sleepSpots, color: AppColors.sleep, barWidth: 2.5, isCurved: true, preventCurveOverShooting: true,
            dotData: const FlDotData(show: false)),
          LineChartBarData(spots: moodSpots, color: AppColors.mood, barWidth: 2.5, isCurved: true, preventCurveOverShooting: true,
            dotData: const FlDotData(show: false)),
        ],
      )),
     ),
    ])));
  }
}
