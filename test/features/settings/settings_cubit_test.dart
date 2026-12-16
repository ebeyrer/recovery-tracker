import 'package:bloc_test/bloc_test.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/failures.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/features/settings/settings_cubit.dart';
import 'package:recovery_tracker/features/settings/settings_state.dart';
import 'package:recovery_tracker/models/user_profile.dart';
import 'package:recovery_tracker/repositories/auth_repository.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';
import 'package:recovery_tracker/repositories/notifications_repository.dart';
import 'package:recovery_tracker/repositories/user_repository.dart';

class _MockUsers extends Mock implements UserRepository {}
class _MockAuth extends Mock implements AuthRepository {}
class _MockNotif extends Mock implements NotificationsRepository {}
class _MockEntries extends Mock implements EntriesRepository {}

void main() {
  late _MockUsers users; late _MockAuth auth; late _MockNotif notif; late _MockEntries entries;
  setUp(() {
    users = _MockUsers(); auth = _MockAuth(); notif = _MockNotif(); entries = _MockEntries();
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
      return SettingsCubit(profile: sample(), users: users, entries: entries, auth: auth, notifications: notif);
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
      return SettingsCubit(profile: sample(), users: users, entries: entries, auth: auth, notifications: notif);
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
      return SettingsCubit(profile: sample(), users: users, entries: entries, auth: auth, notifications: notif);
    },
    act: (c) async { await c.signOut(); },
    verify: (_) {
      verify(() => auth.signOut()).called(1);
    },
  );

  group('deleteAllData', () {
    // Health data lives in subcollections under users/{uid}. Deleting the
    // profile doc alone leaves all of it behind, so these tests seed every
    // collection and check that nothing for the user survives.
    late FakeFirebaseFirestore fs;

    Future<void> seedUser(String uid, {int painCount = 3}) async {
      await fs.collection('users').doc(uid).set({'displayName': uid});
      for (var i = 0; i < painCount; i++) {
        await fs.collection('users/$uid/painEntries').add({'score': i % 11});
      }
      await fs.collection('users/$uid/symptomLogs').add({'symptoms': {'headache': 3}});
      await fs.collection('users/$uid/checkIns').doc('2026-04-11-AM').set({'mood': 5});
      await fs.collection('users/$uid/checkIns').doc('2026-04-11-PM').set({'mood': 6});
      await fs.collection('users/$uid/activities').add({'activityType': 'walking'});
    }

    Future<int> countFor(String uid) async {
      var total = 0;
      for (final name in EntriesRepository.userSubcollections) {
        total += (await fs.collection('users/$uid/$name').get()).docs.length;
      }
      if ((await fs.collection('users').doc(uid).get()).exists) total++;
      return total;
    }

    setUp(() {
      fs = FakeFirebaseFirestore();
      when(() => auth.signOut()).thenAnswer((_) async {});
    });

    SettingsCubit realCubit() => SettingsCubit(
      profile: sample(),
      users: UserRepository(firestore: fs),
      entries: EntriesRepository(firestore: fs),
      auth: auth,
      notifications: notif,
    );

    test('removes the profile and every health entry, then signs out', () async {
      await seedUser('u1');
      await seedUser('other');
      expect(await countFor('u1'), greaterThan(1));

      final cubit = realCubit();
      await cubit.deleteAllData();

      for (final name in EntriesRepository.userSubcollections) {
        final left = await fs.collection('users/u1/$name').get();
        expect(left.docs, isEmpty, reason: '$name should be empty');
      }
      expect((await fs.collection('users').doc('u1').get()).exists, isFalse);
      expect(await countFor('u1'), 0);
      expect(cubit.state.errorMessage, isNull);
      expect(cubit.state.busy, isFalse);
      verify(() => notif.cancelAll()).called(1);
      verify(() => auth.signOut()).called(1);
    });

    test("does not touch another user's data", () async {
      await seedUser('u1');
      await seedUser('other');
      final before = await countFor('other');

      await realCubit().deleteAllData();

      expect(await countFor('other'), before);
    });

    test('pages through more entries than fit in one batch', () async {
      await seedUser('u1', painCount: EntriesRepository.maxBatchSize + 25);

      await realCubit().deleteAllData();

      expect((await fs.collection('users/u1/painEntries').get()).docs, isEmpty);
      expect(await countFor('u1'), 0);
    });
  });

  blocTest<SettingsCubit, SettingsState>(
    'deleteAllData keeps the profile and stays signed in if entries fail to delete',
    build: () {
      when(() => entries.deleteAllForUser('u1'))
          .thenAnswer((_) async => const Err(NetworkFailure('offline')));
      return SettingsCubit(profile: sample(), users: users, entries: entries, auth: auth, notifications: notif);
    },
    act: (c) async { await c.deleteAllData(); },
    expect: () => [
      isA<SettingsState>().having((s) => s.busy, 'busy', true),
      isA<SettingsState>()
          .having((s) => s.busy, 'busy', false)
          .having((s) => s.errorMessage, 'errorMessage', 'offline'),
    ],
    verify: (_) {
      verifyNever(() => users.deleteProfile(any()));
      verifyNever(() => auth.signOut());
    },
  );
}
