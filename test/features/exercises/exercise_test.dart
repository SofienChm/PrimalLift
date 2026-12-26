import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/exercises/domain/equipment.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/exercise_filter.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';

import 'fake_exercise_repository.dart';

void main() {
  group('localizedName', () {
    const exercise = Exercise(
      id: 'squat',
      name: {'en': 'Squat', 'fr': 'Squat FR'},
      primaryMuscle: MuscleGroup.quadriceps,
    );

    test('uses the requested language', () {
      expect(exercise.localizedName('fr'), 'Squat FR');
    });

    test('falls back to English, then to the id', () {
      expect(exercise.localizedName('de'), 'Squat');
      expect(
        exercise.copyWith(name: const {}).localizedName('fr'),
        'squat',
      );
    });
  });

  test('fromJson reads name map and muscle', () {
    final exercise = Exercise.fromJson(const {
      'id': 'plank',
      'name': {'en': 'Plank'},
      'primaryMuscle': 'abs',
    });

    expect(exercise.primaryMuscle, MuscleGroup.abs);
    expect(exercise.localizedName('en'), 'Plank');
    expect(exercise.equipment, isEmpty);
  });

  test('fromJson reads the equipment list', () {
    final exercise = Exercise.fromJson(const {
      'id': 'incline-curl',
      'name': {'en': 'Incline Curl'},
      'primaryMuscle': 'biceps',
      'equipment': ['dumbbells', 'bench'],
    });

    expect(exercise.equipment, [Equipment.dumbbells, Equipment.bench]);
  });

  group('filterByEquipment', () {
    Exercise make(String id, List<Equipment> equipment) => Exercise(
      id: id,
      name: {'en': id},
      primaryMuscle: MuscleGroup.chest,
      equipment: equipment,
    );

    final exercises = [
      make('push-up', const []),
      make('curl', const [Equipment.dumbbells]),
      make('incline', const [Equipment.dumbbells, Equipment.bench]),
      make('swing', const [Equipment.kettlebell]),
      make('machine', const [Equipment.gym]),
    ];

    List<String> ids(Set<Equipment> owned) =>
        filterByEquipment(exercises, owned).map((e) => e.id).toList();

    test('no equipment keeps bodyweight exercises only', () {
      expect(ids({}), ['push-up']);
    });

    test('needs every piece of equipment of the exercise', () {
      expect(ids({Equipment.dumbbells}), ['push-up', 'curl']);
      expect(
        ids({Equipment.dumbbells, Equipment.bench}),
        ['push-up', 'curl', 'incline'],
      );
      expect(ids({Equipment.bench}), ['push-up']);
    });

    test('gym exercises are never kept', () {
      expect(ids(Equipment.values.toSet()), isNot(contains('machine')));
    });
  });

  test('home options are every equipment but the gym', () {
    expect(Equipment.homeOptions, isNot(contains(Equipment.gym)));
    expect(Equipment.homeOptions, hasLength(Equipment.values.length - 1));
  });

  test('video on R2 is found by exercise id', () {
    expect(
      exerciseVideoPath('bench-press'),
      'exercises/videos/bench-press.mp4',
    );
  });

  test('bundled media is indexed by file name, in any subfolder', () {
    final index = indexExerciseMedia(
      [
        'assets/exercises/images/chest/bench-press.webp',
        'assets/exercises/images/back/chin-up.webp',
        'assets/exercises/images/chest/notes.png',
        'assets/exercises/videos/chest/bench-press.mp4',
        'assets/other/squat.webp',
      ],
      folder: exercisePhotosFolder,
      extension: '.webp',
    );

    expect(index, {
      'bench-press': 'assets/exercises/images/chest/bench-press.webp',
      'chin-up': 'assets/exercises/images/back/chin-up.webp',
    });
  });

  group('filterByMuscle', () {
    test('null returns every exercise', () {
      expect(filterByMuscle(sampleExercises, null), sampleExercises);
    });

    test('keeps only the matching muscle', () {
      final ids = filterByMuscle(
        sampleExercises,
        MuscleGroup.chest,
      ).map((e) => e.id);
      expect(ids, ['bench', 'pushup']);
    });

    test('no match gives an empty list', () {
      expect(filterByMuscle(sampleExercises, MuscleGroup.neck), isEmpty);
    });
  });
}
