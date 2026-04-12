import 'package:equatable/equatable.dart';
import '../../models/enums.dart';

class LogActivityState extends Equatable {
  final ActivityType? type;
  final int? durationMinutes;
  final EffectOnSymptoms? effect;
  final String notes;
  final bool submitting;
  final bool done;
  final String? errorMessage;

  const LogActivityState({
    this.type, this.durationMinutes, this.effect, this.notes = '',
    this.submitting = false, this.done = false, this.errorMessage,
  });

  bool get canSubmit => type != null && effect != null && !submitting;

  LogActivityState copyWith({
    ActivityType? type, int? durationMinutes, EffectOnSymptoms? effect, String? notes,
    bool? submitting, bool? done, String? errorMessage,
  }) => LogActivityState(
    type: type ?? this.type,
    durationMinutes: durationMinutes ?? this.durationMinutes,
    effect: effect ?? this.effect,
    notes: notes ?? this.notes,
    submitting: submitting ?? this.submitting,
    done: done ?? this.done,
    errorMessage: errorMessage,
  );

  @override List<Object?> get props => [type, durationMinutes, effect, notes, submitting, done, errorMessage];
}
