import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/enums.dart';
import '../../models/symptom_log.dart';
import '../../repositories/entries_repository.dart';
import 'log_symptoms_state.dart';

class LogSymptomsCubit extends Cubit<LogSymptomsState> {
  LogSymptomsCubit({required this.uid, required EntriesRepository entries})
      : _entries = entries, super(const LogSymptomsState());
  final String uid;
  final EntriesRepository _entries;

  void setSeverity(SymptomName s, int v) {
    final next = {...state.severities};
    if (v <= 0) { next.remove(s); } else { next[s] = v; }
    emit(state.copyWith(severities: next));
  }
  void setNotes(String s) => emit(state.copyWith(notes: s));

  Future<void> submit() async {
    if (!state.canSubmit) return;
    emit(state.copyWith(submitting: true, errorMessage: null));
    final log = SymptomLog(
      timestamp: DateTime.now().toUtc(),
      symptoms: state.severities,
      notes: state.notes.trim().isEmpty ? null : state.notes.trim(),
    );
    final res = await _entries.addSymptomLog(uid, log);
    if (res.isOk) {
      emit(state.copyWith(submitting: false, done: true));
    } else {
      emit(state.copyWith(submitting: false, errorMessage: res.failureOrNull!.message));
    }
  }
}
