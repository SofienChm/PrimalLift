import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_card.dart';
import 'package:primallift/features/library/presentation/library_screen.dart';

import 'library_test_app.dart';

void main() {
  testWidgets('shows my programs and routines only', (tester) async {
    await pumpLibraryApp(tester, home: const LibraryScreen());

    expect(find.text('Programs and routines you built.'), findsOneWidget);
    expect(find.text('Group your routines into a program'), findsOneWidget);
    expect(find.text('Build your own workout'), findsOneWidget);
    // Exercises moved to Explore > Exercises.
    expect(find.byType(ExerciseCard), findsNothing);
    expect(find.byType(TextField), findsNothing);
    expect(find.byType(SegmentedButton<Object>), findsNothing);
  });
}
