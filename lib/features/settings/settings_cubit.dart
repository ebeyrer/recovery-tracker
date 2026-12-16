import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/result.dart';
import '../../models/user_profile.dart';
import '../../repositories/auth_repository.dart';
import '../../repositories/entries_repository.dart';
import '../../repositories/notifications_repository.dart';
import '../../repositories/user_repository.dart';
import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit({
    required UserProfile profile,
    required UserRepository users,
    required EntriesRepository entries,
    required AuthRepository auth,
    required NotificationsRepository notifications,
  }) : _users = users, _entries = entries, _auth = auth, _notif = notifications,
       super(SettingsState(profile: profile));
  final UserRepository _users;
  final EntriesRepository _entries;
  final AuthRepository _auth;
  final NotificationsRepository _notif;

  Future<void> updateDisplayName(String name) async {
    await _patch({'displayName': name},
      (p) => p.copyWith(displayName: name));
  }

  Future<void> updateInjuryDate(DateTime d) async {
    await _patch({'injuryStartDate': Timestamp.fromDate(d)},
      (p) => p.copyWith(injuryStartDate: d));
  }

  Future<void> updateAmTime(String hhmm) async {
    await _patch({'amCheckinTime': hhmm}, (p) => p.copyWith(amCheckinTime: hhmm));
    if (state.profile.notificationsEnabled) await _reschedule();
  }

  Future<void> updatePmTime(String hhmm) async {
    await _patch({'pmCheckinTime': hhmm}, (p) => p.copyWith(pmCheckinTime: hhmm));
    if (state.profile.notificationsEnabled) await _reschedule();
  }

  Future<void> toggleNotifications(bool on) async {
    await _patch({'notificationsEnabled': on}, (p) => p.copyWith(notificationsEnabled: on));
    if (on) {
      await _notif.requestPermission();
      await _reschedule();
    } else {
      await _notif.cancelAll();
    }
  }

  Future<void> signOut() => _auth.signOut();

  /// Deletes the user's entries first, then the profile, so a failure part-way
  /// leaves the profile in place and the user can retry from Settings.
  Future<void> deleteAllData() async {
    emit(state.copyWith(busy: true, errorMessage: null));
    final uid = state.profile.uid;
    final entriesRes = await _entries.deleteAllForUser(uid);
    if (entriesRes is Err) {
      emit(state.copyWith(busy: false, errorMessage: entriesRes.failureOrNull!.message));
      return;
    }
    final res = await _users.deleteProfile(uid);
    if (res is Err) {
      emit(state.copyWith(busy: false, errorMessage: res.failureOrNull!.message));
      return;
    }
    await _notif.cancelAll();
    await _auth.signOut();
    emit(state.copyWith(busy: false));
  }

  Future<void> _patch(Map<String, dynamic> patch, UserProfile Function(UserProfile) onLocal) async {
    emit(state.copyWith(busy: true, errorMessage: null));
    final res = await _users.updateProfile(state.profile.uid, patch);
    if (res is Err) {
      emit(state.copyWith(busy: false, errorMessage: res.failureOrNull!.message));
      return;
    }
    emit(state.copyWith(busy: false, profile: onLocal(state.profile)));
  }

  Future<void> _reschedule() async {
    await _notif.scheduleDailyCheckIns(
      amTime: state.profile.amCheckinTime,
      pmTime: state.profile.pmCheckinTime,
      timezone: state.profile.timezone,
    );
  }
}
