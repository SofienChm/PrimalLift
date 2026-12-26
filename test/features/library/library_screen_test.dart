import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_card.dart';
import 'package:primallift/features/exercises/presentation/widgets/muscle_filter_carousel.dart';
import 'package:primallift/features/library/presentation/library_screen.dart';

import '../exercises/fake_exercise_repository.dart';
import 'library_test_app.dart';

Iterable<String> _cardNames(WidgetTester tester) => tester
    .widgetList<ExerciseCard>(find.byType(ExerciseCard))
    .map((c) => c.name);

void main() {
  testWidgets('lists every exercise', (tester) async {
    await pumpLibraryApp(tester, home: const LibraryScreen());

    expect(find.text('Library'), findsOneWidget);
    expect(_cardNames(tester), ['Bench Press', 'Push-up', 'Cable Row']);
  });

  testWidgets('search filters by name and can be cleared', (tester) async {
    await pumpLibraryApp(tester, home: const LibraryScreen());

    await tester.enterText(find.byType(TextField), 'row');
    await tester.pumpAndSettle();
    expect(_cardNames(tester), ['Cable Row']);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(_cardNames(tester), hasLength(3));
  });

  testWidgets('search and muscle filter combine', (tester) async {
    await pumpLibraryApp(tester, home: const LibraryScreen());

    await tester.tap(
      find.descendant(
        of: find.byType(MuscleFilterCarousel),
        matching: find.text('Chest'),
      ),
    );
    await tester.pumpAndSettle();
    expect(_cardNames(tester), ['Bench Press', 'Push-up']);

    await tester.enterText(find.byType(TextField), 'cable');
    await tester.pumpAndSettle();
    expect(find.byType(ExerciseCard), findsNothing);
    expect(find.text('No exercise matches your search.'), findsOneWidget);
  });

  testWidgets('error state when the library fails to load', (tester) async {
    await pumpLibraryApp(
      tester,
      home: const LibraryScreen(),
      repo: FakeExerciseRepository(const [], Exception('boom')),
    );

    expect(find.byType(ExerciseCard), findsNothing);
    expect(find.textContaining('load'), findsWidgets);
  });

  testWidgets('tapping an exercise opens its page', (tester) async {
    await pumpLibraryApp(tester, home: const LibraryScreen());

    await tester.tap(find.text('Cable Row'));
    await tester.pumpAndSettle();

    expect(find.text('Muscles worked'), findsOneWidget);
  });
}
