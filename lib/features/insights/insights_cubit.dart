import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/result.dart';
import '../../repositories/entries_repository.dart';
import 'insights_state.dart';
import 'weekly_insights.dart';

typedef InsightsClock = DateTime Function();

/// Loads the last four weeks of entries and turns them into weekly insights.
/// All analysis happens on-device in [computeWeeklyInsights].
class InsightsCubit extends Cubit<InsightsState> {
  InsightsCubit({required this.uid, required EntriesRepository entries, InsightsClock? clock})
      : _entries = entries, _clock = clock ?? DateTime.now, super(const InsightsLoading());

  static const windowDays = 28;
  final String uid;
  final EntriesRepository _entries;
  final InsightsClock _clock;

  Future<void> load() async {
    emit(const InsightsLoading());
    final now = _clock();
    final today = DateTime(now.year, now.month, now.day);
    final since = today.subtract(const Duration(days: windowDays - 1)).toUtc();
    final pain = await _entries.listPainSince(uid, since);
    final sym = await _entries.listSymptomsSince(uid, since);
    final ci = await _entries.listCheckInsSince(uid, since);
    final act = await _entries.listActivitiesSince(uid, since);
    final failure = [pain, sym, ci, act].firstWhere((r) => r is Err, orElse: () => const Ok(<int>[]));
    if (failure is Err) { emit(InsightsError(failure.failureOrNull!.message)); return; }
    emit(InsightsLoaded(computeWeeklyInsights(
      now: now,
      pain: pain.valueOrNull!,
      checkIns: ci.valueOrNull!,
      symptoms: sym.valueOrNull!,
      activities: act.valueOrNull!,
      correlationWindowDays: windowDays,
    )));
  }
}
