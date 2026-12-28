import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart'
    show ProviderFamily, StreamProviderFamily;
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/domain/calorie_estimate.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';

/// The user's body weight in kilograms; null when unknown.
///
/// Null by default: Workouts must not depend on Profile's presentation
/// layer, so the app layer overrides this (see `featureLinks`).
final bodyWeightKgProvider = Provider<double?>((ref) => null);

/// Every set of a day, live-updated.
final StreamProviderFamily<List<WorkoutSet>, DateTime> _daySetsProvider =
    StreamProvider.autoDispose.family<List<WorkoutSet>, DateTime>((ref, day) {
      final uid = ref.watch(currentUserIdProvider);
      if (uid == null) return Stream.value(const []);
      return ref.watch(workoutRepositoryProvider).watchDay(uid, day);
    });

/// Estimated calories of a day's workout; null when nothing was logged or
/// the body weight is unknown.
final ProviderFamily<WorkoutEstimate?, DateTime> dayWorkoutEstimateProvider =
    Provider.autoDispose.family<WorkoutEstimate?, DateTime>((ref, day) {
      final rest = ref.watch(settingsProvider.select((s) => s.restSeconds));
      return estimateWorkout(
        sets: ref.watch(_daySetsProvider(day)).value ?? const [],
        bodyWeightKg: ref.watch(bodyWeightKgProvider),
        rest: Duration(seconds: rest),
      );
    });
