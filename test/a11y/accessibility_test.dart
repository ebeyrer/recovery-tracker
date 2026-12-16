// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/core/theme.dart';
import 'package:recovery_tracker/features/insights/insights_cubit.dart';
import 'package:recovery_tracker/features/insights/insights_screen.dart';
import 'package:recovery_tracker/features/log_activity/log_activity_cubit.dart';
import 'package:recovery_tracker/features/log_activity/log_activity_sheet.dart';
import 'package:recovery_tracker/features/today/today_bloc.dart';
import 'package:recovery_tracker/features/today/today_screen.dart';
import 'package:recovery_tracker/features/trends/widgets/pain_trend_chart.dart';
import 'package:recovery_tracker/features/trends/widgets/sleep_mood_chart.dart';
import 'package:recovery_tracker/features/trends/widgets/symptom_heatmap.dart';
import 'package:recovery_tracker/features/trends/widgets/triggers_chart.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';
import 'package:recovery_tracker/repositories/user_repository.dart';

import '../screenshots/demo_data.dart';

class _MockEntries extends Mock implements EntriesRepository {}
class _MockUsers extends Mock implements UserRepository {}

final demo = DemoData(now: DateTime(2026, 12, 15, 9));

_MockEntries _entries() {
  final e = _MockEntries();
  when(() => e.listPainSince(any(), any())).thenAnswer((_) async => Ok(demo.pain));
  when(() => e.listSymptomsSince(any(), any())).thenAnswer((_) async => Ok(demo.symptoms));
  when(() => e.listCheckInsSince(any(), any())).thenAnswer((_) async => Ok(demo.checkIns));
  when(() => e.listActivitiesSince(any(), any())).thenAnswer((_) async => Ok(demo.activities));
  when(() => e.getCheckIn(any(), any(), any())).thenAnswer((_) async => const Ok(null));
  return e;
}

Widget _app(Widget home, {double textScale = 1}) => MaterialApp(
  theme: buildTheme(),
  builder: (context, child) => MediaQuery(
    data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
    child: child!,
  ),
  home: home,
);

Widget _today() {
  final users = _MockUsers();
  when(() => users.getProfile(any())).thenAnswer((_) async => Ok(demo.profile));
  return BlocProvider(
    create: (_) => TodayBloc(uid: 'demo', users: users, entries: _entries(), clock: () => demo.now),
    child: TodayScreen(
      onStartCheckin: (_) {}, onLogPain: () {}, onLogSymptoms: () {}, onLogActivity: () {},
      onOpenSettings: () {}, onOpenInsights: () {},
    ),
  );
}

Widget _insights() => BlocProvider(
  create: (_) => InsightsCubit(uid: 'demo', entries: _entries(), clock: () => demo.now),
  child: const InsightsScreen(),
);

Widget _logActivity() => Scaffold(body: BlocProvider(
  create: (_) => LogActivityCubit(uid: 'demo', entries: _entries()),
  child: const LogActivitySheet(),
));

// A Column, not a ListView, so every chart is built and checked.
Widget _trendCharts() => Scaffold(body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(children: [
  PainTrendChart(entries: demo.pain, days: 30),
  SleepMoodChart(checkIns: demo.checkIns, days: 30),
  SymptomHeatmap(logs: demo.symptoms, days: 30),
  TriggersChart(activities: demo.activities),
])));

final screens = <String, Widget Function()>{
  'Today': _today,
  'Insights': _insights,
  'Log activity': _logActivity,
  'Trend charts': _trendCharts,
};

