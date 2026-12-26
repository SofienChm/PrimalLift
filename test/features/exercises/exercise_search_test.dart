import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/exercise_filter.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';

const _all = [
  Exercise(
    id: 'bench',
    name: {'en': 'Bench Press', 'fr': 'Développé couché'},
    primaryMuscle: MuscleGroup.chest,
  ),
  Exercise(
    id: 'pull-up',
    name: {'en': 'Pull-up', 'fr': 'Traction'},
    primaryMuscle: MuscleGroup.back,
  ),
  Exercise(
    id: 'incline-db',
    name: {'en': 'Incline Dumbbell Press', 'fr': 'Développé incliné haltères'},
    primaryMuscle: MuscleGroup.chest,
  ),
];

List<String> _ids(String query) =>
    searchExercises(_all, query).map((e) => e.id).toList();

void main() {
  test('an empty or blank query keeps everything', () {
    expect(_ids(''), ['bench', 'pull-up', 'incline-db']);
    expect(_ids('   '), ['bench', 'pull-up', 'incline-db']);
  });

  test('matches English or French names, any case', () {
    expect(_ids('BENCH'), ['bench']);
    expect(_ids('traction'), ['pull-up']);
  });

  test('ignores accents and hyphens', () {
    expect(_ids('developpe'), ['bench', 'incline-db']);
    expect(_ids('pull up'), ['pull-up']);
  });

  test('every word must match, in any order', () {
    expect(_ids('press incline'), ['incline-db']);
    expect(_ids('press squat'), isEmpty);
  });

  test('foldForSearch lowers case and removes accents', () {
    expect(foldForSearch('Écarté Œuf-Ça'), 'ecarte oeuf ca');
  });
}
