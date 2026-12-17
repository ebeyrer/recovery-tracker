// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'settings_cubit.dart';
import 'settings_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          final cubit = context.read<SettingsCubit>();
          final p = state.profile;
          return ListView(
            children: [
              ListTile(
                title: const Text('Name'),
                subtitle: Text(p.displayName),
                trailing: const Icon(Icons.edit),
                onTap: () async {
                  final controller = TextEditingController(text: p.displayName);
                  final v = await showDialog<String>(context: context, builder: (_) => AlertDialog(
                    title: const Text('Your name'),
                    content: TextField(controller: controller),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                      TextButton(onPressed: () => Navigator.pop(context, controller.text), child: const Text('Save')),
                    ],
                  ));
                  if (v != null && v.isNotEmpty) await cubit.updateDisplayName(v);
                },
              ),
              ListTile(
                title: const Text('Injury date'),
                subtitle: Text(DateFormat.yMMMMd().format(p.injuryStartDate.toLocal())),
                onTap: () async {
                  final d = await showDatePicker(context: context,
                    initialDate: p.injuryStartDate, firstDate: DateTime(2024), lastDate: DateTime.now());
                  if (d != null) await cubit.updateInjuryDate(d);
                },
              ),
              ListTile(
                title: const Text('Morning check-in time'),
                subtitle: Text(p.amCheckinTime),
                onTap: () async {
                  final parts = p.amCheckinTime.split(':');
                  final t = await showTimePicker(context: context,
                    initialTime: TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1])));
                  if (t != null) {
                    await cubit.updateAmTime('${t.hour.toString().padLeft(2,'0')}:${t.minute.toString().padLeft(2,'0')}');
                  }
                },
              ),
              ListTile(
                title: const Text('Evening check-in time'),
                subtitle: Text(p.pmCheckinTime),
                onTap: () async {
                  final parts = p.pmCheckinTime.split(':');
                  final t = await showTimePicker(context: context,
                    initialTime: TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1])));
                  if (t != null) {
                    await cubit.updatePmTime('${t.hour.toString().padLeft(2,'0')}:${t.minute.toString().padLeft(2,'0')}');
                  }
                },
              ),
              SwitchListTile(
                title: const Text('Notifications'),
                value: p.notificationsEnabled,
                onChanged: cubit.toggleNotifications,
              ),
              const Divider(),
              ListTile(
                title: const Text('Sign out'),
                leading: const Icon(Icons.logout),
                onTap: cubit.signOut,
              ),
              ListTile(
                title: const Text('Delete all my data', style: TextStyle(color: Colors.red)),
                leading: const Icon(Icons.delete_forever, color: Colors.red),
                onTap: () async {
                  final ok = await showDialog<bool>(context: context, builder: (_) => AlertDialog(
                    title: const Text('Delete all data?'),
                    content: const Text('This permanently removes every entry, log, check-in and your profile. Cannot be undone.'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
                      TextButton(onPressed: () => Navigator.pop(context, true),
                        child: const Text('Delete', style: TextStyle(color: Colors.red))),
                    ],
                  ));
                  if (ok == true) await cubit.deleteAllData();
                },
              ),
              if (state.errorMessage != null) Padding(
                padding: const EdgeInsets.all(16),
                child: Text(state.errorMessage!, style: const TextStyle(color: Colors.red)),
              ),
            ],
          );
        },
      ),
    );
  }
}
