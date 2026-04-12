import 'package:equatable/equatable.dart';
import '../../models/enums.dart';

class LogSymptomsState extends Equatable {
  final Map<SymptomName, int> severities;
  final String notes;
  final bool submitting;
  final bool done;
  final String? errorMessage;

  const LogSymptomsState({
    this.severities = const {},
    this.notes = '',
    this.submitting = false,
    this.done = false,
    this.errorMessage,
  });

  bool get canSubmit => severities.isNotEmpty && !submitting;

  LogSymptomsState copyWith({
    Map<SymptomName, int>? severities, String? notes,
    bool? submitting, bool? done, String? errorMessage,
  }) => LogSymptomsState(
    severities: severities ?? this.severities,
    notes: notes ?? this.notes,
    submitting: submitting ?? this.submitting,
    done: done ?? this.done,
    errorMessage: errorMessage,
  );

  @override List<Object?> get props => [severities, notes, submitting, done, errorMessage];
}
