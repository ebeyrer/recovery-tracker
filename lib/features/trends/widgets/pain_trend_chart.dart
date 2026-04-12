import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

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
    return SizedBox(
      height: 200,
      child: LineChart(LineChartData(
        minY: 0, maxY: 10, minX: 0, maxX: (days - 1).toDouble(),
        gridData: const FlGridData(show: true),
        titlesData: const FlTitlesData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            color: Colors.red,
            barWidth: 2,
            dotData: const FlDotData(show: false),
          ),
        ],
      )),
    );
  }
}
