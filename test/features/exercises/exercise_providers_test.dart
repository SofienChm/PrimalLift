import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';

import 'fake_exercise_repository.dart';

void main() {
  ProviderContainer setup() {
    final container = ProviderContainer(
      overrides: [
        exerciseRepositoryProvider.overrideWithValue(FakeExerciseRepository()),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  test('toggle selects a muscle, then clears it', () {
    final container = setup();
    final notifier = container.read(muscleFilterProvider.notifier);

    expect(container.read(muscleFilterProvider), isNull);
    notifier.toggle(MuscleGroup.back);
    expect(container.read(muscleFilterProvider), MuscleGroup.back);
    notifier.toggle(MuscleGroup.chest);
    expect(container.read(muscleFilterProvider), MuscleGroup.chest);
    notifier.toggle(MuscleGroup.chest);
    expect(container.read(muscleFilterProvider), isNull);
  });

  test('filtered list follows the selected muscle', () async {
    final container = setup();
    await container.read(exercisesProvider.future);

    List<String>? ids() => container
        .read(filteredExercisesProvider)
        .value
        ?.map((e) => e.id)
        .toList();

    expect(ids(), ['bench', 'pushup', 'row']);
    container.read(muscleFilterProvider.notifier).toggle(MuscleGroup.back);
    expect(ids(), ['row']);
  });
}
