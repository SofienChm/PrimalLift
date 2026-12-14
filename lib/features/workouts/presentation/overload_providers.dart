import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderFamily;
import 'package:primallift/features/explore/domain/program.dart';

/// Target of an exercise in the program the user follows; null when none.
///
/// Null by default: Workouts must not depend on Explore's presentation layer
/// (Explore already depends on Workouts), so the app layer overrides this
/// with the active program. See `programTargetOverride`.
final ProviderFamily<ProgramExercise?, String> programTargetProvider =
    Provider.family<ProgramExercise?, String>((ref, exerciseId) => null);
