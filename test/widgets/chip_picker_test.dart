// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/widgets/chip_picker.dart';

void main() {
  testWidgets('single-select toggles selection', (tester) async {
    String? selected;
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: SingleChipPicker<String>(
      values: const ['a','b','c'],
      labelOf: (v) => v.toUpperCase(),
      selected: null,
      onChanged: (v) => selected = v,
    ))));
    await tester.tap(find.text('B'));
    expect(selected, 'b');
  });

  testWidgets('multi-select renders chips', (tester) async {
    final selected = <String>{'a'};
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: MultiChipPicker<String>(
      values: const ['a','b','c'],
      labelOf: (v) => v,
      selected: selected,
      onChanged: (_) {},
      isSelected: (v) => v == 'a',
    ))));
    expect(find.text('a'), findsOneWidget);
    expect(find.text('b'), findsOneWidget);
  });
}
