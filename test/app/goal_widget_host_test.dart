import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/app/goal_widget_host.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/goal_widget/domain/goal_widget_content.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/workouts/fake_workout_repository.dart';

class _FakeGateway implements GoalWidgetGateway {
  final List<GoalWidgetContent> published = [];
  int clears = 0;

  @override
  Future<void> publish(GoalWidgetContent content) async =>
      published.add(content);

  @override
  Future<void> clear() async => clears++;
}

/// Wednesday 30 December 2026.
final _today = DateTime(2026, 12, 30);

void main() {
  testWidgets('publishes the week, again when it changes, never twice', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final gateway = _FakeGateway();
    final workouts = FakeWorkoutRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          goalWidgetGatewayProvider.overrideWithValue(gateway),
          workoutRepositoryProvider.overrideWithValue(workouts),
          currentUserIdProvider.overrideWithValue('u1'),
          clockProvider.overrideWithValue(() => DateTime(2026, 12, 30, 9)),
        ],
        child: const MaterialApp(
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          home: GoalWidgetHost(child: SizedBox()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(gateway.published, hasLength(1));
    expect(gateway.published.last.weekStart, '2026-12-28');
    expect(gateway.published.last.title, 'Weekly goal');
    expect(gateway.published.last.progressNow, '0 / 3 days this week');

    await workouts.saveSession('u1', 'bench', _today, [
      (weightKg: 40, reps: 8),
    ]);
    await tester.pumpAndSettle();
    expect(gateway.published.last.progressNow, '1 / 3 days this week');
    final count = gateway.published.length;

    // Another set the same day: same week, nothing new to show.
    await workouts.saveSession('u1', 'squat', _today, [
      (weightKg: 60, reps: 5),
    ]);
    await tester.pumpAndSettle();
    expect(gateway.published, hasLength(count));
  });
}
