import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show StreamProviderFamily;
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/data/database/database_provider.dart';
import 'package:primallift/features/routines/data/drift_custom_program_repository.dart';
import 'package:primallift/features/routines/domain/custom_program.dart';
import 'package:primallift/features/routines/domain/custom_program_draft.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';

final customProgramRepositoryProvider = Provider<CustomProgramRepository>(
  (ref) => DriftCustomProgramRepository(
    ref.watch(appDatabaseProvider),
    clock: ref.watch(clockProvider),
  ),
);

/// The signed-in user's custom programs (guests included), live-updated.
final customProgramsProvider = StreamProvider<List<CustomProgram>>((ref) {
  final uid = ref.watch(currentUserIdProvider);
  if (uid == null) return Stream.value(const []);
  return ref.watch(customProgramRepositoryProvider).watchAll(uid);
});

/// One custom program by id; null when unknown or deleted.
final StreamProviderFamily<CustomProgram?, String> customProgramByIdProvider =
    StreamProvider.family<CustomProgram?, String>((ref, id) {
      final uid = ref.watch(currentUserIdProvider);
      if (uid == null) return Stream.value(null);
      return ref.watch(customProgramRepositoryProvider).watch(uid, id);
    });

/// Saves and deletes custom programs of the signed-in user.
final customProgramActionsProvider = Provider<CustomProgramActions>(
  (ref) => CustomProgramActions(
    ref.watch(customProgramRepositoryProvider),
    () => ref.read(currentUserIdProvider),
    ref.watch(analyticsProvider),
  ),
);

class CustomProgramActions {
  CustomProgramActions(this._repository, this._userId, [this._analytics]);

  final CustomProgramRepository _repository;
  final String? Function() _userId;
  final Analytics? _analytics;

  /// Saves [draft] and returns the program's id.
  Future<String> save(CustomProgramDraft draft) async {
    final id = await _repository.save(_requireUser(), draft);
    if (draft.isNew) {
      unawaited(
        _analytics?.log(
          AnalyticsEvent.customProgramCreated(draft.routineIds.length),
        ),
      );
    }
    return id;
  }

  Future<void> delete(String id) async {
    await _repository.delete(_requireUser(), id);
    unawaited(_analytics?.log(const AnalyticsEvent.customProgramDeleted()));
  }

  String _requireUser() => _userId() ?? (throw StateError('No signed-in user'));
}
