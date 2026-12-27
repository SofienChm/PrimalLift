import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show StreamProviderFamily;
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/data/database/database_provider.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/workouts/data/drift_workout_repository.dart';
import 'package:primallift/features/workouts/domain/pr_detector.dart';
import 'package:primallift/features/workouts/domain/workout_repository.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';
import 'package:primallift/features/workouts/presentation/workout_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

final workoutRepositoryProvider = Provider<WorkoutRepository>(
  (ref) => DriftWorkoutRepository(
    ref.watch(appDatabaseProvider),
    clock: ref.watch(clockProvider),
  ),
);

/// Id of the signed-in user (guests included); null while signed out.
final currentUserIdProvider = Provider<String?>(
  (ref) => ref.watch(authStateProvider.select((a) => a.value?.uid)),
);

/// Exercises logged on the day selected in the calendar, live-updated.
/// Every day (local midnight) the user trained, live-updated.
final trainingDaysProvider = StreamProvider<Set<DateTime>>((ref) {
  final uid = ref.watch(currentUserIdProvider);
  if (uid == null) return Stream.value(const {});
  return ref.watch(workoutRepositoryProvider).watchTrainingDays(uid);
});

final daySessionsProvider = StreamProvider<List<ExerciseSession>>((ref) {
  final uid = ref.watch(currentUserIdProvider);
  if (uid == null) return Stream.value(const []);
  final day = ref.watch(selectedDayProvider);
  return ref
      .watch(workoutRepositoryProvider)
      .watchDay(uid, day)
      .map(groupByExercise);
});

/// Personal records set on the day selected in the calendar, live-updated.
final dayPrsProvider = StreamProvider<List<PersonalRecord>>((ref) {
  final uid = ref.watch(currentUserIdProvider);
  final day = ref.watch(selectedDayProvider);
  // A string key, so only a change in the day's exercises re-subscribes.
  final ids = ref.watch(
    daySessionsProvider.select(
      (s) => (s.value ?? const []).map((e) => e.exerciseId).join(','),
    ),
  );
  if (uid == null || ids.isEmpty) return Stream.value(const []);
  return ref
      .watch(workoutRepositoryProvider)
      .watchExercisesUpTo(uid, ids.split(',').toSet(), day)
      .map((sets) => detectPrs(sets, day));
});

/// Personal records of one exercise on one day, live-updated.
final StreamProviderFamily<
  List<PersonalRecord>,
  ({String exerciseId, DateTime day})
>
exercisePrsProvider = StreamProvider.autoDispose
    .family<List<PersonalRecord>, ({String exerciseId, DateTime day})>((
      ref,
      args,
    ) {
      final uid = ref.watch(currentUserIdProvider);
      if (uid == null) return Stream.value(const []);
      return ref
          .watch(workoutRepositoryProvider)
          .watchExercisesUpTo(uid, {args.exerciseId}, args.day)
          .map((sets) => detectPrs(sets, args.day));
    });

/// "60 kg × 8" in the user's unit.
String formatSet(AppLocalizations l10n, WeightUnit unit, WorkoutSet set) =>
    l10n.logSetSummary(
      formatNumber(unit.fromKg(set.weightKg)),
      unit.symbol,
      set.reps,
    );
