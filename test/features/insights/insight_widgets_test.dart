// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/core/theme.dart';
import 'package:recovery_tracker/features/insights/weekly_insights.dart';
import 'package:recovery_tracker/features/insights/widgets/insight_widgets.dart';
import 'package:recovery_tracker/models/enums.dart';

ActivityImpact _impact(ActivityType type, double diff) => ActivityImpact(
      type: type, daysWith: 5, painWith: 4, painWithout: 4, painDifference: diff,
      helpedCount: 0, worsenedCount: 0,
    );

void main() {
  test('formatImpact signs non-zero values and keeps zero neutral', () {
    expect(formatImpact(0.6), '+0.6');
    expect(formatImpact(-0.2), '−0.2');
    expect(formatImpact(0), '0.0');
    expect(formatImpact(-0.0), '0.0');
    expect(formatImpact(-0.04), '0.0'); // would round to "−0.0"
    expect(formatImpact(0.04), '0.0');
  });

  testWidgets('a zero difference renders as neutral 0.0, not green −0.0', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: buildTheme(),
      home: Scaffold(body: ActivityImpactList(impacts: [
        _impact(ActivityType.screenTime, 0.6),
        _impact(ActivityType.driving, 0),
        _impact(ActivityType.reading, -0.3),
      ])),
    ));
    expect(find.text('−0.0'), findsNothing);
    final zero = tester.widget<Text>(find.text('0.0'));
    final context = tester.element(find.text('0.0'));
    expect(zero.style?.color, Theme.of(context).colorScheme.onSurfaceVariant);
    expect(tester.widget<Text>(find.text('+0.6')).style?.color, AppColors.bad);
    expect(tester.widget<Text>(find.text('−0.3')).style?.color, AppColors.good);
  });
}
