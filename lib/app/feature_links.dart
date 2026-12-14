import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/explore/presentation/program_providers.dart';
import 'package:primallift/features/workouts/presentation/overload_providers.dart';

/// Connects features that must not import each other's presentation layer.
/// Applied on the root `ProviderScope`.
final List<Override> featureLinks = [
  // The logger's overload hint needs the active program's targets.
  programTargetProvider.overrideWith((ref, exerciseId) {
    final now = ref.watch(clockProvider)();
    return ref.watch(currentProgramProvider)?.targetFor(exerciseId, now);
  }),
];
