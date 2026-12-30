import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:primallift/app/account/account_link.dart';
import 'package:primallift/app/sync.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/explore/presentation/program_providers.dart';
import 'package:primallift/features/profile/presentation/profile_providers.dart';
import 'package:primallift/features/routines/data/firestore_shared_program_repository.dart';
import 'package:primallift/features/routines/presentation/program_sharing_providers.dart';
import 'package:primallift/features/routines/presentation/routine_providers.dart';
import 'package:primallift/features/workouts/presentation/calorie_providers.dart';
import 'package:primallift/features/workouts/presentation/overload_providers.dart';

/// Connects features that must not import each other's presentation layer.
/// Applied on the root `ProviderScope`.
final List<Override> featureLinks = [
  // The logger's overload hint needs the active program's targets.
  programTargetProvider.overrideWith((ref, exerciseId) {
    final now = ref.watch(clockProvider)();
    return ref.watch(currentProgramProvider)?.targetFor(exerciseId, now);
  }),
  // Opened from a routine, the logger uses that routine's target.
  routineTargetProvider.overrideWith(
    (ref, key) => ref
        .watch(routineByIdProvider(key.routineId))
        .value
        ?.targetFor(key.exerciseId),
  ),
  // Calorie estimates need the body weight from the profile.
  bodyWeightKgProvider.overrideWith(
    (ref) => ref.watch(profileProvider.select((p) => p.weightKg)),
  ),
  // Sharing programs: cloud codes, account users only, profile name offered.
  sharedProgramRepositoryProvider.overrideWith(
    (ref) => FirestoreSharedProgramRepository(ref.watch(firestoreProvider)),
  ),
  canShareProgramsProvider.overrideWith(
    (ref) => ref.watch(
      authStateProvider.select((a) => syncUserId(a.value) != null),
    ),
  ),
  sharerNameSuggestionProvider.overrideWith(
    (ref) => ref.watch(profileProvider.select((p) => p.displayName)),
  ),
  // Delete account and export touch every feature's data.
  accountActionsLink,
];
