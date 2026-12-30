import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/exercise_filter.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';

/// Text typed in the Library search field.
class LibraryQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  String get query => state;

  set query(String value) => state = value;
}

final libraryQueryProvider = NotifierProvider<LibraryQueryNotifier, String>(
  LibraryQueryNotifier.new,
);

/// The Library's own muscle filter, not shared with the Workout tab.
class LibraryMuscleNotifier extends Notifier<MuscleGroup?> {
  @override
  MuscleGroup? build() => null;

  void toggle(MuscleGroup group) => state = state == group ? null : group;
}

final libraryMuscleProvider =
    NotifierProvider<LibraryMuscleNotifier, MuscleGroup?>(
      LibraryMuscleNotifier.new,
    );

/// Exercises matching the search and the muscle filter.
final libraryExercisesProvider = Provider<AsyncValue<List<Exercise>>>((ref) {
  final query = ref.watch(libraryQueryProvider);
  final muscle = ref.watch(libraryMuscleProvider);
  return ref
      .watch(exercisesProvider)
      .whenData((all) => searchExercises(filterByMuscle(all, muscle), query));
});

/// The two halves of the Library tab.
enum LibraryTab { mine, exercises }

/// Which half of the Library tab is shown; kept while the app runs so the
/// tab comes back as the user left it.
class LibraryTabNotifier extends Notifier<LibraryTab> {
  @override
  LibraryTab build() => LibraryTab.mine;

  LibraryTab get tab => state;

  set tab(LibraryTab value) => state = value;
}

final libraryTabProvider = NotifierProvider<LibraryTabNotifier, LibraryTab>(
  LibraryTabNotifier.new,
);
