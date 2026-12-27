import 'package:primallift/features/workouts/domain/workout_set.dart';

/// A set to store: the weight is already in kilograms.
typedef NewSet = ({double weightKg, int reps});

/// Logged sets of the signed-in user (guests included), stored on the device.
abstract interface class WorkoutRepository {
  /// All sets of [day], live-updated.
  Stream<List<WorkoutSet>> watchDay(String userId, DateTime day);

  /// All sets from [from] to [to] (both days included), live-updated.
  Stream<List<WorkoutSet>> watchRange(
    String userId,
    DateTime from,
    DateTime to,
  );

  /// All sets of [exerciseIds] on [day] and every earlier day, live-updated.
  /// Feeds personal-record detection.
  Stream<List<WorkoutSet>> watchExercisesUpTo(
    String userId,
    Set<String> exerciseIds,
    DateTime day,
  );

  /// Days (local midnight) with at least one live set, live-updated. Feeds
  /// the weekly goal and the streak.
  Stream<Set<DateTime>> watchTrainingDays(String userId);

  /// The sets of [exerciseId] on [day], in order.
  Future<List<WorkoutSet>> exerciseDay(
    String userId,
    String exerciseId,
    DateTime day,
  );

  /// The most recent session of [exerciseId] strictly before [day], or null.
  Future<ExerciseSession?> lastSessionBefore(
    String userId,
    String exerciseId,
    DateTime day,
  );

  /// Replaces the session of [exerciseId] on [day] with [sets] (in order).
  /// An empty list deletes the session.
  Future<void> saveSession(
    String userId,
    String exerciseId,
    DateTime day,
    List<NewSet> sets,
  );
}
