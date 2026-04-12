import 'package:flutter/material.dart';

class QuickLogButtons extends StatelessWidget {
  final VoidCallback onPain;
  final VoidCallback onSymptoms;
  final VoidCallback onActivity;
  const QuickLogButtons({super.key, required this.onPain, required this.onSymptoms, required this.onActivity});

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(8),
      child: Row(children: [
        Expanded(child: _btn(context, 'Pain', const Color(0xFFFEE2E2), const Color(0xFF991B1B), onPain)),
        const SizedBox(width: 6),
        Expanded(child: _btn(context, 'Symptoms', const Color(0xFFFEF3C7), const Color(0xFF92400E), onSymptoms)),
        const SizedBox(width: 6),
        Expanded(child: _btn(context, 'Activity', const Color(0xFFDBEAFE), const Color(0xFF1E40AF), onActivity)),
      ]),
    ),
  );

  Widget _btn(BuildContext c, String label, Color bg, Color fg, VoidCallback onTap) =>
    Material(color: bg, borderRadius: BorderRadius.circular(8),
      child: InkWell(borderRadius: BorderRadius.circular(8), onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Center(child: Text(label, style: TextStyle(color: fg, fontWeight: FontWeight.w600))),
        ),
      ),
    );
}
