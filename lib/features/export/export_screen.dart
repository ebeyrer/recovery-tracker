// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';

import '../../repositories/pdf_repository.dart';
import 'export_cubit.dart';
import 'export_state.dart';

class ExportScreen extends StatelessWidget {
  const ExportScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Export PDF')),
      body: BlocConsumer<ExportCubit, ExportState>(
        listenWhen: (a, b) => a.bytes == null && b.bytes != null,
        listener: (context, state) => Printing.sharePdf(
          bytes: state.bytes!,
          filename: 'recovery-${DateFormat('yyyyMMdd').format(state.from)}-${DateFormat('yyyyMMdd').format(state.to)}.pdf',
        ),
        builder: (context, state) {
          final cubit = context.read<ExportCubit>();
          PdfSections withFlag({
            bool? summaryStats, bool? painLog, bool? symptomLog,
            bool? checkInTable, bool? activityLog,
          }) => PdfSections(
            summaryStats: summaryStats ?? state.sections.summaryStats,
            painLog: painLog ?? state.sections.painLog,
            symptomLog: symptomLog ?? state.sections.symptomLog,
            checkInTable: checkInTable ?? state.sections.checkInTable,
            activityLog: activityLog ?? state.sections.activityLog,
          );
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('From'),
                subtitle: Text(DateFormat.yMMMMd().format(state.from)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final d = await showDatePicker(context: context,
                    initialDate: state.from, firstDate: DateTime(2024), lastDate: DateTime.now());
                  if (d != null) cubit.setFrom(d);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('To'),
                subtitle: Text(DateFormat.yMMMMd().format(state.to)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final d = await showDatePicker(context: context,
                    initialDate: state.to, firstDate: DateTime(2024), lastDate: DateTime.now());
                  if (d != null) cubit.setTo(d);
                },
              ),
              const Divider(),
              const Padding(padding: EdgeInsets.symmetric(vertical: 8),
                child: Text('Include sections', style: TextStyle(fontWeight: FontWeight.bold))),
              CheckboxListTile(value: state.sections.summaryStats,
                title: const Text('Summary stats'),
                onChanged: (v) => cubit.setSections(withFlag(summaryStats: v ?? true))),
              CheckboxListTile(value: state.sections.checkInTable,
                title: const Text('Check-ins'),
                onChanged: (v) => cubit.setSections(withFlag(checkInTable: v ?? true))),
              CheckboxListTile(value: state.sections.painLog,
                title: const Text('Pain entries'),
                onChanged: (v) => cubit.setSections(withFlag(painLog: v ?? true))),
              CheckboxListTile(value: state.sections.symptomLog,
                title: const Text('Symptom logs'),
                onChanged: (v) => cubit.setSections(withFlag(symptomLog: v ?? true))),
              CheckboxListTile(value: state.sections.activityLog,
                title: const Text('Activities'),
                onChanged: (v) => cubit.setSections(withFlag(activityLog: v ?? true))),
              const SizedBox(height: 16),
              if (state.errorMessage != null) Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(state.errorMessage!, style: const TextStyle(color: Colors.red)),
              ),
              FilledButton(
                onPressed: state.generating ? null : cubit.generate,
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
                child: state.generating
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Generate PDF'),
              ),
            ],
          );
        },
      ),
    );
  }
}
