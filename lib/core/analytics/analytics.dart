import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One usage event. Every event the app sends is a factory below, so the
/// full list can be reviewed in one place.
///
/// Privacy: parameters are ids, counts and types only. Never names, emails,
/// weights, calories, body data or anything typed by the user.
class AnalyticsEvent {
  const AnalyticsEvent._(this.name, [this.parameters = const {}]);

  // Update popup.
  AnalyticsEvent.updatePopupShown(String version)
    : this._('update_popup_shown', {'version': version});
  AnalyticsEvent.updatePopupLater(String version)
    : this._('update_popup_later', {'version': version});
  AnalyticsEvent.updatePopupUpdate(String version)
    : this._('update_popup_update', {'version': version});

  // Account.
  const AnalyticsEvent.guestStart() : this._('guest_start');
  AnalyticsEvent.signUp(String method) : this._('sign_up', {'method': method});
  AnalyticsEvent.login(String method) : this._('login', {'method': method});

  /// A guest created an account (same user, data kept).
  AnalyticsEvent.guestUpgraded(String method)
    : this._('guest_upgraded', {'method': method});

  // Workouts.
  AnalyticsEvent.exerciseLogged(String exerciseId, int sets)
    : this._('exercise_logged', {'exercise_id': exerciseId, 'sets': sets});
  AnalyticsEvent.personalRecord(String exerciseId)
    : this._('personal_record', {'exercise_id': exerciseId});
  const AnalyticsEvent.restTimerStarted() : this._('rest_timer_started');

  // Programs and settings.
  AnalyticsEvent.programStarted(String programId)
    : this._('program_started', {'program_id': programId});
  AnalyticsEvent.routineCreated(int exercises)
    : this._('routine_created', {'exercises': exercises});
  const AnalyticsEvent.routineDeleted() : this._('routine_deleted');
  AnalyticsEvent.customProgramCreated(int routines)
    : this._('custom_program_created', {'routines': routines});
  const AnalyticsEvent.customProgramDeleted()
    : this._('custom_program_deleted');
  AnalyticsEvent.programShared(int routines)
    : this._('program_shared', {'routines': routines});
  AnalyticsEvent.programImported(int routines)
    : this._('program_imported', {'routines': routines});
  const AnalyticsEvent.healthSyncEnabled()
    : this._('health_sync_enabled', const {'kind': 'workouts'});
  const AnalyticsEvent.healthCaloriesEnabled()
    : this._('health_sync_enabled', const {'kind': 'calories'});
  const AnalyticsEvent.remindersEnabled() : this._('reminders_enabled');
  AnalyticsEvent.weeklyGoalSet(int days)
    : this._('weekly_goal_set', {'days': days});

  /// Firebase event name: lower snake case, ≤ 40 characters.
  final String name;

  /// String or number values only (what Firebase accepts).
  final Map<String, Object> parameters;
}

/// Sends usage data. Kept behind an interface so features and tests never
/// depend on Firebase. Implementations must send nothing without the user's
/// consent (You > Privacy).
abstract interface class Analytics {
  Future<void> log(AnalyticsEvent event);

  /// [screen] is a route without its ids, from [screenNameFor].
  Future<void> logScreen(String screen);
}

/// Sends nothing: the default, so tests and previews stay offline.
class NoAnalytics implements Analytics {
  const NoAnalytics();

  @override
  Future<void> log(AnalyticsEvent event) async {}

  @override
  Future<void> logScreen(String screen) async {}
}

/// Overridden in `bootstrap` with the Firebase implementation.
final analyticsProvider = Provider<Analytics>((_) => const NoAnalytics());

/// Screen name of a route template: its `:id` segments are dropped so
/// screens group together and no id is sent (`/routine/:routineId/edit` →
/// `/routine/edit`).
String screenNameFor(String routeTemplate) {
  final kept = [
    for (final segment in routeTemplate.split('/'))
      if (segment.isNotEmpty && !segment.startsWith(':')) segment,
  ];
  return '/${kept.join('/')}';
}
