import 'package:flutter_test/flutter_test.dart';
import 'package:recovery_tracker/repositories/notifications_repository.dart';

class _FakePort implements NotificationsPort {
  bool? requested;
  final Map<int, ScheduledNotification> scheduled = {};
  final Set<int> cancelled = {};
  @override Future<bool> requestPermission() async { requested = true; return true; }
  @override Future<void> schedule(ScheduledNotification n) async { scheduled[n.id] = n; }
  @override Future<void> cancel(int id) async { cancelled.add(id); scheduled.remove(id); }
  @override Future<List<int>> pendingIds() async => scheduled.keys.toList();
}

void main() {
  late _FakePort port;
  late NotificationsRepository repo;
  setUp(() { port = _FakePort(); repo = NotificationsRepository(port: port); });

  test('scheduleDailyCheckIns schedules AM and PM with deterministic IDs', () async {
    await repo.scheduleDailyCheckIns(amTime: '08:00', pmTime: '21:00', timezone: 'America/Chicago');
    expect(port.scheduled.keys, containsAll([NotificationsRepository.amId, NotificationsRepository.pmId]));
    expect(port.scheduled[NotificationsRepository.amId]!.title, contains('Morning'));
    expect(port.scheduled[NotificationsRepository.pmId]!.title, contains('Evening'));
  });

  test('cancelAll cancels both', () async {
    await repo.scheduleDailyCheckIns(amTime: '08:00', pmTime: '21:00', timezone: 'America/Chicago');
    await repo.cancelAll();
    expect(port.scheduled, isEmpty);
  });

  test('cancelTodayAm cancels the AM notification only', () async {
    await repo.scheduleDailyCheckIns(amTime: '08:00', pmTime: '21:00', timezone: 'America/Chicago');
    await repo.cancelTodayAm();
    expect(port.scheduled.keys, [NotificationsRepository.pmId]);
  });

  test('requestPermission delegates to port', () async {
    expect(await repo.requestPermission(), true);
    expect(port.requested, true);
  });
}
