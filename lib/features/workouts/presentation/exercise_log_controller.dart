import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show AsyncNotifierProviderFamily;
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/domain/pr_detector.dart';
import 'package:primallift/features/workouts/domain/set_entry.dart';
import 'package:primallift/features/workouts/domain/workout_repository.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';

typedef ExerciseLogArgs = ({String exerciseId, DateTime day});

/// Result of saving the logger.
enum SaveOutcome {
  failed,
  saved,

  /// Saved, and at least one set is a new personal record.
  savedWithPr,
}

/// One editable row of the logging screen; text exactly as typed.
class SetDraft {
  const SetDraft({
    required this.key,
    this.weight = '',
    this.reps = '',
    this.done = false,
  });

  /// Stable identity for the row's widgets while rows are added/removed.
  final int key;
  final String weight;
  final String reps;

  /// Ticked by the user to start the rest timer. Screen state only, never
  /// stored.
  final bool done;

  SetDraft copyWith({String? weight, String? reps, bool? done}) => SetDraft(
    key: key,
    weight: weight ?? this.weight,
    reps: reps ?? this.reps,
    done: done ?? this.done,
  );

  SetEntry get entry => SetEntry.parse(weight: weight, reps: reps);
}

class ExerciseLogState {
  const ExerciseLogState({
    required this.rows,
    required this.previous,
    required this.hadSession,
    required this.unit,
    this.dirty = false,
    this.saving = false,
  });

  final List<SetDraft> rows;

  /// Most recent earlier session of the exercise, shown as "Last time".
  final ExerciseSession? previous;

  /// Whether sets were already saved for this exercise on this day.
  final bool hadSession;
  final WeightUnit unit;
  final bool dirty;
  final bool saving;

  /// Saving with no valid row is allowed only to clear an existing session.
  bool get canSave =>
      !saving && (rows.any((r) => r.entry.isValid) || hadSession);

  ExerciseLogState copyWith({
    List<SetDraft>? rows,
    bool? dirty,
    bool? saving,
    bool? hadSession,
  }) => ExerciseLogState(
    rows: rows ?? this.rows,
    previous: previous,
    hadSession: hadSession ?? this.hadSession,
    unit: unit,
    dirty: dirty ?? this.dirty,
    saving: saving ?? this.saving,
  );
}

/// Sets being logged for one exercise on one day.
class ExerciseLogController extends AsyncNotifier<ExerciseLogState> {
  ExerciseLogController(this.args);

  final ExerciseLogArgs args;
  int _nextKey = 0;

  @override
  Future<ExerciseLogState> build() async {
    // Read, not watch: a rebuild would wipe what the user is typing.
    final uid = ref.read(currentUserIdProvider);
    final unit = ref.read(settingsProvider).weightUnit;
    final repo = ref.read(workoutRepositoryProvider);

    if (uid == null) {
      return ExerciseLogState(
        rows: [_draft()],
        previous: null,
        hadSession: false,
        unit: unit,
      );
    }
    final (existing, previous) = await (
      repo.exerciseDay(uid, args.exerciseId, args.day),
      repo.lastSessionBefore(uid, args.exerciseId, args.day),
    ).wait;

    return ExerciseLogState(
      rows: existing.isEmpty
          ? [_draft()]
          : [
              for (final set in existing)
                _draft(
                  weight: set.weightKg == 0
                      ? ''
                      : formatNumber(unit.fromKg(set.weightKg)),
                  reps: '${set.reps}',
                ),
            ],
      previous: previous,
      hadSession: existing.isNotEmpty,
      unit: unit,
    );
  }

  SetDraft _draft({String weight = '', String reps = ''}) =>
      SetDraft(key: _nextKey++, weight: weight, reps: reps);

  void _edit(List<SetDraft> Function(List<SetDraft> rows) change) {
    final current = state.value;
    if (current == null || current.saving) return;
    state = AsyncData(
      current.copyWith(rows: change(current.rows), dirty: true),
    );
  }

  /// Adds a set, pre-filled with the previous row so the next set is one tap.
  void addSet() => _edit((rows) {
    final last = rows.lastOrNull;
    return [
      ...rows,
      _draft(weight: last?.weight ?? '', reps: last?.reps ?? ''),
    ];
  });

  void removeSet(int key) =>
      _edit((rows) => rows.where((r) => r.key != key).toList());

  void setWeight(int key, String text) => _edit(
    (rows) => [
      for (final r in rows) r.key == key ? r.copyWith(weight: text) : r,
    ],
  );

  void setReps(int key, String text) => _edit(
    (rows) => [
      for (final r in rows) r.key == key ? r.copyWith(reps: text) : r,
    ],
  );

  /// Ticks or unticks a row. Returns whether it is now done. Does not make
  /// the page dirty: nothing to save.
  bool toggleDone(int key) {
    final current = state.value;
    if (current == null) return false;
    var done = false;
    state = AsyncData(
      current.copyWith(
        rows: [
          for (final r in current.rows)
            if (r.key == key) r.copyWith(done: done = !r.done) else r,
        ],
      ),
    );
    return done;
  }

  /// Stores the valid rows (rows without reps are skipped).
  Future<SaveOutcome> save() async {
    final current = state.value;
    final uid = ref.read(currentUserIdProvider);
    if (current == null || uid == null || !current.canSave) {
      return SaveOutcome.failed;
    }

    final sets = <NewSet>[
      for (final row in current.rows)
        if (row.entry.isValid)
          (
            weightKg: current.unit.toKg(row.entry.weight ?? 0),
            reps: row.entry.reps!,
          ),
    ];
    state = AsyncData(current.copyWith(saving: true));
    final repo = ref.read(workoutRepositoryProvider);
    try {
      await repo.saveSession(uid, args.exerciseId, args.day, sets);
    } on Object {
      state = AsyncData(current.copyWith(saving: false));
      return SaveOutcome.failed;
    }
    state = AsyncData(
      current.copyWith(dirty: false, hadSession: sets.isNotEmpty),
    );
    final analytics = ref.read(analyticsProvider);
    if (sets.isNotEmpty) {
      unawaited(
        analytics.log(
          AnalyticsEvent.exerciseLogged(args.exerciseId, sets.length),
        ),
      );
    }
    if (await _hasPr(repo, uid)) {
      unawaited(
        analytics.log(AnalyticsEvent.personalRecord(args.exerciseId)),
      );
      return SaveOutcome.savedWithPr;
    }
    return SaveOutcome.saved;
  }

  Future<bool> _hasPr(WorkoutRepository repo, String uid) async {
    try {
      final history = await repo.watchExercisesUpTo(uid, {
        args.exerciseId,
      }, args.day).first;
      return detectPrs(history, args.day).isNotEmpty;
    } on Object {
      // The sets are saved; a failed check only loses the celebration.
      return false;
    }
  }
}

final AsyncNotifierProviderFamily<
  ExerciseLogController,
  ExerciseLogState,
  ExerciseLogArgs
>
exerciseLogControllerProvider = AsyncNotifierProvider.autoDispose
    .family<ExerciseLogController, ExerciseLogState, ExerciseLogArgs>(
      ExerciseLogController.new,
    );
