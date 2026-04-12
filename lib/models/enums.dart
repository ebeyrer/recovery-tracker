enum PainLocation {
  neck('neck'),
  shoulderLeft('shoulder_left'),
  shoulderRight('shoulder_right'),
  upperBack('upper_back'),
  head('head'),
  other('other');

  final String wire;
  const PainLocation(this.wire);

  static PainLocation fromWire(String w) =>
      values.firstWhere((v) => v.wire == w, orElse: () => throw ArgumentError('Unknown PainLocation: $w'));
}

enum PainQuality {
  sharp('sharp'),
  dull('dull'),
  throbbing('throbbing'),
  tight('tight'),
  burning('burning'),
  other('other');

  final String wire;
  const PainQuality(this.wire);

  static PainQuality fromWire(String w) =>
      values.firstWhere((v) => v.wire == w, orElse: () => throw ArgumentError('Unknown PainQuality: $w'));
}

enum SymptomName {
  headache('headache'),
  dizziness('dizziness'),
  nausea('nausea'),
  lightSensitivity('light_sensitivity'),
  soundSensitivity('sound_sensitivity'),
  brainFog('brain_fog'),
  memoryIssues('memory_issues'),
  irritability('irritability'),
  fatigue('fatigue'),
  sleepDisturbance('sleep_disturbance'),
  blurredVision('blurred_vision');

  final String wire;
  const SymptomName(this.wire);

  static SymptomName fromWire(String w) =>
      values.firstWhere((v) => v.wire == w, orElse: () => throw ArgumentError('Unknown SymptomName: $w'));
}

enum ActivityType {
  screenTime('screen_time'),
  driving('driving'),
  reading('reading'),
  exercise('exercise'),
  walking('walking'),
  social('social'),
  sleep('sleep'),
  ptExercises('pt_exercises'),
  other('other');

  final String wire;
  const ActivityType(this.wire);

  static ActivityType fromWire(String w) =>
      values.firstWhere((v) => v.wire == w, orElse: () => throw ArgumentError('Unknown ActivityType: $w'));
}

enum CheckInPeriod {
  am('AM'),
  pm('PM');

  final String wire;
  const CheckInPeriod(this.wire);

  static CheckInPeriod fromWire(String w) =>
      values.firstWhere((v) => v.wire == w, orElse: () => throw ArgumentError('Unknown CheckInPeriod: $w'));
}

enum EffectOnSymptoms {
  helped('helped'),
  neutral('neutral'),
  worsened('worsened');

  final String wire;
  const EffectOnSymptoms(this.wire);

  static EffectOnSymptoms fromWire(String w) =>
      values.firstWhere((v) => v.wire == w, orElse: () => throw ArgumentError('Unknown EffectOnSymptoms: $w'));
}
