import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/activity_entry.dart';
import '../../models/enums.dart';
import '../../repositories/entries_repository.dart';
import 'log_activity_state.dart';

class LogActivityCubit extends Cubit<LogActivityState> {
  LogActivityCubit({required this.uid, required EntriesRepository entries})
      : _entries = entries, super(const LogActivityState());
  final String uid;
  final EntriesRepository _entries;

  void setType(ActivityType t) => emit(state.copyWith(type: t));
  void setDuration(int? minutes) => emit(state.copyWith(durationMinutes: minutes));
  void setEffect(EffectOnSymptoms e) => emit(state.copyWith(effect: e));
  void setNotes(String s) => emit(state.copyWith(notes: s));

  Future<void> submit() async {
    if (!state.canSubmit) return;
    emit(state.copyWith(submitting: true, errorMessage: null));
    final entry = ActivityEntry(
      timestamp: DateTime.now().toUtc(),
      activityType: state.type!,
      durationMinutes: state.durationMinutes,
      effectOnSymptoms: state.effect!,
      notes: state.notes.trim().isEmpty ? null : state.notes.trim(),
    );
    final res = await _entries.addActivity(uid, entry);
    if (res.isOk) {
      emit(state.copyWith(submitting: false, done: true));
    } else {
      emit(state.copyWith(submitting: false, errorMessage: res.failureOrNull!.message));
    }
  }
}
