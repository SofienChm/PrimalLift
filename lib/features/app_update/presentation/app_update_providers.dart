import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/features/app_update/data/remote_app_update_repository.dart';
import 'package:primallift/features/app_update/domain/app_update.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:url_launcher/url_launcher.dart';

/// Override with a fake in tests (no Firebase, no platform channel).
final appUpdateRepositoryProvider = Provider<AppUpdateRepository>(
  (ref) => RemoteAppUpdateRepository(ref.watch(sharedPreferencesProvider)),
);

/// Opens a store page; returns false when it could not.
typedef StoreOpener = Future<bool> Function(Uri uri);

/// Override in tests to record the link instead of leaving the app.
final storeOpenerProvider = Provider<StoreOpener>(
  (ref) =>
      (uri) => launchUrl(uri, mode: LaunchMode.externalApplication),
);
