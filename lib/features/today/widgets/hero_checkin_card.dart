import 'package:flutter/material.dart';

import '../../../models/enums.dart';

class HeroCheckinCard extends StatelessWidget {
  final CheckInPeriod? period;
  final VoidCallback onStart;
  const HeroCheckinCard({super.key, required this.period, required this.onStart});

  @override
  Widget build(BuildContext context) {
    if (period == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(children: const [
            Icon(Icons.check_circle, color: Colors.green, size: 28),
            SizedBox(width: 12),
            Expanded(
              child: Text('All check-ins done — log anything ad hoc below.'),
            ),
          ]),
        ),
      );
    }
    final label = period == CheckInPeriod.am ? 'AM Check-in' : 'PM Check-in';
    return Card(
      color: Theme.of(context).colorScheme.primary.withOpacity(0.08),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Theme.of(context).colorScheme.primary, width: 2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            const Icon(Icons.alarm),
            const SizedBox(width: 8),
            Text(label, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          ]),
          const SizedBox(height: 6),
          Text(period == CheckInPeriod.am ? 'How are you feeling this morning?' : 'How was your day?'),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: onStart,
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(44)),
            child: const Text('Start (~30 sec)'),
          ),
        ]),
      ),
    );
  }
}
