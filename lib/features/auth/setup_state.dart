import 'package:equatable/equatable.dart';

class SetupState extends Equatable {
  final String displayName;
  final DateTime? injuryDate;
  final String timezone;
  final String amCheckinTime;
  final String pmCheckinTime;
  final bool submitting;
  final bool done;
  final String? errorMessage;

  const SetupState({
    this.displayName = '',
    this.injuryDate,
    this.timezone = 'UTC',
    this.amCheckinTime = '08:00',
    this.pmCheckinTime = '21:00',
    this.submitting = false,
    this.done = false,
    this.errorMessage,
  });

  bool get canSubmit => displayName.trim().isNotEmpty && injuryDate != null && !submitting;

  SetupState copyWith({
    String? displayName, DateTime? injuryDate, String? timezone,
    String? amCheckinTime, String? pmCheckinTime, bool? submitting, bool? done, String? errorMessage,
  }) => SetupState(
    displayName: displayName ?? this.displayName,
    injuryDate: injuryDate ?? this.injuryDate,
    timezone: timezone ?? this.timezone,
    amCheckinTime: amCheckinTime ?? this.amCheckinTime,
    pmCheckinTime: pmCheckinTime ?? this.pmCheckinTime,
    submitting: submitting ?? this.submitting,
    done: done ?? this.done,
    errorMessage: errorMessage,
  );

  @override List<Object?> get props =>
    [displayName, injuryDate, timezone, amCheckinTime, pmCheckinTime, submitting, done, errorMessage];
}
