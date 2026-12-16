// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../core/theme.dart';
import '../../../models/enums.dart';

class HeroCheckinCard extends StatelessWidget {
  final CheckInPeriod? period;
  final VoidCallback onStart;
  const HeroCheckinCard({super.key, required this.period, required this.onStart});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    if (period == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(color: AppColors.goodSoft, borderRadius: BorderRadius.circular(14)),
              child: const Icon(Icons.check_circle_rounded, color: AppColors.good),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Text('All check-ins done — log anything ad hoc below.'),
            ),
          ]),
        ),
      );
    }
    final isAm = period == CheckInPeriod.am;
    final label = isAm ? 'AM Check-in' : 'PM Check-in';
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                color: isAm ? AppColors.moodSoft : AppColors.sleepSoft,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(isAm ? Icons.wb_twilight_rounded : Icons.nightlight_round,
                color: isAm ? AppColors.mood : AppColors.sleep),
            ),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: t.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 2),
              Text(isAm ? 'How are you feeling this morning?' : 'How was your day?',
                style: t.bodyMedium?.copyWith(color: muted)),
            ])),
          ]),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onStart,
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Start (~30 sec)', style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ]),
      ),
    );
  }
}
