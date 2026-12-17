// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../widgets/section_header.dart';
import '../../widgets/severity_slider.dart';
import 'check_in_cubit.dart';
import 'check_in_state.dart';

class AmCheckinSheet extends StatelessWidget {
  const AmCheckinSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckInCubit, CheckInState>(
      listenWhen: (a, b) => !a.done && b.done,
      listener: (context, _) => Navigator.of(context).pop(),
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: BlocBuilder<CheckInCubit, CheckInState>(
          builder: (context, state) {
            final cubit = context.read<CheckInCubit>();
            final hours = state.sleepHours ?? 7.0;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Center(child: Container(width: 36, height: 4, color: Colors.black26)),
                const SizedBox(height: 12),
                Text('Morning check-in', style: Theme.of(context).textTheme.titleLarge),
                const SectionHeader('Hours of sleep'),
                Row(children: [
                  IconButton(onPressed: () => cubit.setSleepHours((hours - 0.5).clamp(0, 14)),
                    icon: const Icon(Icons.remove)),
                  Expanded(child: Center(child: Text(hours.toStringAsFixed(1),
                    style: Theme.of(context).textTheme.headlineSmall))),
                  IconButton(onPressed: () => cubit.setSleepHours((hours + 0.5).clamp(0, 14)),
                    icon: const Icon(Icons.add)),
                ]),
                const SectionHeader('Sleep quality'),
                SeveritySlider(value: state.sleepQuality ?? 5, onChanged: cubit.setSleepQuality,
                  lowLabel: 'Awful', highLabel: 'Great', semanticLabel: 'Sleep quality'),
                const SectionHeader('Overall, how do you feel?'),
                SeveritySlider(value: state.overallFeel, onChanged: cubit.setOverall,
                  lowLabel: 'Terrible', highLabel: 'Amazing', semanticLabel: 'How you feel overall'),
                const SectionHeader('Mood'),
                SeveritySlider(value: state.mood, onChanged: cubit.setMood,
                  lowLabel: '😞', highLabel: '😄', semanticLabel: 'Mood',
                  lowSemanticLabel: 'very low', highSemanticLabel: 'very good'),
                const SectionHeader('Notes (optional)'),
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
