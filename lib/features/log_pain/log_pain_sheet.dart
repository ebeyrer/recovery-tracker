// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants.dart';
import '../../models/enums.dart';
import '../../widgets/section_header.dart';
import '../../widgets/severity_slider.dart';
import 'log_pain_cubit.dart';
import 'log_pain_state.dart';

class LogPainSheet extends StatelessWidget {
  const LogPainSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocListener<LogPainCubit, LogPainState>(
      listenWhen: (a, b) => !a.done && b.done,
      listener: (context, _) => Navigator.of(context).pop(),
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: BlocBuilder<LogPainCubit, LogPainState>(
          builder: (context, state) {
            final cubit = context.read<LogPainCubit>();
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Center(child: Container(width: 36, height: 4, color: Colors.black26)),
                const SizedBox(height: 12),
                Text('Log pain', style: Theme.of(context).textTheme.titleLarge),
                const SectionHeader('Score'),
                SeveritySlider(value: state.score, onChanged: cubit.setScore,
                  lowLabel: 'None', highLabel: 'Worst', semanticLabel: 'Pain score'),
                const SectionHeader('Where'),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final v in PainLocation.values)
                    FilterChip(
                      label: Text(painLocationLabels[v]!),
                      selected: state.locations.contains(v),
                      onSelected: (_) => cubit.toggleLocation(v),
                    ),
                ]),
                const SectionHeader('Quality'),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final q in PainQuality.values)
                    ChoiceChip(
                      label: Text(painQualityLabels[q]!),
                      selected: state.quality == q,
                      onSelected: (_) => cubit.setQuality(q),
                    ),
                ]),
                const SectionHeader('Triggers (optional)'),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final t in ActivityType.values)
                    FilterChip(
                      label: Text(activityTypeLabels[t]!),
                      selected: state.triggers.contains(t),
                      onSelected: (_) => cubit.toggleTrigger(t),
                    ),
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
                  child: Text(state.errorMessage!, style: const TextStyle(color: Colors.red)),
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
