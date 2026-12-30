import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:path_provider/path_provider.dart';
import 'package:primallift/app/account/app_account_actions.dart';
import 'package:primallift/app/account/data_export.dart';
import 'package:primallift/app/account/local_data_wiper.dart';
import 'package:primallift/app/goal_widget_host.dart';
import 'package:primallift/app/sync.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/data/database/database_provider.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/explore/presentation/program_providers.dart';
import 'package:primallift/features/health_sync/presentation/health_sync_providers.dart';
import 'package:primallift/features/notifications/presentation/reminder_providers.dart';
import 'package:primallift/features/profile/presentation/account_providers.dart';
import 'package:primallift/features/profile/presentation/profile_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:share_plus/share_plus.dart';

/// Wires the You tab's account actions to every feature's data.
final Override accountActionsLink = accountActionsProvider.overrideWith((ref) {
  final db = ref.watch(appDatabaseProvider);
  return AppAccountActions(
    auth: ref.watch(authRepositoryProvider),
    scheduler: ref.watch(syncSchedulerProvider),
    wiper: LocalDataWiper(
      db: db,
      prefs: ref.watch(sharedPreferencesProvider),
      photos: ref.watch(profilePhotoStoreProvider),
    ),
    clock: ref.watch(clockProvider),
    exportSource: () async {
      final user = ref.read(authRepositoryProvider).currentUser;
      if (user == null) throw StateError('No user to export');
      final sets = await (db.select(
        db.workoutSets,
      )..where((s) => s.userId.equals(user.uid))).get();
      final routines = await (db.select(
        db.routines,
      )..where((r) => r.userId.equals(user.uid))).get();
      final customPrograms = await (db.select(
        db.customPrograms,
      )..where((p) => p.userId.equals(user.uid))).get();
      return buildDataExport(
        exportedAt: ref.read(clockProvider)(),
        userId: user.uid,
        email: user.email,
        profile: ref.read(profileProvider),
        settings: ref.read(settingsProvider),
        activeProgram: ref.read(activeProgramProvider),
        sets: sets,
        routines: routines,
        customPrograms: customPrograms,
      );
    },
    writer: (name, contents) async =>
        writeExportFile(await getTemporaryDirectory(), name, contents),
    share: (path) async {
      await SharePlus.instance.share(ShareParams(files: [XFile(path)]));
    },
    afterWipe: () async {
      // Preferences are gone: collection back to off, screens to defaults.
      final telemetry = ref.read(telemetryGatewayProvider);
      await telemetry.setAnalyticsEnabled(enabled: false);
      await telemetry.setCrashReportsEnabled(enabled: false);
      // Their settings are erased with the preferences; so are they.
      await ref.read(reminderSchedulerProvider).cancelAll();
      // The home-screen widget must not keep showing their week. Workouts
      // already in the health app belong to the user there.
      try {
        await ref.read(goalWidgetGatewayProvider).clear();
      } on Object {
        // Best effort: the widget refreshes on the next sign-in anyway.
      }
      ref
        ..invalidate(settingsProvider)
        ..invalidate(profileProvider)
        ..invalidate(activeProgramProvider)
        ..invalidate(reminderSettingsProvider)
        ..invalidate(healthSyncProvider);
    },
  );
});
