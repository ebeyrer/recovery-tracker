import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/user_profile.dart';
import '../../repositories/notifications_repository.dart';
import '../../repositories/user_repository.dart';
import 'setup_state.dart';

class SetupCubit extends Cubit<SetupState> {
  SetupCubit({
    required UserRepository users,
    required this.uid,
    required NotificationsRepository notifications,
  })  : _users = users,
        _notif = notifications,
        super(SetupState(timezone: DateTime.now().timeZoneName));
  final UserRepository _users;
  final NotificationsRepository _notif;
  final String uid;

  void setDisplayName(String v) => emit(state.copyWith(displayName: v));
  void setInjuryDate(DateTime v) => emit(state.copyWith(injuryDate: v));
  void setTimezone(String v) => emit(state.copyWith(timezone: v));
  void setAmTime(String v) => emit(state.copyWith(amCheckinTime: v));
  void setPmTime(String v) => emit(state.copyWith(pmCheckinTime: v));

  Future<void> submit() async {
    if (!state.canSubmit) return;
    emit(state.copyWith(submitting: true, errorMessage: null));
    final profile = UserProfile(
      uid: uid,
      displayName: state.displayName.trim(),
      injuryStartDate: state.injuryDate!,
      timezone: state.timezone,
      amCheckinTime: state.amCheckinTime,
      pmCheckinTime: state.pmCheckinTime,
      notificationsEnabled: true,
      createdAt: DateTime.now().toUtc(),
    );
    final res = await _users.createProfile(profile);
    if (res.isOk) {
      // best-effort permission request — failure here is fine
      // ignore: unawaited_futures
      Future(() async {
        try { await _notif.requestPermission(); } catch (_) {}
      });
      emit(state.copyWith(submitting: false, done: true));
    } else {
      emit(state.copyWith(submitting: false, errorMessage: res.failureOrNull!.message));
    }
  }
}
