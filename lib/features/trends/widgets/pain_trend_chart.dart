import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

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
    final byDay = <int, List<int>>{};
    final start = DateTime.now().subtract(Duration(days: days - 1));
    for (final e in entries) {
      final dayIdx = e.timestamp.toLocal().difference(DateTime(start.year, start.month, start.day)).inDays;
      if (dayIdx < 0 || dayIdx >= days) continue;
      byDay.putIfAbsent(dayIdx, () => []).add(e.score);
    }
    final spots = <FlSpot>[];
    for (int i = 0; i < days; i++) {
      final scores = byDay[i];
      if (scores != null && scores.isNotEmpty) {
        final avg = scores.reduce((a, b) => a + b) / scores.length;
        spots.add(FlSpot(i.toDouble(), avg));
      }
    }
    final labelStyle = TextStyle(fontSize: 11, color: Theme.of(context).colorScheme.onSurfaceVariant);
    return SizedBox(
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
              colors: [AppColors.pain.withOpacity(0.25), AppColors.pain.withOpacity(0.0)],
            )),
          ),
        ],
      )),
    );
  }
}
