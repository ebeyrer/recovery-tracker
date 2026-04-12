import 'package:equatable/equatable.dart';

import '../../models/activity_entry.dart';
import '../../models/check_in.dart';
import '../../models/pain_entry.dart';
import '../../models/symptom_log.dart';
import 'trends_event.dart';

sealed class TrendsState extends Equatable {
  const TrendsState();
  @override List<Object?> get props => const [];
}
class TrendsLoading extends TrendsState { const TrendsLoading(); }
class TrendsError extends TrendsState {
  final String message;
  const TrendsError(this.message);
  @override List<Object?> get props => [message];
}
class TrendsLoaded extends TrendsState {
  final TrendsRange range;
  final List<PainEntry> pain;
  final List<SymptomLog> symptoms;
  final List<CheckIn> checkIns;
  final List<ActivityEntry> activities;
  const TrendsLoaded({
    required this.range, required this.pain, required this.symptoms,
    required this.checkIns, required this.activities,
  });
  @override List<Object?> get props => [range, pain, symptoms, checkIns, activities];
}
