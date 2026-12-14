import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:primallift/features/workouts/domain/rest_alarm.dart';
import 'package:timezone/timezone.dart' as tz;

/// [RestAlarm] backed by a scheduled local notification, so it fires even
/// when the app is killed. No push server involved.
class LocalNotificationRestAlarm implements RestAlarm {
  LocalNotificationRestAlarm([FlutterLocalNotificationsPlugin? plugin])
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  static const int _id = 1001;
  static const String _channelId = 'rest_timer';

  final FlutterLocalNotificationsPlugin _plugin;
  Future<void>? _ready;

  // Lazy: the plugin is only set up once a user actually rests, and never
  // asks for permissions by itself (we ask with an explanation first).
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

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  @override
  Future<bool> requestPermission() async {
    await _init();
    final android = _android;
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
  Future<void> schedule(DateTime at, RestAlarmText text) async {
    await _init();
    // Exact alarms are not requested from the user (Play restricts them);
    // when the system grants them we use them, otherwise Android may deliver
    // the alert a little late.
    final exact = await _android?.canScheduleExactNotifications() ?? false;
    await _plugin.zonedSchedule(
      id: _id,
      title: text.title,
      body: text.body,
      // An absolute instant: UTC avoids needing the device's time zone.
      scheduledDate: tz.TZDateTime.from(at.toUtc(), tz.UTC),
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          text.channelName,
          importance: Importance.high,
          priority: Priority.high,
          category: AndroidNotificationCategory.reminder,
        ),
        iOS: const DarwinNotificationDetails(presentSound: true),
      ),
      androidScheduleMode: exact
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  @override
  Future<void> cancel() async {
    await _init();
    await _plugin.cancel(id: _id);
  }
}
