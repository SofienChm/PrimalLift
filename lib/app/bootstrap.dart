import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/app/app.dart';
import 'package:primallift/app/feature_links.dart';
import 'package:primallift/app/sync.dart';
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/data/analytics/firebase_analytics_service.dart';
import 'package:primallift/features/routines/presentation/program_sharing_providers.dart';
import 'package:primallift/features/settings/data/local_settings_repository.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/firebase/firebase_options_dev.dart' as dev_options;
import 'package:primallift/firebase/firebase_options_prod.dart' as prod_options;
import 'package:primallift/firebase/firebase_options_staging.dart'
    as staging_options;
import 'package:shared_preferences/shared_preferences.dart';

enum AppFlavor {
  dev,
  staging,
  prod;

  FirebaseOptions get firebaseOptions => switch (this) {
    AppFlavor.dev => dev_options.DefaultFirebaseOptions.currentPlatform,
    AppFlavor.staging => staging_options.DefaultFirebaseOptions.currentPlatform,
    AppFlavor.prod => prod_options.DefaultFirebaseOptions.currentPlatform,
  };

  /// Firebase Hosting site of program links (`/p/<code>`). Each flavor
  /// links to its own project, like its data; keep in step with the
  /// Android `programLinkHost` placeholder and the iOS entitlements.
  String get programLinkHost => switch (this) {
    AppFlavor.dev => 'primallift-dev.web.app',
    AppFlavor.staging => 'primallift-staging.web.app',
    AppFlavor.prod => 'primallift-prod.web.app',
  };
}

Future<void> bootstrap(AppFlavor flavor) async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  await Firebase.initializeApp(options: flavor.firebaseOptions);

  final prefs = await SharedPreferences.getInstance();

  // Privacy: analytics is on unless the user turned it off; crash reports
  // are off unless they opted in (You > Privacy).
  final settings = LocalSettingsRepository(prefs).load();
  await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(
    settings.analyticsConsent,
  );
  await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
    settings.crashReportsConsent,
  );

  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  PlatformDispatcher.instance.onError = (error, stack) {
    unawaited(
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true),
    );
    return true;
  };

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        analyticsProvider.overrideWithValue(FirebaseAnalyticsService()),
        programLinkHostProvider.overrideWithValue(flavor.programLinkHost),
        ...featureLinks,
      ],
      child: const SyncHost(child: PrimalLiftApp()),
    ),
  );
}
