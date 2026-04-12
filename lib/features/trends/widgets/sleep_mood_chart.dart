import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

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
    final start = DateTime.now().subtract(Duration(days: days - 1));
    final startDay = DateTime(start.year, start.month, start.day);
    final sleepByDay = List<double?>.filled(days, null);
    final moodByDay = List<int?>.filled(days, null);
    for (final c in checkIns) {
      final idx = c.timestamp.toLocal().difference(startDay).inDays;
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
    return SizedBox(
      height: 200,
      child: LineChart(LineChartData(
        minY: 0, maxY: 10, minX: 0, maxX: (days - 1).toDouble(),
        gridData: const FlGridData(show: true),
        titlesData: const FlTitlesData(show: false),
        lineBarsData: [
          LineChartBarData(spots: sleepSpots, color: Colors.indigo, barWidth: 2,
            dotData: const FlDotData(show: false)),
          LineChartBarData(spots: moodSpots, color: Colors.amber, barWidth: 2,
            dotData: const FlDotData(show: false)),
        ],
      )),
    );
  }
}
