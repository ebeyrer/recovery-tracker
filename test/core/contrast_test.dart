// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/core/theme.dart';

double contrast(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  return ((la > lb ? la : lb) + 0.05) / ((la > lb ? lb : la) + 0.05);
}

// WCAG 2.1 AA: 4.5:1 for normal text, 3:1 for icons and chart marks.
void main() {
  const white = Colors.white;
  final text = <String, (Color, Color)>{
    'good chip text': (AppColors.good, AppColors.goodSoft),
    'bad chip text': (AppColors.bad, AppColors.badSoft),
    'neutral chip text': (AppColors.neutralText, AppColors.neutralSoft),
    'sleep pill text': (AppColors.sleep, AppColors.sleepSoft),
    '"less pain" label': (AppColors.good, white),
    '"more pain" label': (AppColors.bad, white),
    'hero text': (white, const Color(0xFF364FC7)),
  };
  final graphics = <String, (Color, Color)>{
    'pain icon': (AppColors.pain, AppColors.painSoft),
    'mood icon': (AppColors.mood, AppColors.moodSoft),
    'sleep icon': (AppColors.sleep, AppColors.sleepSoft),
    'good icon': (AppColors.good, AppColors.goodSoft),
    'pain line': (AppColors.pain, white),
    'mood line': (AppColors.mood, white),
    'sleep line': (AppColors.sleep, white),
  };
  for (final e in text.entries) {
    test('${e.key} is at least 4.5:1', () {
      expect(contrast(e.value.$1, e.value.$2), greaterThanOrEqualTo(4.5));
    });
  }
  for (final e in graphics.entries) {
    test('${e.key} is at least 3:1', () {
      expect(contrast(e.value.$1, e.value.$2), greaterThanOrEqualTo(3.0));
    });
  }
}