Future<void> _pump(WidgetTester tester, Widget home, {Size size = const Size(390, 844), double textScale = 1}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(_app(home, textScale: textScale));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() {
    registerFallbackValue(DateTime(2026));
    registerFallbackValue(CheckInPeriod.am);
  });

  group('text at 200% does not overflow', () {
    for (final e in screens.entries) {
      for (final size in const [Size(390, 844), Size(320, 640)]) {
        testWidgets('${e.key} at ${size.width.toInt()}px', (tester) async {
          await _pump(tester, e.value(), size: size, textScale: 2);
          expect(tester.takeException(), isNull);
        });
      }
    }
  });

  group('tap targets and labels', () {
    for (final e in screens.entries) {
      testWidgets(e.key, (tester) async {
        final handle = tester.ensureSemantics();
        await _pump(tester, e.value());
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        handle.dispose();
      });
    }
  });

  group('text contrast', () {
    for (final name in ['Today', 'Insights', 'Log activity', 'Trend charts']) {
      testWidgets(name, (tester) async {
        final handle = tester.ensureSemantics();
        await _pump(tester, screens[name]!());
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        handle.dispose();
      });
    }
  });

  group('screen reader labels', () {
    testWidgets('Today: day count, check-in status and quick-log buttons', (tester) async {
      final handle = tester.ensureSemantics();
      await _pump(tester, _today());
      expect(find.bySemanticsLabel(RegExp(r'^Day \d+ of recovery$')), findsOneWidget);
      expect(find.bySemanticsLabel('AM check-in not done yet'), findsOneWidget);
      expect(find.bySemanticsLabel('PM check-in not done yet'), findsOneWidget);
      for (final l in ['Log pain', 'Log symptoms', 'Log activity']) {
        expect(find.bySemanticsLabel(l), findsOneWidget, reason: l);
      }
      expect(find.byTooltip('Settings'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('Log activity: duration buttons say what they do', (tester) async {
      final handle = tester.ensureSemantics();
      await _pump(tester, _logActivity());
      expect(find.byTooltip('Increase duration by 5 minutes'), findsOneWidget);
      expect(find.byTooltip('Decrease duration by 5 minutes'), findsOneWidget);
      expect(find.bySemanticsLabel('Duration not set'), findsOneWidget);
      await tester.tap(find.byTooltip('Increase duration by 5 minutes'));
      await tester.pump();
      expect(find.bySemanticsLabel('Duration 5 minutes'), findsOneWidget);
      await tester.tap(find.byTooltip('Decrease duration by 5 minutes'));
      await tester.pump();
      expect(find.bySemanticsLabel('Duration not set'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('Insights: charts and metric tiles have text alternatives', (tester) async {
      final handle = tester.ensureSemantics();
      await _pump(tester, _insights());
      expect(find.bySemanticsLabel(RegExp(r'^Chart of pain and sleep over the last 14 days')), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp(r'^Scatter plot of hours slept')), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp(r'points (above|below) your trend$|no difference from your trend$')),
        findsWidgets);
      expect(find.bySemanticsLabel(RegExp(r'Avg pain.*(from last week|No change from last week)', dotAll: true)),
        findsOneWidget);
      handle.dispose();
    });

    testWidgets('Trend charts have text alternatives', (tester) async {
      final handle = tester.ensureSemantics();
      await _pump(tester, _trendCharts());
      expect(find.bySemanticsLabel(RegExp(r'^Pain trend chart, last 30 days\. Logged on')), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp(r'^Sleep quality and mood chart')), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp(r'^Symptom heatmap, last 30 days\. \w')), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp(r'worsened symptoms \d+ times?$')), findsWidgets);
      // The heatmap keeps one readable node per day and stays scrollable.
      expect(find.bySemanticsLabel(RegExp(r'^Headache, \w+ \d+: (none|\d+ out of 10)$')), findsNWidgets(30));
      bool scrolls(SemanticsNode n) {
        final d = n.getSemanticsData();
        if (d.hasAction(SemanticsAction.scrollLeft) || d.hasAction(SemanticsAction.scrollRight)) return true;
        var found = false;
        n.visitChildren((c) { found = found || scrolls(c); return !found; });
        return found;
      }
      expect(scrolls(tester.getSemantics(find.byType(SymptomHeatmap))), isTrue,
        reason: 'the heatmap must stay horizontally scrollable for screen readers');
      handle.dispose();
    });
  });
}
