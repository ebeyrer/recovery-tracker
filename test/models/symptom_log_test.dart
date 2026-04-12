import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/symptom_log.dart';

void main() {
  test('round-trips through JSON with map of symptoms', () {
    final log = SymptomLog(
      id: 's1',
      timestamp: DateTime.utc(2026, 4, 11, 11),
      symptoms: const {SymptomName.headache: 4, SymptomName.lightSensitivity: 3},
      notes: 'right after meeting',
    );
    final json = log.toJson();
    expect(json['symptoms'], {'headache': 4, 'light_sensitivity': 3});
    final back = SymptomLog.fromJson(json).copyWith(id: 's1');
    expect(back, log);
  });

  test('empty symptoms map round-trips', () {
    final log = SymptomLog(id: 's2', timestamp: DateTime.utc(2026, 4, 11), symptoms: const {});
    expect(SymptomLog.fromJson(log.toJson()).copyWith(id: 's2'), log);
  });
}
