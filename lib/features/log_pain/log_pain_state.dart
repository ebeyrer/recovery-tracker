import 'package:equatable/equatable.dart';
import '../../models/enums.dart';

class LogPainState extends Equatable {
  final int score;
  final Set<PainLocation> locations;
  final PainQuality? quality;
  final Set<ActivityType> triggers;
  final String notes;
  final bool submitting;
  final bool done;
  final String? errorMessage;

  const LogPainState({
    this.score = 5,
    this.locations = const {},
    this.quality,
    this.triggers = const {},
    this.notes = '',
    this.submitting = false,
    this.done = false,
    this.errorMessage,
  });

  bool get canSubmit => locations.isNotEmpty && quality != null && !submitting;

  LogPainState copyWith({
    int? score, Set<PainLocation>? locations, PainQuality? quality,
    Set<ActivityType>? triggers, String? notes,
    bool? submitting, bool? done, String? errorMessage,
  }) => LogPainState(
    score: score ?? this.score,
    locations: locations ?? this.locations,
    quality: quality ?? this.quality,
    triggers: triggers ?? this.triggers,
    notes: notes ?? this.notes,
    submitting: submitting ?? this.submitting,
    done: done ?? this.done,
    errorMessage: errorMessage,
  );

  @override List<Object?> get props => [score, locations, quality, triggers, notes, submitting, done, errorMessage];
}
