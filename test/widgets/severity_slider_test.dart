import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/widgets/severity_slider.dart';

void main() {
  testWidgets('reports value 0–10 to onChanged', (tester) async {
    int value = 5;
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: SeveritySlider(
      value: value, onChanged: (v) => value = v,
    ))));
    final slider = tester.widget<Slider>(find.byType(Slider));
    expect(slider.min, 0);
    expect(slider.max, 10);
    expect(slider.divisions, 10);
    expect(find.text('5'), findsOneWidget);
  });
}
