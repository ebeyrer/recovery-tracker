// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme.dart';

import 'trends_bloc.dart';
import 'trends_event.dart';
import 'trends_state.dart';
import 'widgets/pain_trend_chart.dart';
import 'widgets/sleep_mood_chart.dart';
import 'widgets/symptom_heatmap.dart';
import 'widgets/triggers_chart.dart';

class TrendsScreen extends StatefulWidget {
  const TrendsScreen({super.key});
  @override
  State<TrendsScreen> createState() => _TrendsScreenState();
}

class _TrendsScreenState extends State<TrendsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TrendsBloc>().add(const TrendsLoad(TrendsRange.last30));
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Trends'),
          bottom: const TabBar(isScrollable: true, tabAlignment: TabAlignment.start, tabs: [
            Tab(text: 'Pain'),
            Tab(text: 'Symptoms'),
            Tab(text: 'Sleep+Mood'),
            Tab(text: 'Triggers'),
          ]),
          actions: [
            BlocBuilder<TrendsBloc, TrendsState>(builder: (context, state) {
              final cur = state is TrendsLoaded ? state.range : TrendsRange.last30;
              return PopupMenuButton<TrendsRange>(
                initialValue: cur,
                tooltip: 'Change date range',
                onSelected: (r) => context.read<TrendsBloc>().add(TrendsChangeRange(r)),
                itemBuilder: (_) => const [
                  PopupMenuItem(value: TrendsRange.last14, child: Text('Last 14 days')),
                  PopupMenuItem(value: TrendsRange.last30, child: Text('Last 30 days')),
                  PopupMenuItem(value: TrendsRange.last90, child: Text('Last 90 days')),
                ],
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Center(child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: AppColors.outline),
                    ),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.date_range_rounded, size: 16),
                      const SizedBox(width: 6),
                      Text('Last ${cur.days} days', style: const TextStyle(fontWeight: FontWeight.w600)),
                      const Icon(Icons.expand_more_rounded, size: 18),
                    ]),
                  )),
                ),
              );
            }),
          ],
        ),
        body: BlocBuilder<TrendsBloc, TrendsState>(
          builder: (context, state) => switch (state) {
            TrendsLoading() => const Center(child: CircularProgressIndicator()),
            TrendsError(message: final m) => Center(child: Text(m)),
            TrendsLoaded() => TabBarView(children: [
              _TrendPanel(title: 'Daily average pain', subtitle: 'Scale 0–10, lower is better',
                child: PainTrendChart(entries: state.pain, days: state.range.days)),
              _TrendPanel(title: 'Symptom heatmap', subtitle: 'Worst severity per day',
                child: SymptomHeatmap(logs: state.symptoms, days: state.range.days)),
              _TrendPanel(title: 'Sleep quality and mood', subtitle: 'From your check-ins',
                child: SleepMoodChart(checkIns: state.checkIns, days: state.range.days)),
              _TrendPanel(title: 'Triggers', subtitle: 'Activities you marked as making things worse',
                child: TriggersChart(activities: state.activities)),
            ]),
          },
        ),
      ),
    );
  }
}

class _TrendPanel extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;
  const _TrendPanel({required this.title, required this.subtitle, required this.child});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: kContentMaxWidth),
        child: Card(child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(title, style: t.titleMedium),
            const SizedBox(height: 2),
            Text(subtitle, style: t.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
            const SizedBox(height: 20),
            child,
          ]),
        )),
      )),
    );
  }
}
