import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:primallift/features/settings/domain/telemetry_gateway.dart';

class FirebaseTelemetryGateway implements TelemetryGateway {
  @override
  Future<void> setAnalyticsEnabled({required bool enabled}) =>
      FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(enabled);

  @override
  Future<void> setCrashReportsEnabled({required bool enabled}) =>
      FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(enabled);
}
