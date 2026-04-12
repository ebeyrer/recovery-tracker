import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/models/enums.dart';

void main() {
  group('PainLocation', () {
    test('serializes to wire string', () {
      expect(PainLocation.shoulderLeft.wire, 'shoulder_left');
      expect(PainLocation.values.length, 6);
    });
    test('parses from wire string', () {
      expect(PainLocation.fromWire('neck'), PainLocation.neck);
      expect(() => PainLocation.fromWire('garbage'), throwsArgumentError);
    });
  });
  group('SymptomName', () {
    test('has 11 SCAT symptoms', () {
      expect(SymptomName.values.length, 11);
      expect(SymptomName.brainFog.wire, 'brain_fog');
    });
  });
  group('CheckInPeriod', () {
    test('wire is uppercase', () {
      expect(CheckInPeriod.am.wire, 'AM');
      expect(CheckInPeriod.pm.wire, 'PM');
    });
  });
  group('EffectOnSymptoms', () {
    test('three values', () {
      expect(EffectOnSymptoms.values.length, 3);
      expect(EffectOnSymptoms.worsened.wire, 'worsened');
    });
  });
}
