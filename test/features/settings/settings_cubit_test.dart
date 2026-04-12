import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/features/settings/settings_cubit.dart';
import 'package:recovery_tracker/features/settings/settings_state.dart';
import 'package:recovery_tracker/models/user_profile.dart';
import 'package:recovery_tracker/repositories/auth_repository.dart';
import 'package:recovery_tracker/repositories/notifications_repository.dart';
import 'package:recovery_tracker/repositories/user_repository.dart';

class _MockUsers extends Mock implements UserRepository {}
class _MockAuth extends Mock implements AuthRepository {}
class _MockNotif extends Mock implements NotificationsRepository {}

void main() {
  late _MockUsers users; late _MockAuth auth; late _MockNotif notif;
  setUp(() {
    users = _MockUsers(); auth = _MockAuth(); notif = _MockNotif();
    when(() => notif.requestPermission()).thenAnswer((_) async => true);
    when(() => notif.cancelAll()).thenAnswer((_) async {});
    when(() => notif.scheduleDailyCheckIns(
      amTime: any(named: 'amTime'), pmTime: any(named: 'pmTime'), timezone: any(named: 'timezone'),
    )).thenAnswer((_) async {});
  });

  UserProfile sample() => UserProfile(
    uid: 'u1', displayName: 'Evan', injuryStartDate: DateTime(2026,4,1),
    timezone: 'America/Chicago', amCheckinTime: '08:00', pmCheckinTime: '21:00',
    notificationsEnabled: true, createdAt: DateTime(2026,4,11),
  );

  blocTest<SettingsCubit, SettingsState>(
    'updateAmTime patches profile and reschedules notifications',
    build: () {
      when(() => users.updateProfile('u1', any())).thenAnswer((_) async => const Ok(null));
      return SettingsCubit(profile: sample(), users: users, auth: auth, notifications: notif);
    },
    act: (c) async { await c.updateAmTime('07:30'); },
    verify: (_) {
      verify(() => users.updateProfile('u1', {'amCheckinTime': '07:30'})).called(1);
      verify(() => notif.scheduleDailyCheckIns(amTime: '07:30', pmTime: '21:00', timezone: 'America/Chicago')).called(1);
    },
  );

  blocTest<SettingsCubit, SettingsState>(
    'toggleNotifications off cancels and patches',
    build: () {
      when(() => users.updateProfile('u1', any())).thenAnswer((_) async => const Ok(null));
      return SettingsCubit(profile: sample(), users: users, auth: auth, notifications: notif);
    },
    act: (c) async { await c.toggleNotifications(false); },
    verify: (_) {
      verify(() => notif.cancelAll()).called(1);
      verify(() => users.updateProfile('u1', {'notificationsEnabled': false})).called(1);
    },
  );

  blocTest<SettingsCubit, SettingsState>(
    'signOut delegates to auth',
    build: () {
      when(() => auth.signOut()).thenAnswer((_) async {});
      return SettingsCubit(profile: sample(), users: users, auth: auth, notifications: notif);
    },
    act: (c) async { await c.signOut(); },
    verify: (_) {
      verify(() => auth.signOut()).called(1);
    },
  );
}
