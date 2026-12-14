import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/features/exercises/domain/equipment.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/exercises/presentation/widgets/muscle_filter_carousel.dart';
import 'package:primallift/features/home_workout/presentation/home_equipment_screen.dart';
import 'package:primallift/features/home_workout/presentation/home_workout_screen.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../exercises/fake_exercise_repository.dart';

const _exercises = [
  Exercise(
    id: 'push-up',
    name: {'en': 'Push-up'},
    primaryMuscle: MuscleGroup.chest,
  ),
  Exercise(
    id: 'curl',
    name: {'en': 'Dumbbell Curl'},
    primaryMuscle: MuscleGroup.biceps,
    equipment: [Equipment.dumbbells],
  ),
  Exercise(
    id: 'incline',
    name: {'en': 'Incline Press'},
    primaryMuscle: MuscleGroup.chest,
    equipment: [Equipment.dumbbells, Equipment.bench],
  ),
  Exercise(
    id: 'machine',
    name: {'en': 'Machine Fly'},
    primaryMuscle: MuscleGroup.chest,
    equipment: [Equipment.gym],
  ),
];

Finder _save() => find.widgetWithText(FilledButton, 'Show my exercises');

bool _saveEnabled(WidgetTester tester) =>
    tester.widget<FilledButton>(_save()).onPressed != null;

bool _ticked(WidgetTester tester, String label) =>
    tester
        .widget<CheckboxListTile>(
          find.widgetWithText(CheckboxListTile, label),
        )
        .value ??
    false;

Future<void> _pump(
  WidgetTester tester, {
  Map<String, Object> prefsValues = const {},
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues(prefsValues);
  final prefs = await SharedPreferences.getInstance();

  final router = GoRouter(
    initialLocation: '/home-workout',
    routes: [
      GoRoute(
        path: '/home-workout',
        builder: (context, state) => const HomeWorkoutScreen(),
      ),
      GoRoute(
        path: '/home-workout/equipment',
        builder: (context, state) => const HomeEquipmentScreen(),
      ),
      GoRoute(
        path: '/exercise-log/:exerciseId',
        builder: (context, state) =>
            Text('log ${state.pathParameters['exerciseId']}'),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        exerciseRepositoryProvider.overrideWithValue(
          FakeExerciseRepository(_exercises),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('first visit asks for equipment before showing exercises', (
    tester,
  ) async {
    await _pump(tester);

    expect(find.text('What do you have at home?'), findsOneWidget);
    expect(find.text('Push-up'), findsNothing);
    expect(_saveEnabled(tester), isFalse);
  });

  testWidgets('"No equipment" and owned equipment exclude each other', (
    tester,
  ) async {
    await _pump(tester);

    await tester.tap(find.text('Dumbbells'));
    await tester.pump();
    expect(_ticked(tester, 'Dumbbells'), isTrue);
    expect(_saveEnabled(tester), isTrue);

    await tester.tap(find.text('No equipment'));
    await tester.pump();
    expect(_ticked(tester, 'No equipment'), isTrue);
    expect(_ticked(tester, 'Dumbbells'), isFalse);

    await tester.tap(find.text('Kettlebell'));
    await tester.pump();
    expect(_ticked(tester, 'No equipment'), isFalse);
  });

  testWidgets('no equipment shows bodyweight exercises and is saved', (
    tester,
  ) async {
    await _pump(tester);

    await tester.tap(find.text('No equipment'));
    await tester.pump();
    await tester.tap(_save());
    await tester.pumpAndSettle();

    expect(find.text('Push-up'), findsOneWidget);
    expect(find.text('Dumbbell Curl'), findsNothing);
    expect(find.text('Machine Fly'), findsNothing);
    expect(find.text('No equipment'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('app_settings'), contains('"homeEquipment":[]'));
  });

  testWidgets('saved equipment opens straight to its exercises', (
    tester,
  ) async {
    await _pump(
      tester,
      prefsValues: {'app_settings': '{"homeEquipment":["dumbbells"]}'},
    );

    expect(find.text('What do you have at home?'), findsNothing);
    expect(find.text('Push-up'), findsOneWidget);
    expect(find.text('Dumbbell Curl'), findsOneWidget);
    expect(find.text('Incline Press'), findsNothing);
    expect(find.text('Machine Fly'), findsNothing);
  });

  testWidgets('changing equipment updates the list', (tester) async {
    await _pump(
      tester,
      prefsValues: {'app_settings': '{"homeEquipment":["dumbbells"]}'},
    );

    await tester.tap(find.text('Change'));
    await tester.pumpAndSettle();
    expect(find.text('Your equipment'), findsOneWidget);
    expect(_ticked(tester, 'Dumbbells'), isTrue);

    await tester.tap(find.text('Bench or chair'));
    await tester.pump();
    await tester.tap(_save());
    await tester.pumpAndSettle();

    expect(find.text('Dumbbells · Bench or chair'), findsOneWidget);
    expect(find.text('Incline Press'), findsOneWidget);
  });

  testWidgets('muscle filter narrows the list and shows an empty message', (
    tester,
  ) async {
    await _pump(
      tester,
      prefsValues: {'app_settings': '{"homeEquipment":[]}'},
    );

    await tester.tap(
      find.descendant(
        of: find.byType(MuscleFilterCarousel),
        matching: find.text('Biceps'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Push-up'), findsNothing);
    expect(
      find.text('No exercises for this muscle with your equipment.'),
      findsOneWidget,
    );
  });

  testWidgets('tapping an exercise opens the set logger', (tester) async {
    await _pump(
      tester,
      prefsValues: {'app_settings': '{"homeEquipment":[]}'},
    );

    await tester.tap(find.text('Push-up'));
    await tester.pumpAndSettle();

    expect(find.text('log push-up'), findsOneWidget);
  });
}
