// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants.dart';
import '../../models/enums.dart';
import '../../widgets/section_header.dart';
import 'log_symptoms_cubit.dart';
import 'log_symptoms_state.dart';

class LogSymptomsSheet extends StatelessWidget {
  const LogSymptomsSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocListener<LogSymptomsCubit, LogSymptomsState>(
      listenWhen: (a, b) => !a.done && b.done,
      listener: (context, _) => Navigator.of(context).pop(),
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: BlocBuilder<LogSymptomsCubit, LogSymptomsState>(
          builder: (context, state) {
            final cubit = context.read<LogSymptomsCubit>();
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Center(child: Container(width: 36, height: 4, color: Colors.black26)),
                const SizedBox(height: 12),
                Text('Log symptoms', style: Theme.of(context).textTheme.titleLarge),
                Text('Tap to enable, slide to set severity (0–10).',
                  style: Theme.of(context).textTheme.bodySmall),
                const SectionHeader('Symptoms'),
                ...SymptomName.values.map((s) {
                  final v = state.severities[s] ?? 0;
                  final on = v > 0;
                  return Card(
                    color: on ? Theme.of(context).colorScheme.primaryContainer : null,
                    margin: const EdgeInsets.only(bottom: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        Row(children: [
                          Expanded(child: Text(symptomLabels[s]!,
                            style: TextStyle(fontWeight: on ? FontWeight.bold : FontWeight.normal))),
                          Text(on ? '$v' : '—', style: const TextStyle(fontWeight: FontWeight.bold)),
                        ]),
                        Slider(value: v.toDouble(), min: 0, max: 10, divisions: 10,
                          onChanged: (newV) => cubit.setSeverity(s, newV.round())),
                      ]),
                    ),
                  );
                }),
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
