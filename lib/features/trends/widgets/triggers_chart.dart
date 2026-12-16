// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../core/constants.dart';
import '../../../models/activity_entry.dart';
import '../../../models/enums.dart';

class TriggersChart extends StatelessWidget {
  final List<ActivityEntry> activities;
  const TriggersChart({super.key, required this.activities});

  @override
  Widget build(BuildContext context) {
    final worsened = activities.where((a) => a.effectOnSymptoms == EffectOnSymptoms.worsened);
    if (worsened.isEmpty) {
      return const Padding(padding: EdgeInsets.all(24),
        child: Center(child: Text('No "worsened" activities yet')));
    }
    final counts = <ActivityType, int>{};
    for (final a in worsened) {
      counts[a.activityType] = (counts[a.activityType] ?? 0) + 1;
    }
    final entries = counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final maxCount = entries.first.value;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final e in entries) Semantics(
        container: true,
        label: '${activityTypeLabels[e.key]}: worsened symptoms ${e.value} ${e.value == 1 ? 'time' : 'times'}',
        excludeSemantics: true,
        child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(children: [
          SizedBox(width: 140, child: Text(activityTypeLabels[e.key]!,
            style: Theme.of(context).textTheme.bodySmall)),
          Expanded(child: Stack(children: [
            Container(height: 18, color: const Color(0xFFE5E7EB)),
            FractionallySizedBox(widthFactor: e.value / maxCount,
              child: Container(height: 18, color: const Color(0xFFDC2626))),
          ])),
          const SizedBox(width: 8),
          Text('${e.value}', style: Theme.of(context).textTheme.bodySmall),
        ]),
      )),
    ]);
  }
}
