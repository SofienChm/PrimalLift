import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show StreamProviderFamily;
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/data/database/database_provider.dart';
import 'package:primallift/features/routines/data/drift_routine_repository.dart';
import 'package:primallift/features/routines/domain/routine.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';

final routineRepositoryProvider = Provider<RoutineRepository>(
  (ref) => DriftRoutineRepository(
    ref.watch(appDatabaseProvider),
    clock: ref.watch(clockProvider),
  ),
);

/// The signed-in user's routines (guests included), live-updated.
final routinesProvider = StreamProvider<List<Routine>>((ref) {
  final uid = ref.watch(currentUserIdProvider);
  if (uid == null) return Stream.value(const []);
  return ref.watch(routineRepositoryProvider).watchAll(uid);
});

/// One routine by id; null when unknown or deleted.
final StreamProviderFamily<Routine?, String> routineByIdProvider =
    StreamProvider.family<Routine?, String>((ref, id) {
      final uid = ref.watch(currentUserIdProvider);
      if (uid == null) return Stream.value(null);
      return ref.watch(routineRepositoryProvider).watch(uid, id);
    });

/// Saves and deletes routines of the signed-in user.
final routineActionsProvider = Provider<RoutineActions>(
  (ref) => RoutineActions(
    ref.watch(routineRepositoryProvider),
    () => ref.read(currentUserIdProvider),
    ref.watch(analyticsProvider),
  ),
);

class RoutineActions {
  RoutineActions(this._repository, this._userId, [this._analytics]);

  final RoutineRepository _repository;
  final String? Function() _userId;
  final Analytics? _analytics;

  /// Saves [draft] and returns the routine's id.
  Future<String> save(RoutineDraft draft) async {
    final id = await _repository.save(_requireUser(), draft);
    if (draft.id == null) {
      unawaited(
        _analytics?.log(AnalyticsEvent.routineCreated(draft.exercises.length)),
      );
    }
    return id;
  }

  Future<void> delete(String id) async {
    await _repository.delete(_requireUser(), id);
    unawaited(_analytics?.log(const AnalyticsEvent.routineDeleted()));
  }

  String _requireUser() => _userId() ?? (throw StateError('No signed-in user'));
}
