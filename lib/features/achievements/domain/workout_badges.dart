/// Training-day counts that earn a badge, decided by the product owner.
const workoutMilestones = [1, 10, 25, 50, 100, 250];

/// A workout-count badge: reach [milestone] training days.
class WorkoutBadge {
  const WorkoutBadge({
    required this.milestone,
    required this.progress,
    this.earnedOn,
  });

  /// Training days needed.
  final int milestone;

  /// Training days so far, capped at [milestone].
  final int progress;

  /// The training day that reached [milestone]; null until earned.
  final DateTime? earnedOn;

  bool get earned => earnedOn != null;
}

/// Every workout badge, in milestone order, from the days the user trained
/// (any local day with a logged set). Derived, never stored: deleting a
/// day's sets can take a badge back.
List<WorkoutBadge> workoutBadges(Set<DateTime> trainingDays) {
  final days = trainingDays.toList()..sort();
  return [
    for (final milestone in workoutMilestones)
      WorkoutBadge(
        milestone: milestone,
        progress: days.length < milestone ? days.length : milestone,
        earnedOn: days.length >= milestone ? days[milestone - 1] : null,
      ),
  ];
}
