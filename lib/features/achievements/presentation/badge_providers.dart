import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/features/achievements/domain/workout_badges.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';

/// Every workout badge, live-updated from the training days.
final workoutBadgesProvider = Provider<List<WorkoutBadge>>(
  (ref) => workoutBadges(ref.watch(trainingDaysProvider).value ?? const {}),
);
