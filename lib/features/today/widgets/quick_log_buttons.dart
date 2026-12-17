// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../core/theme.dart';

class QuickLogButtons extends StatelessWidget {
  final VoidCallback onPain;
  final VoidCallback onSymptoms;
  final VoidCallback onActivity;
  const QuickLogButtons({super.key, required this.onPain, required this.onSymptoms, required this.onActivity});

  @override
  Widget build(BuildContext context) => Row(children: [
    Expanded(child: _QuickLogTile(label: 'Pain', icon: Icons.healing_rounded,
      bg: AppColors.painSoft, fg: AppColors.pain, onTap: onPain)),
    const SizedBox(width: 10),
    Expanded(child: _QuickLogTile(label: 'Symptoms', icon: Icons.psychology_alt_rounded,
      bg: AppColors.moodSoft, fg: AppColors.mood, onTap: onSymptoms)),
    const SizedBox(width: 10),
    Expanded(child: _QuickLogTile(label: 'Activity', icon: Icons.directions_walk_rounded,
      bg: const Color(0xFFDBE4FF), fg: AppColors.seed, onTap: onActivity)),
  ]);
}

class _QuickLogTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color bg;
  final Color fg;
  final VoidCallback onTap;
  const _QuickLogTile({required this.label, required this.icon, required this.bg, required this.fg, required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: const BorderSide(color: AppColors.outline),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Semantics(button: true, label: 'Log ${label.toLowerCase()}', excludeSemantics: true, child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Column(children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, color: fg),
          ),
          const SizedBox(height: 10),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700)),
        ]),
      )),
    ),
  );
}
