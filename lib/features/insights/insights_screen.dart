// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../core/theme.dart';
import 'insights_cubit.dart';
import 'insights_state.dart';
import 'weekly_insights.dart';
import 'widgets/insight_widgets.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});
  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<InsightsCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weekly insights'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => context.read<InsightsCubit>().load(),
          ),
        ],
      ),
      body: BlocBuilder<InsightsCubit, InsightsState>(
        builder: (context, state) => switch (state) {
          InsightsLoading() => const Center(child: CircularProgressIndicator()),
          InsightsError(message: final m) => Center(child: Text(m)),
          InsightsLoaded(insights: final i) => i.hasEnoughData
              ? _InsightsBody(insights: i)
              : const _NotEnoughData(),
        },
      ),
    );
  }
}

class _NotEnoughData extends StatelessWidget {
  const _NotEnoughData();
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.auto_awesome_rounded, size: 48, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 16),
        Text('Insights unlock after 3 days of logging', style: Theme.of(context).textTheme.titleMedium,
          textAlign: TextAlign.center),
        const SizedBox(height: 8),
        const Text('Log pain and do your check-ins for a few days. Your weekly summary is written on this device.',
          textAlign: TextAlign.center),
      ]),
    ),
  );
}

class _InsightsBody extends StatelessWidget {
  final WeeklyInsights insights;
  const _InsightsBody({required this.insights});

  @override
  Widget build(BuildContext context) {
    final i = insights;
    return LayoutBuilder(builder: (context, c) {
      final wide = c.maxWidth >= 900;
      final hero = _HeroSummary(insights: i);
      final metrics = _MetricsGrid(insights: i, columns: wide || c.maxWidth >= 600 ? 4 : 2);
      final words = _WeekInWords(lines: i.summary);
      final trend = InsightCard(
        title: 'Pain and sleep',
        subtitle: 'Last 14 days',
        child: PainSleepChart(days: i.days),
      );
      final scatter = _SleepPainCard.orNull(i);
      final impact = InsightCard(
        title: 'What helps, what hurts',
        subtitle: 'Pain on days with each activity versus your recovery trend',
        child: ActivityImpactList(impacts: i.activityImpacts),
      );
      const gap = SizedBox(height: 16, width: 16);

      final content = wide
          ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              hero, gap, metrics, gap,
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(flex: 5, child: Column(children: [words, gap, impact])),
                gap,
                Expanded(flex: 6, child: Column(children: [trend, gap, if (scatter != null) scatter])),
              ]),
            ])
          : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              hero, gap, metrics, gap, words, gap, trend, gap,
              if (scatter != null) ...[scatter, gap],
              impact,
            ]);
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        child: Center(child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kContentMaxWidth),
          child: content,
        )),
      );
    });
  }
}

class _HeroSummary extends StatelessWidget {
  final WeeklyInsights insights;
  const _HeroSummary({required this.insights});

  @override
  Widget build(BuildContext context) {
    final p = insights.pain;
    final first = insights.days[7].day, last = insights.days.last.day;
    final range = '${DateFormat.MMMd().format(first)} – ${DateFormat.MMMd().format(last)}';
    final String headline;
    final IconData icon;
    if (p.change == null || p.lastWeek == null || p.lastWeek == 0) {
      headline = p.thisWeek == null ? 'Your week so far' : 'Pain averaged ${p.thisWeek!.toStringAsFixed(1)}';
      icon = Icons.insights_rounded;
    } else {
      final pct = (p.change!.abs() / p.lastWeek! * 100).round();
      if (p.change! <= -0.3) {
        headline = 'Pain down $pct% this week';
        icon = Icons.trending_down_rounded;
      } else if (p.change! >= 0.3) {
        headline = 'Pain up $pct% this week';
        icon = Icons.trending_up_rounded;
      } else {
        headline = 'Pain held steady this week';
        icon = Icons.trending_flat_rounded;
      }
    }
    final onHero = Colors.white.withValues(alpha: 0.85);
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 22),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(range.toUpperCase(), overflow: TextOverflow.ellipsis,
            style: TextStyle(color: onHero, fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1.1))),
          const SizedBox(width: 8),
          Flexible(child: Pill(label: 'On-device', icon: Icons.lock_rounded,
            background: Colors.white.withValues(alpha: 0.16), foreground: Colors.white)),
        ]),
        const SizedBox(height: 14),
        Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(child: Text(headline, style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: Colors.white, fontWeight: FontWeight.w800))),
        ]),
        const SizedBox(height: 12),
        Text(insights.summary.first, style: TextStyle(color: onHero, height: 1.4)),
      ]),
    );
  }
}

