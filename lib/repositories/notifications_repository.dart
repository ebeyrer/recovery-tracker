import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class ScheduledNotification {
  final int id;
  final String title;
  final String body;
  final DateTime localTime;
  final String? payload;
  const ScheduledNotification({
    required this.id, required this.title, required this.body,
    required this.localTime, this.payload,
  });
}

abstract class NotificationsPort {
  Future<bool> requestPermission();
  Future<void> schedule(ScheduledNotification n);
  Future<void> cancel(int id);
  Future<List<int>> pendingIds();
}

class RealNotificationsPort implements NotificationsPort {
  RealNotificationsPort() : _plugin = FlutterLocalNotificationsPlugin() {
    tz_data.initializeTimeZones();
  }
  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  Future<void> _ensureInit() async {
    if (_initialized) return;
    const init = InitializationSettings(
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    );
    await _plugin.initialize(init);
    _initialized = true;
  }

  @override
  Future<bool> requestPermission() async {
    await _ensureInit();
    final ios = _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    return await ios?.requestPermissions(alert: true, badge: true, sound: true) ?? false;
  }

  @override
  Future<void> schedule(ScheduledNotification n) async {
    await _ensureInit();
    final tzTime = tz.TZDateTime.from(n.localTime, tz.local);
    await _plugin.zonedSchedule(
      n.id, n.title, n.body, tzTime,
      const NotificationDetails(iOS: DarwinNotificationDetails()),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
      payload: n.payload,
    );
  }

  @override
  Future<void> cancel(int id) async {
    await _ensureInit();
    await _plugin.cancel(id);
  }

  @override
  Future<List<int>> pendingIds() async {
    await _ensureInit();
    final p = await _plugin.pendingNotificationRequests();
    return p.map((e) => e.id).toList();
  }
}

class NotificationsRepository {
  NotificationsRepository({required NotificationsPort port}) : _port = port;
  final NotificationsPort _port;

  static const int amId = 1001;
  static const int pmId = 1002;

  Future<bool> requestPermission() => _port.requestPermission();

  Future<void> scheduleDailyCheckIns({
    required String amTime, required String pmTime, required String timezone,
  }) async {
    tz_data.initializeTimeZones();
    final loc = tz.getLocation(timezone);
    final now = tz.TZDateTime.now(loc);

    DateTime nextAt(String hhmm) {
      final parts = hhmm.split(':');
      final h = int.parse(parts[0]); final m = int.parse(parts[1]);
      var dt = tz.TZDateTime(loc, now.year, now.month, now.day, h, m);
      if (!dt.isAfter(now)) dt = dt.add(const Duration(days: 1));
      return dt;
    }

    await _port.schedule(ScheduledNotification(
      id: amId, title: 'Morning check-in', body: 'How are you feeling?',
      localTime: nextAt(amTime), payload: 'AM',
    ));
    await _port.schedule(ScheduledNotification(
      id: pmId, title: 'Evening check-in', body: 'Time to log how today went.',
      localTime: nextAt(pmTime), payload: 'PM',
    ));
  }

  Future<void> cancelAll() async {
    await _port.cancel(amId);
    await _port.cancel(pmId);
  }

  Future<void> cancelTodayAm() => _port.cancel(amId);
  Future<void> cancelTodayPm() => _port.cancel(pmId);
}
