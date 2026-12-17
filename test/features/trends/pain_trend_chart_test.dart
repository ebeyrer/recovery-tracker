// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/features/trends/widgets/pain_trend_chart.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/pain_entry.dart';

void main() {
  testWidgets('renders empty state when no entries', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: PainTrendChart(entries: [], days: 14))));
    expect(find.text('No pain entries yet'), findsOneWidget);
  });

  testWidgets('renders chart when entries present', (tester) async {
    final entries = [
      PainEntry(timestamp: DateTime.now().subtract(const Duration(days: 3)),
        score: 6, locations: const [PainLocation.neck], quality: PainQuality.dull),
      PainEntry(timestamp: DateTime.now().subtract(const Duration(days: 1)),
        score: 4, locations: const [PainLocation.neck], quality: PainQuality.dull),
    ];
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: PainTrendChart(entries: entries, days: 14))));
    expect(find.text('No pain entries yet'), findsNothing);
  });
}
