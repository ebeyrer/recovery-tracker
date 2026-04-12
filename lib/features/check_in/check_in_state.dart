import 'package:equatable/equatable.dart';
import '../../models/enums.dart';

class CheckInState extends Equatable {
  final CheckInPeriod period;
  final double? sleepHours;
  final int? sleepQuality;
  final int overallFeel;
  final int mood;
  final String notes;
  final bool submitting;
  final bool done;
  final String? errorMessage;

  const CheckInState({
    required this.period,
    this.sleepHours, this.sleepQuality,
    this.overallFeel = 5, this.mood = 5,
    this.notes = '',
    this.submitting = false, this.done = false, this.errorMessage,
  });

  bool get canSubmit => !submitting;

  CheckInState copyWith({
    double? sleepHours, int? sleepQuality, int? overallFeel, int? mood, String? notes,
    bool? submitting, bool? done, String? errorMessage,
  }) => CheckInState(
    period: period,
    sleepHours: sleepHours ?? this.sleepHours,
    sleepQuality: sleepQuality ?? this.sleepQuality,
    overallFeel: overallFeel ?? this.overallFeel,
    mood: mood ?? this.mood,
    notes: notes ?? this.notes,
    submitting: submitting ?? this.submitting,
    done: done ?? this.done,
    errorMessage: errorMessage,
  );

  @override List<Object?> get props =>
    [period, sleepHours, sleepQuality, overallFeel, mood, notes, submitting, done, errorMessage];
}
