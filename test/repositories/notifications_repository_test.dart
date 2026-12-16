import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/repositories/notifications_repository.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class _FakePort implements NotificationsPort {
  bool? requested;
  final Map<int, ScheduledNotification> scheduled = {};
  final Set<int> cancelled = {};
  @override Future<bool> requestPermission() async { requested = true; return true; }
  @override Future<void> schedule(ScheduledNotification n) async { scheduled[n.id] = n; }
  @override Future<void> cancel(int id) async { cancelled.add(id); scheduled.remove(id); }
  @override Future<List<int>> pendingIds() async => scheduled.keys.toList();
}

const _zone = 'America/Chicago';
const _days = NotificationsRepository.daysAhead;

void main() {
  late tz.Location chicago;
  late _FakePort port;

  setUpAll(() {
    tz_data.initializeTimeZones();
    chicago = tz.getLocation(_zone);
  });
  setUp(() => port = _FakePort());

  NotificationsRepository repoAt(int y, int mo, int d, int h, [int mi = 0]) =>
      NotificationsRepository(port: port, clock: () => tz.TZDateTime(chicago, y, mo, d, h, mi));

  tz.TZDateTime local(int id) => tz.TZDateTime.from(port.scheduled[id]!.localTime, chicago);

  Future<void> schedule(NotificationsRepository repo, {bool amDone = false, bool pmDone = false}) =>
      repo.scheduleDailyCheckIns(amTime: '08:00', pmTime: '21:00', timezone: _zone,
          amDoneToday: amDone, pmDoneToday: pmDone);

  test('before the AM time, schedules AM and PM for today and the next days', () async {
    await schedule(repoAt(2026, 6, 10, 6));
    expect(port.scheduled.length, 2 * _days);
    expect(local(NotificationsRepository.amIdFor(0)), tz.TZDateTime(chicago, 2026, 6, 10, 8));
    expect(local(NotificationsRepository.pmIdFor(0)), tz.TZDateTime(chicago, 2026, 6, 10, 21));
    expect(port.scheduled[NotificationsRepository.amIdFor(0)]!.title, contains('Morning'));
    expect(port.scheduled[NotificationsRepository.pmIdFor(0)]!.title, contains('Evening'));
    expect(port.scheduled[NotificationsRepository.amIdFor(0)]!.payload, 'AM');
    expect(port.scheduled[NotificationsRepository.pmIdFor(0)]!.payload, 'PM');
  });

  test("skips today's AM once its time has passed, keeps tomorrow's", () async {
    await schedule(repoAt(2026, 6, 10, 10));
    expect(port.scheduled.containsKey(NotificationsRepository.amIdFor(0)), isFalse);
    expect(local(NotificationsRepository.pmIdFor(0)), tz.TZDateTime(chicago, 2026, 6, 10, 21));
    expect(local(NotificationsRepository.amIdFor(1)), tz.TZDateTime(chicago, 2026, 6, 11, 8));
  });

  test('a finished AM check-in skips only today\'s AM reminder', () async {
    // Regression: this used to cancel the repeating AM reminder, which also
    // silenced every later morning until the app was opened again.
    await schedule(repoAt(2026, 6, 10, 7), amDone: true);
    expect(port.scheduled.containsKey(NotificationsRepository.amIdFor(0)), isFalse);
    expect(local(NotificationsRepository.pmIdFor(0)), tz.TZDateTime(chicago, 2026, 6, 10, 21));
    for (var i = 1; i < _days; i++) {
      expect(local(NotificationsRepository.amIdFor(i)), tz.TZDateTime(chicago, 2026, 6, 10 + i, 8));
    }
  });

  test('a finished PM check-in skips only today\'s PM reminder', () async {
    await schedule(repoAt(2026, 6, 10, 20), amDone: true, pmDone: true);
    expect(port.scheduled.containsKey(NotificationsRepository.pmIdFor(0)), isFalse);
    expect(local(NotificationsRepository.pmIdFor(1)), tz.TZDateTime(chicago, 2026, 6, 11, 21));
    expect(local(NotificationsRepository.amIdFor(1)), tz.TZDateTime(chicago, 2026, 6, 11, 8));
    expect(port.scheduled.length, 2 * (_days - 1));
  });

  test('rescheduling replaces the earlier schedule instead of adding to it', () async {
    final repo = repoAt(2026, 6, 10, 7);
    await schedule(repo);
    expect(port.scheduled.containsKey(NotificationsRepository.amIdFor(0)), isTrue);
    await schedule(repo, amDone: true);
    expect(port.scheduled.containsKey(NotificationsRepository.amIdFor(0)), isFalse);
    expect(port.scheduled.length, 2 * _days - 1);
  });

  test('reminders stay at the chosen local time across a DST change', () async {
    // US daylight saving time starts on 2026-03-08.
    await schedule(repoAt(2026, 3, 5, 6));
    for (var i = 0; i < _days; i++) {
      expect(local(NotificationsRepository.amIdFor(i)).hour, 8);
      expect(local(NotificationsRepository.pmIdFor(i)).hour, 21);
      expect(local(NotificationsRepository.amIdFor(i)).day,
          DateTime.utc(2026, 3, 5 + i).day);
    }
  });

  test('days roll over month and year ends', () async {
    await schedule(repoAt(2026, 12, 30, 6));
    expect(local(NotificationsRepository.amIdFor(2)), tz.TZDateTime(chicago, 2027, 1, 1, 8));
    expect(local(NotificationsRepository.pmIdFor(_days - 1)),
        tz.TZDateTime(chicago, 2027, 1, 12, 21));
  });

  test('cancels the repeating reminders that older versions scheduled', () async {
    await schedule(repoAt(2026, 6, 10, 6));
    expect(port.cancelled, containsAll([NotificationsRepository.legacyAmId, NotificationsRepository.legacyPmId]));
  });

  test('stays well under the iOS limit of 64 pending notifications', () async {
    await schedule(repoAt(2026, 6, 10, 0));
    expect(port.scheduled.length, lessThanOrEqualTo(64));
  });

  test('cancelAll removes every reminder', () async {
    final repo = repoAt(2026, 6, 10, 6);
    await schedule(repo);
    await repo.cancelAll();
    expect(port.scheduled, isEmpty);
    expect(port.cancelled, containsAll([NotificationsRepository.legacyAmId, NotificationsRepository.legacyPmId]));
  });

  test('requestPermission delegates to port', () async {
    expect(await repoAt(2026, 6, 10, 6).requestPermission(), true);
    expect(port.requested, true);
  });
}
