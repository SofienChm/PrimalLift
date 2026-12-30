import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderFamily;
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/data/sync/doc_sync_marks.dart';
import 'package:primallift/features/explore/data/bundled_program_repository.dart';
import 'package:primallift/features/explore/data/local_active_program_repository.dart';
import 'package:primallift/features/explore/domain/active_program.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/explore/domain/program_repository.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';

final programRepositoryProvider = Provider<ProgramRepository>(
  (ref) => const BundledProgramRepository(),
);

final programsProvider = Provider<List<Program>>(
  (ref) => ref.watch(programRepositoryProvider).getAll(),
);

/// One program by id; null when unknown.
final ProviderFamily<Program?, String> programByIdProvider =
    Provider.family<Program?, String>(
      (ref, id) =>
          ref.watch(programsProvider).where((p) => p.id == id).firstOrNull,
    );

final activeProgramRepositoryProvider = Provider<ActiveProgramRepository>(
  (ref) {
    final prefs = ref.watch(sharedPreferencesProvider);
    return LocalActiveProgramRepository(prefs, marks: DocSyncMarks(prefs));
  },
);

/// The program the signed-in user follows. Reloads when the user changes.
class ActiveProgramNotifier extends Notifier<ActiveProgram?> {
  @override
  ActiveProgram? build() {
    final uid = ref.watch(currentUserIdProvider);
    if (uid == null) return null;
    return ref.watch(activeProgramRepositoryProvider).load(uid);
  }

  /// Starts following [programId] from today, replacing any current program.
  Future<void> start(String programId) {
    final now = ref.read(clockProvider)();
    unawaited(
      ref.read(analyticsProvider).log(AnalyticsEvent.programStarted(programId)),
    );
    return _set(
      ActiveProgram(
        programId: programId,
        startedOn: DateTime(now.year, now.month, now.day),
      ),
    );
  }

  Future<void> stop() => _set(null);

  Future<void> _set(ActiveProgram? next) async {
    state = next;
    final uid = ref.read(currentUserIdProvider);
    if (uid == null) return;
    await ref.read(activeProgramRepositoryProvider).save(uid, next);
  }
}

final activeProgramProvider =
    NotifierProvider<ActiveProgramNotifier, ActiveProgram?>(
      ActiveProgramNotifier.new,
    );

/// The program the user follows, resolved; null when none (or unknown).
final currentProgramProvider = Provider<Program?>((ref) {
  final id = ref.watch(activeProgramProvider.select((a) => a?.programId));
  return id == null ? null : ref.watch(programByIdProvider(id));
});
