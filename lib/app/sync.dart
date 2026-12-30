import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/data/database/database_provider.dart';
import 'package:primallift/data/sync/custom_program_remote.dart';
import 'package:primallift/data/sync/custom_program_sync.dart';
import 'package:primallift/data/sync/doc_sync.dart';
import 'package:primallift/data/sync/doc_sync_marks.dart';
import 'package:primallift/data/sync/firestore_custom_program_remote.dart';
import 'package:primallift/data/sync/firestore_doc_remote.dart';
import 'package:primallift/data/sync/firestore_routine_remote.dart';
import 'package:primallift/data/sync/firestore_workout_set_remote.dart';
import 'package:primallift/data/sync/pending_counts.dart';
import 'package:primallift/data/sync/routine_remote.dart';
import 'package:primallift/data/sync/routine_sync.dart';
import 'package:primallift/data/sync/sync_scheduler.dart';
import 'package:primallift/data/sync/synced_doc.dart';
import 'package:primallift/data/sync/workout_set_remote.dart';
import 'package:primallift/data/sync/workout_set_sync.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/explore/data/active_program_synced_doc.dart';
import 'package:primallift/features/explore/data/local_active_program_repository.dart';
import 'package:primallift/features/explore/presentation/program_providers.dart';
import 'package:primallift/features/profile/data/local_profile_repository.dart';
import 'package:primallift/features/profile/data/profile_synced_doc.dart';
import 'package:primallift/features/profile/presentation/profile_providers.dart';
import 'package:primallift/features/settings/data/local_settings_repository.dart';
import 'package:primallift/features/settings/data/settings_synced_doc.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';

/// The user whose data is synced: signed in with an account. Guests keep
/// their data on the device only until they create an account (same uid).
String? syncUserId(AuthUser? user) =>
    user == null || user.isAnonymous ? null : user.uid;

/// Drift is the offline store; a second Firestore cache would only
/// duplicate the data on the device. Every Firestore user in the app goes
/// through this, so the settings are set before the first use.
final firestoreProvider = Provider<FirebaseFirestore>(
  (ref) =>
      FirebaseFirestore.instance
        ..settings = const Settings(persistenceEnabled: false),
);

/// Cloud copy of workout sets. Override with a fake in tests.
final workoutSetRemoteProvider = Provider<WorkoutSetRemote>(
  (ref) => FirestoreWorkoutSetRemote(ref.watch(firestoreProvider)),
);

/// Cloud copy of routines. Override with a fake in tests.
final routineRemoteProvider = Provider<RoutineRemote>(
  (ref) => FirestoreRoutineRemote(ref.watch(firestoreProvider)),
);

/// Cloud copy of custom programs. Override with a fake in tests.
final customProgramRemoteProvider = Provider<CustomProgramRemote>(
  (ref) => FirestoreCustomProgramRemote(ref.watch(firestoreProvider)),
);

/// Cloud copy of profile, settings and active program. Override in tests.
final docRemoteProvider = Provider<DocRemote>(
  (ref) => FirestoreDocRemote(ref.watch(firestoreProvider)),
);

final docSyncProvider = Provider<DocSync>((ref) {
  return DocSync(
    docs: [
      ProfileSyncedDoc(ref.watch(profileRepositoryProvider)),
      SettingsSyncedDoc(ref.watch(settingsRepositoryProvider)),
      ActiveProgramSyncedDoc(ref.watch(activeProgramRepositoryProvider)),
    ],
    marks: DocSyncMarks(ref.watch(sharedPreferencesProvider)),
    remote: ref.watch(docRemoteProvider),
  );
});

/// Keeps the signed-in user's data in sync while the app runs.
final syncSchedulerProvider = Provider<SyncScheduler>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final sets = WorkoutSetSync(
    db: db,
    remote: ref.watch(workoutSetRemoteProvider),
  );
  final routines = RoutineSync(
    db: db,
    remote: ref.watch(routineRemoteProvider),
  );
  final programs = CustomProgramSync(
    db: db,
    remote: ref.watch(customProgramRemoteProvider),
  );
  final docs = ref.watch(docSyncProvider);
  final scheduler = SyncScheduler(
    sync: (uid) async {
      final changed = await docs.sync(uid);
      // Screens read these once; reload the ones a cloud version replaced.
      if (changed.contains(LocalProfileRepository.kind)) {
        ref.invalidate(profileProvider);
      }
      if (changed.contains(LocalSettingsRepository.kind)) {
        ref.invalidate(settingsProvider);
      }
      if (changed.contains(LocalActiveProgramRepository.kind)) {
        ref.invalidate(activeProgramProvider);
      }
      await sets.sync(uid);
      await routines.sync(uid);
      await programs.sync(uid);
    },
    pendingCount: (uid) => sumOfLatest([
      sets.watchPendingCount(uid),
      routines.watchPendingCount(uid),
      programs.watchPendingCount(uid),
    ]),
    onError: (error, _) {
      // Error type only: messages may contain the user's document path.
      if (kDebugMode) debugPrint('Sync failed: ${error.runtimeType}');
    },
  );

  // Edits of small documents: upload soon. The state changes before the
  // save is recorded, so the sync itself finds what is pending. A reload
  // after a download also lands here; that costs one empty read.
  void onDocEdited() => scheduler.requestSoon();

  final lifecycle = AppLifecycleListener(onResume: scheduler.requestSync);
  ref
    ..onDispose(lifecycle.dispose)
    ..onDispose(scheduler.dispose)
    ..listen(profileProvider, (_, _) => onDocEdited())
    ..listen(settingsProvider, (_, _) => onDocEdited())
    ..listen(activeProgramProvider, (_, _) => onDocEdited())
    ..listen(
      authStateProvider,
      (_, next) => scheduler.setUser(syncUserId(next.value)),
      fireImmediately: true,
    );
  return scheduler;
});

/// Starts the sync for the lifetime of [child]. Placed at the app root by
/// `bootstrap`, so widget tests of the app never reach Firestore.
class SyncHost extends ConsumerWidget {
  const SyncHost({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(syncSchedulerProvider);
    return child;
  }
}
