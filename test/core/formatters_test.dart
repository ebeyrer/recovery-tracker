import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/core/formatters.dart';
import 'package:recovery_tracker/models/enums.dart';

void main() {
  test('dayOfRecovery counts days from injury inclusive', () {
    final injury = DateTime(2026, 4, 1);
    expect(dayOfRecovery(injury, now: DateTime(2026, 4, 1)), 1);
    expect(dayOfRecovery(injury, now: DateTime(2026, 4, 11)), 11);
  });

  test('localDateString formats as YYYY-MM-DD', () {
    expect(localDateString(DateTime(2026, 4, 5)), '2026-04-05');
  });

  test('painLocationLabel maps enum to display string', () {
    expect(painLocationLabel(PainLocation.shoulderLeft), 'Left shoulder');
    expect(painLocationLabel(PainLocation.upperBack), 'Upper back');
  });

  test('symptomLabel maps enum to display string', () {
    expect(symptomLabel(SymptomName.brainFog), 'Brain fog');
    expect(symptomLabel(SymptomName.lightSensitivity), 'Light sensitivity');
  });
}
