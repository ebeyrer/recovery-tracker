// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/core/theme.dart';

void main() {
  final theme = buildTheme();

  test('app bar title keeps the M3 titleLarge size', () {
    expect(theme.appBarTheme.titleTextStyle?.fontSize, 22);
  });

  test('navigation bar labels carry the M3 labelMedium size in every state', () {
    final style = theme.navigationBarTheme.labelTextStyle!;
    expect(style.resolve({})?.fontSize, 12);
    expect(style.resolve({WidgetState.selected})?.fontSize, 12);
    expect(style.resolve({WidgetState.selected})?.fontWeight, FontWeight.w700);
  });

  test('tab bar labels carry the M3 titleSmall size', () {
    expect(theme.tabBarTheme.labelStyle?.fontSize, 14);
    expect(theme.tabBarTheme.unselectedLabelStyle?.fontSize, 14);
  });
}
