import 'package:intl/intl.dart';

import '../models/enums.dart';
import 'constants.dart';

int dayOfRecovery(DateTime injuryStartDate, {DateTime? now}) {
  final today = now ?? DateTime.now();
  final start = DateTime(injuryStartDate.year, injuryStartDate.month, injuryStartDate.day);
  final end = DateTime(today.year, today.month, today.day);
  return end.difference(start).inDays + 1;
}

String localDateString(DateTime dt) => DateFormat('yyyy-MM-dd').format(dt);

String painLocationLabel(PainLocation v) => painLocationLabels[v]!;
String painQualityLabel(PainQuality v) => painQualityLabels[v]!;
String symptomLabel(SymptomName v) => symptomLabels[v]!;
String activityTypeLabel(ActivityType v) => activityTypeLabels[v]!;
