import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
  const TodayScreen({
    super.key,
    required this.onStartCheckin,
    required this.onLogPain,
    required this.onLogSymptoms,
    required this.onLogActivity,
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
    final greet = _greeting(DateTime.now().hour);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('$greet, ${state.profile.displayName}', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text('Day ${state.dayOfRecovery} of recovery',
            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        const SizedBox(height: 16),
        HeroCheckinCard(
          period: state.heroPeriod,
          onStart: () { if (state.heroPeriod != null) parent.onStartCheckin(state.heroPeriod!); },
        ),
        const SizedBox(height: 12),
        QuickLogButtons(
          onPain: parent.onLogPain,
          onSymptoms: parent.onLogSymptoms,
          onActivity: parent.onLogActivity,
        ),
      ],
    );
  }

  String _greeting(int h) {
    if (h < 12) return 'Good morning';
    if (h < 18) return 'Good afternoon';
    return 'Good evening';
  }
}
