import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/app/screen_tracking.dart';
import 'package:primallift/core/analytics/analytics.dart';

import '../../helpers/fake_analytics.dart';

void main() {
  test('screen names drop ids', () {
    expect(screenNameFor('/home'), '/home');
    expect(screenNameFor('/'), '/');
    expect(screenNameFor('/exercise-log/:exerciseId'), '/exercise-log');
    expect(screenNameFor('/routine/:routineId/edit'), '/routine/edit');
  });

  test('every event has a valid Firebase name and plain values', () {
    final events = [
      AnalyticsEvent.updatePopupShown('1.3.0'),
      AnalyticsEvent.updatePopupLater('1.3.0'),
      AnalyticsEvent.updatePopupUpdate('1.3.0'),
      const AnalyticsEvent.guestStart(),
      AnalyticsEvent.signUp('email'),
      AnalyticsEvent.login('email'),
      AnalyticsEvent.guestUpgraded('email'),
      AnalyticsEvent.exerciseLogged('bench_press', 3),
      AnalyticsEvent.personalRecord('bench_press'),
      const AnalyticsEvent.restTimerStarted(),
      AnalyticsEvent.programStarted('fullBody'),
      AnalyticsEvent.routineCreated(4),
      const AnalyticsEvent.routineDeleted(),
      AnalyticsEvent.customProgramCreated(3),
      const AnalyticsEvent.customProgramDeleted(),
      const AnalyticsEvent.healthSyncEnabled(),
      const AnalyticsEvent.healthCaloriesEnabled(),
      const AnalyticsEvent.remindersEnabled(),
      AnalyticsEvent.weeklyGoalSet(3),
    ];
    for (final event in events) {
      expect(event.name, matches(RegExp(r'^[a-z][a-z0-9_]{0,39}$')));
      for (final value in event.parameters.values) {
        expect(value, anyOf(isA<String>(), isA<num>()));
      }
    }
  });

  testWidgets('a screen view per screen shown, ids and queries ignored', (
    tester,
  ) async {
    final analytics = FakeAnalytics();
    final router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(path: '/home', builder: (_, _) => const SizedBox()),
        GoRoute(
          path: '/exercise-log/:exerciseId',
          builder: (_, _) => const SizedBox(),
        ),
      ],
    );
    addTearDown(router.dispose);
    final stop = trackScreens(router, analytics);
    addTearDown(stop);
    await tester.pumpWidget(
      WidgetsApp.router(
        routerConfig: router,
        color: const Color(0xFF000000),
      ),
    );

    router.go('/exercise-log/squat?day=2026-12-28');
    await tester.pumpAndSettle();
    router.go('/exercise-log/squat?day=2026-12-27');
    await tester.pumpAndSettle();
    router.go('/home');
    await tester.pumpAndSettle();

    expect(analytics.screens, ['/home', '/exercise-log', '/home']);
  });
}
