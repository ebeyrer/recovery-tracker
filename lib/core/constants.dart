import '../models/enums.dart';

const Map<PainLocation, String> painLocationLabels = {
  PainLocation.neck: 'Neck',
  PainLocation.shoulderLeft: 'Left shoulder',
  PainLocation.shoulderRight: 'Right shoulder',
  PainLocation.upperBack: 'Upper back',
  PainLocation.head: 'Head',
  PainLocation.other: 'Other',
};

const Map<PainQuality, String> painQualityLabels = {
  PainQuality.sharp: 'Sharp',
  PainQuality.dull: 'Dull',
  PainQuality.throbbing: 'Throbbing',
  PainQuality.tight: 'Tight',
  PainQuality.burning: 'Burning',
  PainQuality.other: 'Other',
};

const Map<SymptomName, String> symptomLabels = {
  SymptomName.headache: 'Headache',
  SymptomName.dizziness: 'Dizziness',
  SymptomName.nausea: 'Nausea',
  SymptomName.lightSensitivity: 'Light sensitivity',
  SymptomName.soundSensitivity: 'Sound sensitivity',
  SymptomName.brainFog: 'Brain fog',
  SymptomName.memoryIssues: 'Memory issues',
  SymptomName.irritability: 'Irritability',
  SymptomName.fatigue: 'Fatigue',
  SymptomName.sleepDisturbance: 'Sleep disturbance',
  SymptomName.blurredVision: 'Blurred vision',
};

const Map<ActivityType, String> activityTypeLabels = {
  ActivityType.screenTime: 'Screen time',
  ActivityType.driving: 'Driving',
  ActivityType.reading: 'Reading',
  ActivityType.exercise: 'Exercise',
  ActivityType.walking: 'Walking',
  ActivityType.social: 'Social / conversation',
  ActivityType.sleep: 'Sleep',
  ActivityType.ptExercises: 'PT exercises',
  ActivityType.other: 'Other',
};

const String defaultAmTime = '08:00';
const String defaultPmTime = '21:00';
