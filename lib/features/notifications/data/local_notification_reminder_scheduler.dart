import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:primallift/features/notifications/domain/reminder_scheduler.dart';
import 'package:primallift/features/notifications/domain/reminder_settings.dart';
import 'package:timezone/timezone.dart' as tz;

/// [ReminderScheduler] with scheduled local notifications. Each reminder is
/// its own one-off notification at an absolute instant (see
/// [reminderHorizonDays]), so no device time zone database is needed.
class LocalNotificationReminderScheduler implements ReminderScheduler {
  LocalNotificationReminderScheduler([FlutterLocalNotificationsPlugin? plugin])
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  /// Ids `firstId` … `firstId + maxCount - 1` belong to reminders; the rest
  /// timer uses 1001.
  static const int firstId = 2000;

  /// One per day of the horizon, at most.
  static const int maxCount = reminderHorizonDays;
  static const String _channelId = 'workout_reminders';

  final FlutterLocalNotificationsPlugin _plugin;
  Future<void>? _ready;

  // Never asks for permissions by itself: the reminders screen does, when
  // the user turns them on.
  Future<void> _init() => _ready ??= _plugin
      .initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          ),
        ),
      )
      .then((_) {});

  @override
  Future<bool> requestPermission() async {
    await _init();
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android != null) {
      return await android.requestNotificationsPermission() ?? false;
    }
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    return await ios?.requestPermissions(alert: true, sound: true) ?? false;
  }

  @override
  Future<void> replaceAll(List<DateTime> times, ReminderText text) async {
    await cancelAll();
    for (final (i, at) in times.take(maxCount).indexed) {
      await _plugin.zonedSchedule(
        id: firstId + i,
        title: text.title,
        body: text.body,
        scheduledDate: tz.TZDateTime.from(at.toUtc(), tz.UTC),
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _channelId,
            text.channelName,
            category: AndroidNotificationCategory.reminder,
          ),
          iOS: const DarwinNotificationDetails(presentSound: true),
        ),
        // A reminder a few minutes late is fine: no exact alarm needed.
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    }
  }

  @override
  Future<void> cancelAll() async {
    await _init();
    for (var i = 0; i < maxCount; i++) {
      await _plugin.cancel(id: firstId + i);
    }
  }
}
