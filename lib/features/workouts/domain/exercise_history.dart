import 'package:primallift/features/workouts/domain/pr_detector.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';

/// The sets of one exercise on one training day, for its History tab.
class HistoryDay {
  HistoryDay({
    required this.day,
    required List<WorkoutSet> sets,
    required Set<String> prSetIds,
  }) : sets = List.unmodifiable(sets),
       prSetIds = Set.unmodifiable(prSetIds);

  /// Local midnight.
  final DateTime day;

  /// In logging order.
  final List<WorkoutSet> sets;

  /// Ids of the sets that were a personal record that day.
  final Set<String> prSetIds;
}

/// Every training day of one exercise, newest first, from its live [sets]
/// (any order). A set is marked when it beat every earlier day
/// (`detectPrs`).
List<HistoryDay> exerciseHistory(Iterable<WorkoutSet> sets) {
  final all = sets.toList(growable: false);
  final byDay = <DateTime, List<WorkoutSet>>{};
  for (final set in all) {
    final day = DateTime(set.day.year, set.day.month, set.day.day);
    byDay.putIfAbsent(day, () => []).add(set);
  }
  final days = byDay.keys.toList()..sort((a, b) => b.compareTo(a));
  return [
    for (final day in days)
      HistoryDay(
        day: day,
        sets: byDay[day]!..sort((a, b) => a.setIndex.compareTo(b.setIndex)),
        prSetIds: {for (final pr in detectPrs(all, day)) pr.set.id},
      ),
  ];
}
