import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show StreamProviderFamily;
import 'package:primallift/features/workouts/domain/day_summary.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';

/// Exercises logged on a day, as a sorted comma-separated key, so the
/// summary only re-subscribes when that list changes.
final StreamProviderFamily<String, DateTime> _dayExerciseKeyProvider =
    StreamProvider.autoDispose.family<String, DateTime>((ref, day) {
      final uid = ref.watch(currentUserIdProvider);
      if (uid == null) return Stream.value('');
      return ref
          .watch(workoutRepositoryProvider)
          .watchDay(uid, day)
          .map(
            (sets) => (sets.map((s) => s.exerciseId).toSet().toList()..sort())
                .join(','),
          )
          .distinct();
    });

/// Summary of one training day, live-updated.
final StreamProviderFamily<DaySummary, DateTime> daySummaryProvider =
    StreamProvider.autoDispose.family<DaySummary, DateTime>((ref, day) async* {
      final uid = ref.watch(currentUserIdProvider);
      final key = await ref.watch(_dayExerciseKeyProvider(day).future);
      if (uid == null || key.isEmpty) {
        yield DaySummary.from(const <WorkoutSet>[], day);
        return;
      }
      yield* ref
          .watch(workoutRepositoryProvider)
          .watchExercisesUpTo(uid, key.split(',').toSet(), day)
          .map((history) => DaySummary.from(history, day));
    });
