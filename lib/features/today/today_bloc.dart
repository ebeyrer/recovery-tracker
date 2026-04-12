import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/formatters.dart';
import '../../core/result.dart';
import '../../models/enums.dart';
import '../../repositories/entries_repository.dart';
import '../../repositories/user_repository.dart';
import 'today_event.dart';
import 'today_state.dart';

typedef Clock = DateTime Function();

class TodayBloc extends Bloc<TodayEvent, TodayState> {
  TodayBloc({
    required this.uid, required UserRepository users, required EntriesRepository entries,
    Clock? clock,
  }) : _users = users, _entries = entries, _clock = clock ?? DateTime.now,
       super(const TodayLoading()) {
    on<TodayRefresh>(_onRefresh);
  }
  final String uid;
  final UserRepository _users;
  final EntriesRepository _entries;
  final Clock _clock;

  Future<void> _onRefresh(TodayRefresh e, Emitter<TodayState> emit) async {
    emit(const TodayLoading());
    final pres = await _users.getProfile(uid);
    final profile = pres.valueOrNull;
    if (profile == null) { emit(const TodayError('Profile not found')); return; }

    final now = _clock();
    final dateLocal = localDateString(now);
    final am = await _entries.getCheckIn(uid, dateLocal, CheckInPeriod.am);
    final pm = await _entries.getCheckIn(uid, dateLocal, CheckInPeriod.pm);
    final amDone = am.valueOrNull != null;
    final pmDone = pm.valueOrNull != null;

    CheckInPeriod? hero;
    final pmHour = int.parse(profile.pmCheckinTime.split(':')[0]);
    if (!amDone && now.hour < pmHour) hero = CheckInPeriod.am;
    else if (!pmDone) hero = CheckInPeriod.pm;

    emit(TodayLoaded(
      profile: profile,
      dayOfRecovery: dayOfRecovery(profile.injuryStartDate, now: now),
      amDone: amDone, pmDone: pmDone, heroPeriod: hero,
    ));
  }
}
