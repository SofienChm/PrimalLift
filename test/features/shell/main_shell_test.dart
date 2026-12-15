import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/app/app.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/shell/presentation/widgets/glass_nav_bar.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/settings_prefs.dart';
import '../auth/fake_auth_repository.dart';
import '../workouts/fake_workout_repository.dart';

Future<void> _pumpApp(WidgetTester tester, FakeAuthRepository repo) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues(languageChosenPrefs);
  final prefs = await SharedPreferences.getInstance();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(repo),
        sharedPreferencesProvider.overrideWithValue(prefs),
        // Home reads the week's sets: keep the test off the real database.
        workoutRepositoryProvider.overrideWithValue(FakeWorkoutRepository()),
      ],
      child: const PrimalLiftApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  const guest = AuthUser(uid: 'g', isAnonymous: true);

  testWidgets('signed-in user sees the 5 tabs, starting on Home', (
    tester,
  ) async {
    await _pumpApp(tester, FakeAuthRepository(initial: guest));

    for (final label in ['Home', 'Explore', 'Workout', 'Library', 'You']) {
      expect(
        find.descendant(
          of: find.byType(GlassNavBar),
          matching: find.text(label),
        ),
        findsOneWidget,
      );
    }
    expect(find.text('Follow a program'), findsOneWidget);
  });

  testWidgets('tapping tabs switches screens', (tester) async {
    await _pumpApp(tester, FakeAuthRepository(initial: guest));

    await tester.tap(find.text('You'));
    await tester.pumpAndSettle();
    expect(find.text('Guest session'), findsOneWidget);

    await tester.tap(find.text('Library'));
    await tester.pumpAndSettle();
    expect(find.text('Coming soon'), findsOneWidget);
    expect(find.text('Guest session'), findsNothing);
  });

  testWidgets('signed-out user sees welcome, not the tabs', (tester) async {
    await _pumpApp(tester, FakeAuthRepository());

    expect(find.byType(GlassNavBar), findsNothing);
    expect(find.text('Get started'), findsOneWidget);
  });
}
