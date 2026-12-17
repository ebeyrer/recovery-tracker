// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'auth_bloc.dart';
import 'auth_event.dart';
import 'setup_cubit.dart';
import 'setup_state.dart';

class SetupScreen extends StatelessWidget {
  const SetupScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocListener<SetupCubit, SetupState>(
      listenWhen: (a, b) => !a.done && b.done,
      listener: (context, state) {
        context.read<AuthBloc>().add(SetupCompleted(context.read<SetupCubit>().uid));
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Set up')),
        body: BlocBuilder<SetupCubit, SetupState>(
          builder: (context, state) {
            final cubit = context.read<SetupCubit>();
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: 'Your name'),
                  onChanged: cubit.setDisplayName,
                ),
                const SizedBox(height: 16),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Injury date'),
                  subtitle: Text(state.injuryDate == null ? 'Tap to set'
                                : DateFormat.yMMMMd().format(state.injuryDate!)),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final d = await showDatePicker(
                      context: context, initialDate: DateTime.now(),
                      firstDate: DateTime(2024), lastDate: DateTime.now(),
                    );
                    if (d != null) cubit.setInjuryDate(d);
                  },
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Morning check-in time'),
                  subtitle: Text(state.amCheckinTime),
                  trailing: const Icon(Icons.access_time),
                  onTap: () async {
                    final t = await showTimePicker(
                      context: context,
                      initialTime: const TimeOfDay(hour: 8, minute: 0),
                    );
                    if (t != null) cubit.setAmTime('${t.hour.toString().padLeft(2,'0')}:${t.minute.toString().padLeft(2,'0')}');
                  },
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Evening check-in time'),
                  subtitle: Text(state.pmCheckinTime),
                  trailing: const Icon(Icons.access_time),
                  onTap: () async {
                    final t = await showTimePicker(
                      context: context,
                      initialTime: const TimeOfDay(hour: 21, minute: 0),
                    );
                    if (t != null) cubit.setPmTime('${t.hour.toString().padLeft(2,'0')}:${t.minute.toString().padLeft(2,'0')}');
                  },
                ),
                const SizedBox(height: 24),
                if (state.errorMessage != null) Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(state.errorMessage!, style: const TextStyle(color: Colors.red)),
                ),
                FilledButton(
                  onPressed: state.canSubmit ? cubit.submit : null,
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
                  child: state.submitting
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Get started'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
