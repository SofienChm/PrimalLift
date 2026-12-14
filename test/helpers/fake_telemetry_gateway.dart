import 'package:primallift/features/settings/domain/telemetry_gateway.dart';

class FakeTelemetryGateway implements TelemetryGateway {
  bool? analyticsEnabled;
  bool? crashReportsEnabled;

  @override
  Future<void> setAnalyticsEnabled({required bool enabled}) async =>
      analyticsEnabled = enabled;

  @override
  Future<void> setCrashReportsEnabled({required bool enabled}) async =>
      crashReportsEnabled = enabled;
}
