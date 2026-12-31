import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show StreamProviderFamily;
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/workouts/domain/exercise_history.dart';
import 'package:primallift/features/workouts/domain/exercise_progress.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';

/// Full history of one exercise, live-updated.
final StreamProviderFamily<ExerciseProgress, String> exerciseProgressProvider =
    StreamProvider.autoDispose.family<ExerciseProgress, String>((
      ref,
      exerciseId,
    ) {
      final uid = ref.watch(currentUserIdProvider);
      if (uid == null) return Stream.value(ExerciseProgress.from(const []));
      final now = ref.watch(clockProvider)();
      return ref
          .watch(workoutRepositoryProvider)
          .watchExercisesUpTo(uid, {exerciseId}, now)
          .map(ExerciseProgress.from);
    });

/// Every training day of one exercise, newest first, live-updated.
final StreamProviderFamily<List<HistoryDay>, String> exerciseHistoryProvider =
    StreamProvider.autoDispose.family<List<HistoryDay>, String>((
      ref,
      exerciseId,
    ) {
      final uid = ref.watch(currentUserIdProvider);
      if (uid == null) return Stream.value(const []);
      final now = ref.watch(clockProvider)();
      return ref
          .watch(workoutRepositoryProvider)
          .watchExercisesUpTo(uid, {exerciseId}, now)
          .map(exerciseHistory);
    });
