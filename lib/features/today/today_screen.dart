// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../core/theme.dart';

import '../../models/enums.dart';
import 'today_bloc.dart';
import 'today_event.dart';
import 'today_state.dart';
import 'widgets/hero_checkin_card.dart';
import 'widgets/quick_log_buttons.dart';

class TodayScreen extends StatefulWidget {
  final void Function(CheckInPeriod) onStartCheckin;
  final VoidCallback onLogPain;
  final VoidCallback onLogSymptoms;
  final VoidCallback onLogActivity;
  final VoidCallback? onOpenSettings;
  final VoidCallback? onOpenInsights;
  const TodayScreen({
    super.key,
    required this.onStartCheckin,
    required this.onLogPain,
    required this.onLogSymptoms,
    required this.onLogActivity,
    this.onOpenSettings,
    this.onOpenInsights,
  });
  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TodayBloc>().add(const TodayRefresh());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<TodayBloc, TodayState>(
          builder: (context, state) => switch (state) {
            TodayLoading() => const Center(child: CircularProgressIndicator()),
            TodayError(message: final m) => Center(child: Text(m)),
            TodayLoaded() => _Loaded(state: state, parent: widget),
          },
        ),
      ),
    );
  }
}

class _Loaded extends StatelessWidget {
  final TodayLoaded state;
  final TodayScreen parent;
  const _Loaded({required this.state, required this.parent});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    final now = DateTime.now();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        Center(child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(DateFormat('EEEE, MMMM d').format(now).toUpperCase(),
                  style: t.labelMedium?.copyWith(color: muted, letterSpacing: 1.1, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text('${_greeting(now.hour)}, ${state.profile.displayName}', style: t.headlineSmall),
              ])),
              if (parent.onOpenSettings != null) IconButton.filledTonal(
                tooltip: 'Settings',
                onPressed: parent.onOpenSettings,
                icon: const Icon(Icons.tune_rounded),
              ),
            ]),
            const SizedBox(height: 20),
            _RecoveryBanner(state: state),
            const SizedBox(height: 16),
            HeroCheckinCard(
              period: state.heroPeriod,
              onStart: () { if (state.heroPeriod != null) parent.onStartCheckin(state.heroPeriod!); },
            ),
            const SizedBox(height: 24),
            Text('Quick log', style: t.titleMedium),
            const SizedBox(height: 10),
            QuickLogButtons(
              onPain: parent.onLogPain,
              onSymptoms: parent.onLogSymptoms,
              onActivity: parent.onLogActivity,
            ),
            if (parent.onOpenInsights != null) ...[
              const SizedBox(height: 24),
              _InsightsTeaser(onTap: parent.onOpenInsights!),
            ],
          ]),
        )),
      ],
    );
  }

  String _greeting(int h) {
    if (h < 12) return 'Good morning';
    if (h < 18) return 'Good afternoon';
    return 'Good evening';
  }
}

class _RecoveryBanner extends StatelessWidget {
  final TodayLoaded state;
  const _RecoveryBanner({required this.state});

  @override
  Widget build(BuildContext context) {
    final onHero = Colors.white.withValues(alpha: 0.85);
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 20),
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('RECOVERY', style: TextStyle(color: onHero, fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1.2)),
          const SizedBox(height: 4),
          // One Text (not a Row) so it wraps at large text sizes instead of
          // overflowing, and reads as "Day 42 of recovery".
          Semantics(
            container: true,
            label: 'Day ${state.dayOfRecovery} of recovery',
            excludeSemantics: true,
            child: Text.rich(
            TextSpan(children: [
              const TextSpan(text: 'Day ', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
              TextSpan(text: '${state.dayOfRecovery}', style: const TextStyle(
                fontSize: 44, fontWeight: FontWeight.w800, letterSpacing: -1.5, height: 1.1)),
            ]),
            style: const TextStyle(color: Colors.white),
          )),
          const SizedBox(height: 2),
          Text('Since ${DateFormat.yMMMd().format(state.profile.injuryStartDate.toLocal())}', style: TextStyle(color: onHero)),
        ])),
        const SizedBox(width: 8),
        Flexible(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          _CheckChip(label: 'AM', done: state.amDone),
          const SizedBox(height: 8),
          _CheckChip(label: 'PM', done: state.pmDone),
        ])),
      ]),
    );
  }
}

class _CheckChip extends StatelessWidget {
  final String label;
  final bool done;
  const _CheckChip({required this.label, required this.done});
  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    label: '$label check-in ${done ? 'done' : 'not done yet'}',
    excludeSemantics: true,
    child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: done ? Colors.white : Colors.white.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
    ),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(done ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
        size: 16, color: done ? AppColors.good : Colors.white),
      const SizedBox(width: 6),
      Flexible(child: Text('$label check-in', style: TextStyle(
        fontSize: 12, fontWeight: FontWeight.w700, color: done ? const Color(0xFF212529) : Colors.white))),
    ]),
  ));
}

class _InsightsTeaser extends StatelessWidget {
  final VoidCallback onTap;
  const _InsightsTeaser({required this.onTap});
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    // Merged so the tappable node carries the title and description as its label.
    return MergeSemantics(child: Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(color: AppColors.sleepSoft, borderRadius: BorderRadius.circular(14)),
              child: const Icon(Icons.auto_awesome_rounded, color: AppColors.sleep),
            ),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Your weekly insights', style: t.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 2),
              Text('Trends, sleep vs pain, and what helps, written on this device.',
                style: t.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
            ])),
            const Icon(Icons.chevron_right_rounded),
          ]),
        ),
      ),
    ));
  }
}
