import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/data/local_notification_rest_alarm.dart';
import 'package:primallift/features/workouts/domain/rest_alarm.dart';
import 'package:primallift/features/workouts/domain/rest_timer.dart';

final restAlarmProvider = Provider<RestAlarm>(
  (ref) => LocalNotificationRestAlarm(),
);

/// The rest countdown of the set logger; null when no rest is running.
///
/// The system alert is only scheduled while the app is in the background, so
/// a user looking at the app never gets both the in-app end and a
/// notification.
class RestTimerController extends Notifier<RestTimer?> {
  late RestAlarm _alarm;

  @override
  RestTimer? build() {
    final alarm = _alarm = ref.read(restAlarmProvider);
    // Leaving the logger ends the rest: no alert for a screen that is gone.
    ref.onDispose(() => unawaited(_quietly(alarm.cancel)));
    return null;
  }

  DateTime _now() => ref.read(clockProvider)();

  /// Starts (or restarts) a rest of the user's default length.
  void start() {
    final seconds = ref.read(settingsProvider).restSeconds;
    state = RestTimer.start(_now(), Duration(seconds: seconds));
    unawaited(
      ref.read(analyticsProvider).log(const AnalyticsEvent.restTimerStarted()),
    );
  }

  void adjust(Duration delta) {
    final timer = state;
    if (timer != null) state = timer.adjust(delta, _now());
  }

  /// Ends the rest now, or hides the "rest over" bar.
  void skip() {
    state = null;
    unawaited(_quietly(_alarm.cancel));
  }

  /// The app left the screen: hand the end of the rest to the system.
  Future<void> onBackground(RestAlarmText text) async {
    final timer = state;
    if (timer == null || timer.isOver(_now())) return;
    await _quietly(() => _alarm.schedule(timer.endsAt, text));
  }

  /// The app is visible again: the in-app timer takes over.
  Future<void> onForeground() => _quietly(_alarm.cancel);

  // A failing alert (no permission, plugin error) must never break logging;
  // the in-app countdown keeps working.
  static Future<void> _quietly(Future<void> Function() action) async {
    try {
      await action();
    } on Object {
      return;
    }
  }
}

final NotifierProvider<RestTimerController, RestTimer?> restTimerProvider =
    NotifierProvider.autoDispose<RestTimerController, RestTimer?>(
      RestTimerController.new,
    );
