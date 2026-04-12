import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/result.dart';
import '../../repositories/entries_repository.dart';
import 'trends_event.dart';
import 'trends_state.dart';

class TrendsBloc extends Bloc<TrendsEvent, TrendsState> {
  TrendsBloc({required this.uid, required EntriesRepository entries})
      : _entries = entries, super(const TrendsLoading()) {
    on<TrendsLoad>(_onLoad);
    on<TrendsChangeRange>((e, emit) => add(TrendsLoad(e.range)));
  }
  final String uid;
  final EntriesRepository _entries;

  Future<void> _onLoad(TrendsLoad e, Emitter<TrendsState> emit) async {
    emit(const TrendsLoading());
    final since = DateTime.now().subtract(Duration(days: e.range.days)).toUtc();
    final pain = await _entries.listPainSince(uid, since);
    final sym = await _entries.listSymptomsSince(uid, since);
    final ci = await _entries.listCheckInsSince(uid, since);
    final act = await _entries.listActivitiesSince(uid, since);
    final firstFailure = [pain, sym, ci, act].firstWhere((r) => r is Err, orElse: () => const Ok(<int>[]));
    if (firstFailure is Err) { emit(TrendsError(firstFailure.failureOrNull!.message)); return; }
    emit(TrendsLoaded(
      range: e.range,
      pain: pain.valueOrNull!,
      symptoms: sym.valueOrNull!,
      checkIns: ci.valueOrNull!,
      activities: act.valueOrNull!,
    ));
  }
}
