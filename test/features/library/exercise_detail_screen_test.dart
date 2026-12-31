import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/exercises/domain/equipment.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/exercise_guide.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';

import '../exercises/fake_exercise_repository.dart';
import 'library_test_app.dart';

const _bench = Exercise(
  id: 'bench',
  name: {'en': 'Bench Press', 'fr': 'Développé couché'},
  primaryMuscle: MuscleGroup.chest,
  equipment: [Equipment.gym],
);

const _guide = ExerciseGuide(
  secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.shoulders],
  steps: {
    'en': ['Lie on the bench.', 'Lower the bar.', 'Press it up.'],
    'fr': ['Allongez-vous.', 'Descendez la barre.', 'Poussez.'],
  },
  tips: {
    'en': ['Keep your feet flat.', 'Control the bar.'],
    'fr': ['Gardez les pieds au sol.', 'Contrôlez la barre.'],
  },
);

FakeExerciseRepository _repo({bool withGuide = true}) => FakeExerciseRepository(
  const [_bench],
  null,
  withGuide ? const {'bench': _guide} : const {},
);

/// The About tab's list (the tab bar and tab view scroll too).
final Finder _about = find
    .descendant(of: find.byType(ListView), matching: find.byType(Scrollable))
    .first;

void main() {
  testWidgets('shows muscles, equipment, steps and tips', (tester) async {
    await pumpLibraryApp(
      tester,
      home: const SizedBox(),
      repo: _repo(),
      initialLocation: '/exercise/bench',
    );

    expect(find.text('Bench Press'), findsOneWidget);
    for (final text in [
      'Chest',
      'Triceps',
      'Shoulders',
      'Gym machines',
      'How to do it',
      'Lie on the bench.',
      'Press it up.',
      'Tips',
      'Control the bar.',
    ]) {
      await tester.scrollUntilVisible(find.text(text), 100, scrollable: _about);
      expect(find.text(text), findsOneWidget, reason: text);
    }
  });

  testWidgets('French texts in French', (tester) async {
    await pumpLibraryApp(
      tester,
      home: const SizedBox(),
      repo: _repo(),
      initialLocation: '/exercise/bench',
      locale: const Locale('fr'),
    );

    expect(find.text('Développé couché'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Descendez la barre.'),
      100,
      scrollable: _about,
    );
    expect(find.text('Descendez la barre.'), findsOneWidget);
  });

  testWidgets('no guide yet: says so, still shows muscles', (tester) async {
    await pumpLibraryApp(
      tester,
      home: const SizedBox(),
      repo: _repo(withGuide: false),
      initialLocation: '/exercise/bench',
    );

    expect(find.text('Chest'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Instructions for this exercise are coming soon.'),
      100,
      scrollable: _about,
    );
    expect(find.text('How to do it'), findsNothing);
  });

  testWidgets('log and progress buttons open their pages', (tester) async {
    await pumpLibraryApp(
      tester,
      home: const SizedBox(),
      repo: _repo(),
      initialLocation: '/exercise/bench',
    );

    await tester.tap(find.text('Log this exercise'));
    await tester.pumpAndSettle();
    expect(find.text('log bench'), findsOneWidget);
  });

  testWidgets('opened from the logger: no log button', (tester) async {
    await pumpLibraryApp(
      tester,
      home: const SizedBox(),
      repo: _repo(),
      initialLocation: '/exercise/bench?from=log',
    );

    expect(find.text('Log this exercise'), findsNothing);
  });

  testWidgets('About, History and Progress tabs', (tester) async {
    await pumpLibraryApp(
      tester,
      home: const SizedBox(),
      repo: _repo(),
      initialLocation: '/exercise/bench',
    );

    expect(find.text('About'), findsOneWidget);
    expect(find.text('Muscles worked'), findsOneWidget);

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('history bench'), findsOneWidget);

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('progress bench'), findsOneWidget);
    // Logging stays one tap away on every tab.
    expect(find.text('Log this exercise'), findsOneWidget);
  });

  testWidgets('unknown exercise shows an error', (tester) async {
    await pumpLibraryApp(
      tester,
      home: const SizedBox(),
      repo: _repo(),
      initialLocation: '/exercise/nope',
    );

    expect(find.text('Log this exercise'), findsNothing);
    expect(find.textContaining('load'), findsWidgets);
  });
}
