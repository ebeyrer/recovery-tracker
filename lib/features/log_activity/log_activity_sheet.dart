// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants.dart';
import '../../models/enums.dart';
import '../../widgets/section_header.dart';
import 'log_activity_cubit.dart';
import 'log_activity_state.dart';

class LogActivitySheet extends StatelessWidget {
  const LogActivitySheet({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocListener<LogActivityCubit, LogActivityState>(
      listenWhen: (a, b) => !a.done && b.done,
      listener: (context, _) => Navigator.of(context).pop(),
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: BlocBuilder<LogActivityCubit, LogActivityState>(
          builder: (context, state) {
            final cubit = context.read<LogActivityCubit>();
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Center(child: Container(width: 36, height: 4, color: Colors.black26)),
                const SizedBox(height: 12),
                Text('Log activity', style: Theme.of(context).textTheme.titleLarge),
                const SectionHeader('Activity'),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final t in ActivityType.values)
                    ChoiceChip(
                      label: Text(activityTypeLabels[t]!),
                      selected: state.type == t,
                      onSelected: (_) => cubit.setType(t),
                    ),
                ]),
                const SectionHeader('Duration (minutes, optional)'),
                Row(children: [
                  IconButton(
                    tooltip: 'Decrease duration by 5 minutes',
                    onPressed: () {
                    final cur = state.durationMinutes ?? 0;
                    cubit.setDuration(cur > 5 ? cur - 5 : null);
                  }, icon: const Icon(Icons.remove)),
                  Expanded(child: Center(child: Semantics(
                    liveRegion: true,
                    label: state.durationMinutes == null
                        ? 'Duration not set' : 'Duration ${state.durationMinutes} minutes',
                    excludeSemantics: true,
                    child: Text('${state.durationMinutes ?? '—'}'),
                  ))),
                  IconButton(
                    tooltip: 'Increase duration by 5 minutes',
                    onPressed: () {
                    final cur = state.durationMinutes ?? 0;
                    cubit.setDuration(cur + 5);
                  }, icon: const Icon(Icons.add)),
                ]),
                const SectionHeader('Effect on symptoms'),
                Row(children: [
                  for (final e in EffectOnSymptoms.values)
                    Expanded(child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: ChoiceChip(
                        label: SizedBox(width: double.infinity,
                          child: Center(child: Text(e.wire[0].toUpperCase() + e.wire.substring(1)))),
                        selected: state.effect == e,
                        onSelected: (_) => cubit.setEffect(e),
                      ),
                    )),
                ]),
                const SectionHeader('Notes'),
                TextField(
                  decoration: const InputDecoration(border: OutlineInputBorder()),
                  maxLines: 3,
                  onChanged: cubit.setNotes,
                ),
                const SizedBox(height: 16),
                if (state.errorMessage != null) Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(state.errorMessage!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                ),
                FilledButton(
                  onPressed: state.canSubmit ? cubit.submit : null,
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
                  child: state.submitting
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Save'),
                ),
                const SizedBox(height: 12),
              ]),
            );
          },
        ),
      ),
    );
  }
}
