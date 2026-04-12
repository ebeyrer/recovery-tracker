import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
          bottom: const TabBar(tabs: [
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
                onSelected: (r) => context.read<TrendsBloc>().add(TrendsChangeRange(r)),
                itemBuilder: (_) => const [
                  PopupMenuItem(value: TrendsRange.last14, child: Text('Last 14 days')),
                  PopupMenuItem(value: TrendsRange.last30, child: Text('Last 30 days')),
                  PopupMenuItem(value: TrendsRange.last90, child: Text('Last 90 days')),
                ],
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Center(child: Text('${cur.days}d')),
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
              SingleChildScrollView(padding: const EdgeInsets.all(16),
                child: PainTrendChart(entries: state.pain, days: state.range.days)),
              SingleChildScrollView(padding: const EdgeInsets.all(16),
                child: SymptomHeatmap(logs: state.symptoms, days: state.range.days)),
              SingleChildScrollView(padding: const EdgeInsets.all(16),
                child: SleepMoodChart(checkIns: state.checkIns, days: state.range.days)),
              SingleChildScrollView(padding: const EdgeInsets.all(16),
                child: TriggersChart(activities: state.activities)),
            ]),
          },
        ),
      ),
    );
  }
}
