// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/core/theme.dart';
import 'package:recovery_tracker/features/insights/insights_cubit.dart';
import 'package:recovery_tracker/features/insights/insights_screen.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';

import '../../screenshots/demo_data.dart';

class _MockEntries extends Mock implements EntriesRepository {}

void main() {
  setUpAll(() => registerFallbackValue(DateTime(2026)));

  Future<void> pumpWith(WidgetTester tester, DemoData demo, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final entries = _MockEntries();
    when(() => entries.listPainSince(any(), any())).thenAnswer((_) async => Ok(demo.pain));
    when(() => entries.listSymptomsSince(any(), any())).thenAnswer((_) async => Ok(demo.symptoms));
    when(() => entries.listCheckInsSince(any(), any())).thenAnswer((_) async => Ok(demo.checkIns));
    when(() => entries.listActivitiesSince(any(), any())).thenAnswer((_) async => Ok(demo.activities));
    await tester.pumpWidget(MaterialApp(
      theme: buildTheme(),
      home: BlocProvider(
        create: (_) => InsightsCubit(uid: 'demo', entries: entries, clock: () => demo.now),
        child: const InsightsScreen(),
      ),
    ));
    await tester.pumpAndSettle();
  }

  for (final size in const [Size(390, 844), Size(1440, 900)]) {
    testWidgets('renders weekly insights at ${size.width.toInt()}px', (tester) async {
      await pumpWith(tester, DemoData(now: DateTime(2026, 12, 15, 9)), size);
      expect(find.text('Your week in words'), findsOneWidget);
      expect(find.textContaining('this week'), findsWidgets);
      expect(find.text('Avg pain'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('shows the empty state when there is too little data', (tester) async {
    final demo = DemoData(now: DateTime(2026, 12, 15, 9), days: 2);
    await pumpWith(tester, demo, const Size(390, 844));
    expect(find.text('Insights unlock after 3 days of logging'), findsOneWidget);
  });
}
