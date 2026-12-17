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
    await _plugin.initialize(settings: init);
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
    // Since flutter_local_notifications 18, iOS always reads the date as an
    // absolute time (the old `absoluteTime` interpretation), so that argument
    // no longer exists.
    await _plugin.zonedSchedule(
      id: n.id,
      title: n.title,
      body: n.body,
      scheduledDate: tzTime,
      notificationDetails: const NotificationDetails(iOS: DarwinNotificationDetails()),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      payload: n.payload,
    );
  }

  @override
  Future<void> cancel(int id) async {
    await _ensureInit();
    await _plugin.cancel(id: id);
  }

  @override
  Future<List<int>> pendingIds() async {
    await _ensureInit();
    final p = await _plugin.pendingNotificationRequests();
    return p.map((e) => e.id).toList();
  }
}

/// Schedules the AM and PM check-in reminders.
///
/// Reminders are one-shot notifications for each of the next [daysAhead]
/// days, not a single repeating notification. A repeating notification can
/// only be cancelled as a whole, so skipping today's reminder after a check-in
/// would also silence every later day. With one-shot reminders, today's can be
/// skipped while tomorrow's stays in place. The schedule is refreshed every
/// time the app opens or resumes.
class NotificationsRepository {
  NotificationsRepository({required NotificationsPort port, DateTime Function()? clock})
      : _port = port, _clock = clock ?? DateTime.now;
  final NotificationsPort _port;
  final DateTime Function() _clock;

  /// IDs of the repeating reminders that earlier versions scheduled.
  /// They are still cancelled so that upgraded installs don't get duplicates.
  static const int legacyAmId = 1001;
  static const int legacyPmId = 1002;

  /// How many days of reminders are scheduled ahead. iOS keeps at most 64
  /// pending notifications per app; 2 x 14 stays well below that.
  static const int daysAhead = 14;

  /// The AM reminder ID for the day [dayOffset] days from today.
  static int amIdFor(int dayOffset) => 1100 + dayOffset;

  /// The PM reminder ID for the day [dayOffset] days from today.
  static int pmIdFor(int dayOffset) => 1200 + dayOffset;

  static List<int> get _allIds => [
    legacyAmId, legacyPmId,
    for (var i = 0; i < daysAhead; i++) ...[amIdFor(i), pmIdFor(i)],
  ];

  Future<bool> requestPermission() => _port.requestPermission();

  /// Replaces all reminders with one AM and one PM reminder per day for the
  /// next [daysAhead] days, in [timezone].
  ///
  /// Today's reminder is left out when its time has passed, or when the
  /// check-in is already done ([amDoneToday], [pmDoneToday]). Later days are
  /// always scheduled.
  Future<void> scheduleDailyCheckIns({
    required String amTime, required String pmTime, required String timezone,
    bool amDoneToday = false, bool pmDoneToday = false,
  }) async {
    tz_data.initializeTimeZones();
    final loc = tz.getLocation(timezone);
    final now = tz.TZDateTime.from(_clock(), loc);
    final am = _parseHhMm(amTime);
    final pm = _parseHhMm(pmTime);

    await cancelAll();
    for (var i = 0; i < daysAhead; i++) {
      final amAt = tz.TZDateTime(loc, now.year, now.month, now.day + i, am.$1, am.$2);
      final pmAt = tz.TZDateTime(loc, now.year, now.month, now.day + i, pm.$1, pm.$2);
      final isToday = i == 0;
      if (amAt.isAfter(now) && !(isToday && amDoneToday)) {
        await _port.schedule(ScheduledNotification(
          id: amIdFor(i), title: 'Morning check-in', body: 'How are you feeling?',
          localTime: amAt, payload: 'AM',
        ));
      }
      if (pmAt.isAfter(now) && !(isToday && pmDoneToday)) {
        await _port.schedule(ScheduledNotification(
          id: pmIdFor(i), title: 'Evening check-in', body: 'Time to log how today went.',
          localTime: pmAt, payload: 'PM',
        ));
      }
    }
  }

  Future<void> cancelAll() async {
    for (final id in _allIds) {
      await _port.cancel(id);
    }
  }
}

(int, int) _parseHhMm(String hhmm) {
  final parts = hhmm.split(':');
  return (int.parse(parts[0]), int.parse(parts[1]));
}