class _MetricsGrid extends StatelessWidget {
  final WeeklyInsights insights;
  final int columns;
  const _MetricsGrid({required this.insights, required this.columns});

  @override
  Widget build(BuildContext context) {
    String f(double? v) => v == null ? '–' : v.toStringAsFixed(1);
    final i = insights;
    final tiles = [
      MetricTile(label: 'Avg pain', value: f(i.pain.thisWeek), unit: '/10',
        icon: Icons.healing_rounded, color: AppColors.pain, softColor: AppColors.painSoft,
        footer: DeltaChip(change: i.pain.change, lowerIsBetter: true)),
      MetricTile(label: 'Avg sleep', value: f(i.sleep.thisWeek), unit: 'h',
        icon: Icons.bedtime_rounded, color: AppColors.sleep, softColor: AppColors.sleepSoft,
        footer: DeltaChip(change: i.sleep.change, unit: 'h')),
      MetricTile(label: 'Avg mood', value: f(i.mood.thisWeek), unit: '/10',
        icon: Icons.sentiment_satisfied_alt_rounded, color: AppColors.mood, softColor: AppColors.moodSoft,
        footer: DeltaChip(change: i.mood.change)),
      MetricTile(label: 'Check-ins', value: '${i.checkInsDone}', unit: '/${i.checkInsPossible}',
        icon: Icons.task_alt_rounded, color: AppColors.good, softColor: AppColors.goodSoft,
        footer: ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: i.checkInsDone / i.checkInsPossible, minHeight: 8,
            backgroundColor: AppColors.neutralSoft, color: AppColors.good),
        )),
    ];
    return LayoutBuilder(builder: (context, c) {
      const spacing = 12.0;
      final w = (c.maxWidth - spacing * (columns - 1)) / columns;
      return Wrap(spacing: spacing, runSpacing: spacing, children: [
        for (final t in tiles) ConstrainedBox(
          constraints: BoxConstraints(minWidth: w, maxWidth: w, minHeight: 148),
          child: t),
      ]);
    });
  }
}

class _WeekInWords extends StatelessWidget {
  final List<String> lines;
  const _WeekInWords({required this.lines});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return InsightCard(
      title: 'Your week in words',
      subtitle: 'Written from your entries',
      trailing: const Icon(Icons.auto_awesome_rounded, color: AppColors.sleep),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        for (final l in lines.skip(1)) Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              margin: const EdgeInsets.only(top: 7, right: 12),
              width: 6, height: 6,
              decoration: const BoxDecoration(color: AppColors.sleep, shape: BoxShape.circle),
            ),
            Expanded(child: Text(l, style: t.bodyMedium?.copyWith(height: 1.45))),
          ]),
        ),
        const Divider(height: 20, color: AppColors.outline),
        Row(children: [
          Icon(Icons.shield_outlined, size: 14, color: muted),
          const SizedBox(width: 6),
          Expanded(child: Text(
            'Generated on this device. Nothing is sent to an AI service. Patterns, not medical advice.',
            style: t.bodySmall?.copyWith(color: muted))),
        ]),
      ]),
    );
  }
}

class _SleepPainCard extends StatelessWidget {
  final WeeklyInsights insights;
  const _SleepPainCard({required this.insights});

  static Widget? orNull(WeeklyInsights i) => i.sleepPainPoints.length >= 3 ? _SleepPainCard(insights: i) : null;

  @override
  Widget build(BuildContext context) {
    final r = insights.sleepPainCorrelation;
    final strength = r == null ? 'not enough data' : '${correlationStrength(r)} link';
    final good = r != null && r <= -0.15;
    return InsightCard(
      title: 'Sleep vs pain',
      subtitle: '${insights.sleepPainPairs} days with both logged',
      trailing: r == null ? null : Pill(
        label: 'r = ${r.toStringAsFixed(2)} · $strength',
        background: good ? AppColors.sleepSoft : AppColors.neutralSoft,
        foreground: good ? AppColors.sleep : AppColors.neutralText,
      ),
      child: SleepPainScatter(points: insights.sleepPainPoints),
    );
  }
}
