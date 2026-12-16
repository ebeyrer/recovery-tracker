import 'dart:ui' show SemanticsAction;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/widgets/severity_slider.dart';

Widget _host(SeveritySlider slider) => MaterialApp(home: Scaffold(body: slider));

void main() {
  testWidgets('reports value 0–10 to onChanged', (tester) async {
    int value = 5;
    await tester.pumpWidget(_host(SeveritySlider(
      value: value, onChanged: (v) => value = v,
    )));
    final slider = tester.widget<Slider>(find.byType(Slider));
    expect(slider.min, 0);
    expect(slider.max, 10);
    expect(slider.divisions, 10);
    expect(find.text('5'), findsOneWidget);
  });

  testWidgets('screen readers hear what is measured and "N out of 10"', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_host(SeveritySlider(
      value: 4, onChanged: (_) {},
      lowLabel: 'None', highLabel: 'Worst', semanticLabel: 'Pain score',
    )));

    final data = tester.getSemantics(find.byType(Slider)).getSemanticsData();
    expect(data.label, 'Pain score. 0 is None, 10 is Worst');
    expect(data.value, '4 out of 10');
    expect(data.value, isNot(contains('%')));
    expect(data.flagsCollection.isSlider, isTrue);
    expect(data.hasAction(SemanticsAction.increase), isTrue);
    expect(data.hasAction(SemanticsAction.decrease), isTrue);
    handle.dispose();
  });

  testWidgets('visual end labels and value are not read a second time', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_host(SeveritySlider(
      value: 4, onChanged: (_) {},
      lowLabel: 'None', highLabel: 'Worst', semanticLabel: 'Pain score',
    )));
    expect(find.bySemanticsLabel('None'), findsNothing);
    expect(find.bySemanticsLabel('Worst'), findsNothing);
    expect(find.bySemanticsLabel('4'), findsNothing);
    handle.dispose();
  });

  testWidgets('spoken end names can replace emoji labels', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_host(SeveritySlider(
      value: 7, onChanged: (_) {},
      lowLabel: '😞', highLabel: '😄', semanticLabel: 'Mood',
      lowSemanticLabel: 'very low', highSemanticLabel: 'very good',
    )));
    final data = tester.getSemantics(find.byType(Slider)).getSemanticsData();
    expect(data.label, 'Mood. 0 is very low, 10 is very good');
    expect(data.value, '7 out of 10');
    handle.dispose();
  });

  test('spokenLabel without end labels is just what is measured', () {
    final s = SeveritySlider(value: 0, onChanged: (_) {}, semanticLabel: 'Sleep quality');
    expect(s.spokenLabel, 'Sleep quality');
  });

  test('describeValue rounds to a whole number', () {
    expect(SeveritySlider.describeValue(3.0), '3 out of 10');
    expect(SeveritySlider.describeValue(10), '10 out of 10');
  });
}
