import 'package:intl/intl.dart';

import '../models/enums.dart';
import 'constants.dart';
import 'dates.dart';

/// Day 1 is the injury date. [injuryStartDate] is an instant (the date picker's
/// local midnight, read back from Firestore as UTC), so it is converted to the
/// local calendar day before counting.
int dayOfRecovery(DateTime injuryStartDate, {DateTime? now}) {
  final today = now ?? DateTime.now();
  return daysBetween(dateOnly(injuryStartDate), today) + 1;
}

String localDateString(DateTime dt) => DateFormat('yyyy-MM-dd').format(dt);

String painLocationLabel(PainLocation v) => painLocationLabels[v]!;
String painQualityLabel(PainQuality v) => painQualityLabels[v]!;
String symptomLabel(SymptomName v) => symptomLabels[v]!;
String activityTypeLabel(ActivityType v) => activityTypeLabels[v]!;
