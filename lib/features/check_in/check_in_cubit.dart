import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/failures.dart';
import '../../core/formatters.dart';
import '../../core/result.dart';
import '../../models/check_in.dart';
import '../../models/enums.dart';
import '../../repositories/entries_repository.dart';
import 'check_in_state.dart';

typedef Clock = DateTime Function();

class CheckInCubit extends Cubit<CheckInState> {
  CheckInCubit({
    required this.uid, required EntriesRepository entries,
    required CheckInPeriod period, Clock? clock,
  }) : _entries = entries, _clock = clock ?? DateTime.now,
       super(CheckInState(period: period));
  final String uid;
  final EntriesRepository _entries;
  final Clock _clock;

  void setSleepHours(double v) => emit(state.copyWith(sleepHours: v));
  void setSleepQuality(int v) => emit(state.copyWith(sleepQuality: v));
  void setOverall(int v) => emit(state.copyWith(overallFeel: v));
  void setMood(int v) => emit(state.copyWith(mood: v));
  void setNotes(String s) => emit(state.copyWith(notes: s));

  Future<void> submit() async {
    if (state.submitting) return;
    emit(state.copyWith(submitting: true, errorMessage: null));
    final now = _clock();
    final ci = CheckIn(
      timestamp: now.toUtc(),
      period: state.period,
      dateLocal: localDateString(now),
      overallFeel: state.overallFeel,
      mood: state.mood,
      sleepHours: state.period == CheckInPeriod.am ? state.sleepHours : null,
      sleepQuality: state.period == CheckInPeriod.am ? state.sleepQuality : null,
      notes: state.notes.trim().isEmpty ? null : state.notes.trim(),
    );
    final res = await _entries.addCheckIn(uid, ci);
    if (res.isOk) {
      emit(state.copyWith(submitting: false, done: true));
    } else {
      final f = res.failureOrNull!;
      final msg = f is PermissionDeniedFailure
        ? 'Already logged for this period'
        : f.message;
      emit(state.copyWith(submitting: false, errorMessage: msg));
    }
  }
}
