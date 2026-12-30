import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:primallift/core/analytics/analytics.dart';

/// [Analytics] through Firebase. Consent is enforced by Firebase itself:
/// collection is turned off in `bootstrap` and in You > Privacy until the
/// user opts in, and events logged meanwhile are dropped.
class FirebaseAnalyticsService implements Analytics {
  FirebaseAnalyticsService([FirebaseAnalytics? analytics])
    : _analytics = analytics ?? FirebaseAnalytics.instance;

  final FirebaseAnalytics _analytics;

  @override
  Future<void> log(AnalyticsEvent event) => _quietly(
    () => _analytics.logEvent(
      name: event.name,
      parameters: event.parameters.isEmpty ? null : event.parameters,
    ),
  );

  @override
  Future<void> logScreen(String screen) =>
      _quietly(() => _analytics.logScreenView(screenName: screen));

  // Usage data is never worth breaking an action for.
  static Future<void> _quietly(Future<void> Function() send) async {
    try {
      await send();
    } on Object catch (error) {
      if (kDebugMode) debugPrint('Analytics not sent: $error');
    }
  }
}
