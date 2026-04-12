import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/enums.dart';
import '../../models/pain_entry.dart';
import '../../repositories/entries_repository.dart';
import 'log_pain_state.dart';

class LogPainCubit extends Cubit<LogPainState> {
  LogPainCubit({required this.uid, required EntriesRepository entries})
      : _entries = entries, super(const LogPainState());
  final String uid;
  final EntriesRepository _entries;

  void setScore(int v) => emit(state.copyWith(score: v));
  void toggleLocation(PainLocation l) {
    final next = {...state.locations};
    next.contains(l) ? next.remove(l) : next.add(l);
    emit(state.copyWith(locations: next));
  }
  void setQuality(PainQuality q) => emit(state.copyWith(quality: q));
  void toggleTrigger(ActivityType t) {
    final next = {...state.triggers};
    next.contains(t) ? next.remove(t) : next.add(t);
    emit(state.copyWith(triggers: next));
  }
  void setNotes(String s) => emit(state.copyWith(notes: s));

  Future<void> submit() async {
    if (!state.canSubmit) return;
    emit(state.copyWith(submitting: true, errorMessage: null));
    final entry = PainEntry(
      timestamp: DateTime.now().toUtc(),
      score: state.score,
      locations: state.locations.toList(),
      quality: state.quality!,
      triggers: state.triggers.isEmpty ? null : state.triggers.toList(),
      notes: state.notes.trim().isEmpty ? null : state.notes.trim(),
    );
    final res = await _entries.addPain(uid, entry);
    if (res.isOk) {
      emit(state.copyWith(submitting: false, done: true));
    } else {
      emit(state.copyWith(submitting: false, errorMessage: res.failureOrNull!.message));
    }
  }
}
