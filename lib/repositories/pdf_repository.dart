import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../core/constants.dart';
import '../core/formatters.dart';
import '../models/activity_entry.dart';
import '../models/check_in.dart';
import '../models/enums.dart';
import '../models/pain_entry.dart';
import '../models/symptom_log.dart';
import '../models/user_profile.dart';

class PdfSections {
  final bool summaryStats;
  final bool painLog;
  final bool symptomLog;
  final bool checkInTable;
  final bool activityLog;
  const PdfSections({
    this.summaryStats = true, this.painLog = true, this.symptomLog = true,
    this.checkInTable = true, this.activityLog = true,
  });
}

class PdfRepository {
  Future<Uint8List> build({
    required UserProfile profile,
    required DateTime from, required DateTime to,
    required List<PainEntry> pain,
    required List<SymptomLog> symptoms,
    required List<CheckIn> checkIns,
    required List<ActivityEntry> activities,
    required PdfSections sections,
  }) async {
    final doc = pw.Document();
    final dateFmt = DateFormat.yMMMMd();
    final timeFmt = DateFormat.Hm();
    final dayStart = dayOfRecovery(profile.injuryStartDate, now: from);
    final dayEnd = dayOfRecovery(profile.injuryStartDate, now: to);

    doc.addPage(pw.MultiPage(
      pageFormat: PdfPageFormat.letter,
      header: (ctx) => pw.Container(
        margin: const pw.EdgeInsets.only(bottom: 12),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Text('Recovery Tracker — ${profile.displayName}',
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
          pw.Text('${dateFmt.format(from)} – ${dateFmt.format(to)}  ·  Day $dayStart–$dayEnd',
            style: const pw.TextStyle(fontSize: 11, color: PdfColors.grey700)),
          pw.Divider(),
        ]),
      ),
      build: (ctx) => [
        if (sections.summaryStats) _summary(pain, symptoms, checkIns, activities),
        if (sections.checkInTable) _checkInTable(checkIns, dateFmt, timeFmt),
        if (sections.painLog) _painLog(pain, dateFmt, timeFmt),
        if (sections.symptomLog) _symptomLog(symptoms, dateFmt, timeFmt),
        if (sections.activityLog) _activityLog(activities, dateFmt, timeFmt),
      ],
    ));

    return doc.save();
  }

  pw.Widget _summary(List<PainEntry> pain, List<SymptomLog> sym, List<CheckIn> ci, List<ActivityEntry> act) {
    final avgPain = pain.isEmpty ? '—' : (pain.map((p) => p.score).reduce((a,b)=>a+b)/pain.length).toStringAsFixed(1);
    final symCount = sym.fold<int>(0, (acc, s) => acc + s.symptoms.length);
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 16),
      child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Text('Summary', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 4),
        pw.Text('Avg pain: $avgPain   ·   Pain entries: ${pain.length}   ·   Symptom logs: ${sym.length} ($symCount data points)   ·   Check-ins: ${ci.length}   ·   Activities: ${act.length}'),
      ]),
    );
  }

  pw.Widget _checkInTable(List<CheckIn> rows, DateFormat df, DateFormat tf) {
    if (rows.isEmpty) return _section('Check-ins', pw.Text('No check-ins.'));
    return _section('Check-ins', pw.TableHelper.fromTextArray(
      headers: ['Date', 'Period', 'Overall', 'Sleep h', 'Sleep q', 'Mood', 'Notes'],
      data: rows.map((c) => [
        c.dateLocal, c.period.wire,
        '${c.overallFeel}',
        c.sleepHours?.toString() ?? '',
        c.sleepQuality?.toString() ?? '',
        '${c.mood}',
        c.notes ?? '',
      ]).toList(),
      cellStyle: const pw.TextStyle(fontSize: 9),
      headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
    ));
  }

  pw.Widget _painLog(List<PainEntry> rows, DateFormat df, DateFormat tf) {
    if (rows.isEmpty) return _section('Pain entries', pw.Text('No pain entries.'));
    return _section('Pain entries', pw.TableHelper.fromTextArray(
      headers: ['When', 'Score', 'Where', 'Quality', 'Notes', 'Corrects?'],
      data: rows.map((p) => [
        '${df.format(p.timestamp.toLocal())} ${tf.format(p.timestamp.toLocal())}',
        '${p.score}',
        p.locations.map((l) => painLocationLabels[l]).join(', '),
        painQualityLabels[p.quality] ?? p.quality.wire,
        p.notes ?? '',
        p.correctsEntryId ?? '',
      ]).toList(),
      cellStyle: const pw.TextStyle(fontSize: 9),
      headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
    ));
  }

  pw.Widget _symptomLog(List<SymptomLog> rows, DateFormat df, DateFormat tf) {
    if (rows.isEmpty) return _section('Symptom logs', pw.Text('No symptom logs.'));
    return _section('Symptom logs', pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        for (final s in rows) pw.Container(
          margin: const pw.EdgeInsets.only(bottom: 4),
          child: pw.Text(
            '${df.format(s.timestamp.toLocal())} ${tf.format(s.timestamp.toLocal())} — ' +
            s.symptoms.entries.map((e) => '${symptomLabels[e.key]}: ${e.value}').join(', ') +
            (s.notes != null ? ' — ${s.notes}' : ''),
            style: const pw.TextStyle(fontSize: 9),
          ),
        ),
      ],
    ));
  }

  pw.Widget _activityLog(List<ActivityEntry> rows, DateFormat df, DateFormat tf) {
    if (rows.isEmpty) return _section('Activities', pw.Text('No activities.'));
    return _section('Activities', pw.TableHelper.fromTextArray(
      headers: ['When', 'Type', 'Duration (min)', 'Effect', 'Notes'],
      data: rows.map((a) => [
        '${df.format(a.timestamp.toLocal())} ${tf.format(a.timestamp.toLocal())}',
        activityTypeLabels[a.activityType] ?? a.activityType.wire,
        a.durationMinutes?.toString() ?? '',
        a.effectOnSymptoms.wire,
        a.notes ?? '',
      ]).toList(),
      cellStyle: const pw.TextStyle(fontSize: 9),
      headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
    ));
  }

  pw.Widget _section(String title, pw.Widget body) => pw.Container(
    margin: const pw.EdgeInsets.only(bottom: 16),
    child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
      pw.Text(title, style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 6),
      body,
    ]),
  );
}
