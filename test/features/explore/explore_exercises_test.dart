import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_card.dart';
import 'package:primallift/features/exercises/presentation/widgets/muscle_filter_carousel.dart';
import 'package:primallift/features/exercises/presentation/widgets/muscle_groups_grid.dart';
import 'package:primallift/features/explore/presentation/widgets/explore_exercises_tab.dart';

import '../exercises/fake_exercise_repository.dart';
import '../library/library_test_app.dart';

Iterable<String> _cardNames(WidgetTester tester) => tester
    .widgetList<ExerciseCard>(find.byType(ExerciseCard))
    .map((c) => c.name);

Future<void> _pump(WidgetTester tester, {FakeExerciseRepository? repo}) =>
    pumpLibraryApp(
      tester,
      home: const Scaffold(body: ExploreExercisesTab()),
      repo: repo,
    );

Finder _group(String name) => find.descendant(
  of: find.byType(SliverMuscleGroupsGrid),
  matching: find.text(name),
);

void main() {
  testWidgets('shows the muscle groups that have exercises', (tester) async {
    await _pump(tester);

    expect(find.text('Muscle groups'), findsOneWidget);
    expect(_group('Chest'), findsOneWidget);
    expect(_group('Back'), findsOneWidget);
    // The fake library has no leg exercise.
    expect(_group('Quadriceps'), findsNothing);
    expect(find.byType(ExerciseCard), findsNothing);
  });

  testWidgets('a muscle group opens its exercises', (tester) async {
    await _pump(tester);

    await tester.tap(_group('Chest'));
    await tester.pumpAndSettle();

    expect(find.text('All exercises'), findsOneWidget);
    expect(_cardNames(tester), ['Bench Press', 'Push-up']);
  });

  testWidgets('the muscle page carousel switches group or shows all', (
    tester,
  ) async {
    await _pump(tester);
    await tester.tap(_group('Chest'));
    await tester.pumpAndSettle();

    Finder chip(String name) => find.descendant(
      of: find.byType(MuscleFilterCarousel),
      matching: find.text(name),
    );
    await tester.tap(chip('Back'));
    await tester.pumpAndSettle();
    expect(_cardNames(tester), ['Cable Row']);

    // Tapping the selected group again shows every exercise.
    await tester.tap(chip('Back'));
    await tester.pumpAndSettle();
    expect(_cardNames(tester), hasLength(3));
  });

  testWidgets('search lists matches across groups and can be cleared', (
    tester,
  ) async {
    await _pump(tester);

    await tester.enterText(find.byType(TextField), 'row');
    await tester.pumpAndSettle();
    expect(_cardNames(tester), ['Cable Row']);
    expect(find.text('Muscle groups'), findsNothing);

    await tester.enterText(find.byType(TextField), 'nothing like this');
    await tester.pumpAndSettle();
    expect(find.text('No exercise matches your search.'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('Muscle groups'), findsOneWidget);
  });

  testWidgets('tapping a result opens the exercise page', (tester) async {
    await _pump(tester);
    await tester.enterText(find.byType(TextField), 'row');
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cable Row'));
    await tester.pumpAndSettle();

    expect(find.text('Muscles worked'), findsOneWidget);
  });

  testWidgets('error state when the library fails to load', (tester) async {
    await _pump(
      tester,
      repo: FakeExerciseRepository(const [], Exception('boom')),
    );

    expect(find.byType(SliverMuscleGroupsGrid), findsNothing);
    expect(find.textContaining('load'), findsWidgets);
  });
}
