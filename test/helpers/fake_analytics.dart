import 'package:primallift/core/analytics/analytics.dart';

/// Records what would be sent, as `name` or `name {params}` strings.
class FakeAnalytics implements Analytics {
  final List<String> events = [];
  final List<String> screens = [];

  @override
  Future<void> log(AnalyticsEvent event) async => events.add(
    event.parameters.isEmpty ? event.name : '${event.name} ${event.parameters}',
  );

  @override
  Future<void> logScreen(String screen) async => screens.add(screen);
}
