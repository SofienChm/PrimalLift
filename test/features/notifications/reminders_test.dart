import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/notifications/data/local_reminder_repository.dart';
import 'package:primallift/features/notifications/presentation/reminder_host.dart';
import 'package:primallift/features/notifications/presentation/reminder_providers.dart';
import 'package:primallift/features/notifications/presentation/reminders_screen.dart';
import 'package:primallift/features/profile/presentation/widgets/training_card.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/fake_telemetry_gateway.dart';
import 'fake_reminder_scheduler.dart';

/// Wednesday 30 December 2026, 9:00.
final _now = DateTime(2026, 12, 30, 9);

/// Pumps the Training card (inside a [ReminderHost], like the shell) with
/// the reminders screen one tap away.
Future<SharedPreferences> _pump(
  WidgetTester tester,
  FakeReminderScheduler scheduler, {
  Map<String, Object> prefsValues = const {},
  Locale locale = const Locale('en'),
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues(prefsValues);
  final prefs = await SharedPreferences.getInstance();

  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const ReminderHost(
          child: Scaffold(body: SingleChildScrollView(child: TrainingCard())),
        ),
      ),
      GoRoute(path: '/reminders', builder: (_, _) => const RemindersScreen()),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        telemetryGatewayProvider.overrideWithValue(FakeTelemetryGateway()),
        reminderSchedulerProvider.overrideWithValue(scheduler),
        clockProvider.overrideWithValue(() => _now),
      ],
      child: MaterialApp.router(
        locale: locale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return prefs;
}

void main() {
  testWidgets('weekly goal: shows 3 days by default, can be changed', (
    tester,
  ) async {
    final prefs = await _pump(tester, FakeReminderScheduler());

    expect(find.text('TRAINING'), findsOneWidget);
    expect(find.text('3 days a week'), findsOneWidget);
    await tester.tap(find.text('Weekly goal'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('5 days a week'),
      100,
      scrollable: find.descendant(
        of: find.byType(BottomSheet),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.tap(find.text('5 days a week'));
    await tester.pumpAndSettle();

    expect(find.text('5 days a week'), findsOneWidget);
    expect(prefs.getString('app_settings'), contains('"weeklyGoal":5'));
  });

  testWidgets('reminders are off and nothing is scheduled at first', (
    tester,
  ) async {
    final scheduler = FakeReminderScheduler();
    await _pump(tester, scheduler);

    expect(find.text('Off'), findsOneWidget);
    expect(scheduler.calls, isNotEmpty, reason: 'clears stale ones');
    expect(scheduler.scheduled, isEmpty);
    expect(scheduler.permissionRequests, 0);
  });

  testWidgets('turning reminders on asks permission and schedules them', (
    tester,
  ) async {
    final scheduler = FakeReminderScheduler();
    final prefs = await _pump(tester, scheduler);

    await tester.tap(find.text('Workout reminders'));
    await tester.pumpAndSettle();
    expect(find.text('Days'), findsNothing);
    await tester.tap(find.text('Remind me to train'));
    await tester.pumpAndSettle();

    expect(scheduler.permissionRequests, 1);
    expect(find.text('Days'), findsOneWidget);
    expect(scheduler.scheduled.first, DateTime(2026, 12, 30, 18));
    expect(scheduler.scheduled, hasLength(12));
    expect(scheduler.calls.last.text.title, 'Time to train');
    expect(LocalReminderRepository(prefs).load().enabled, isTrue);

    // Adding Sunday schedules more reminders.
    await tester.tap(find.widgetWithText(FilterChip, 'Sun'));
    await tester.pumpAndSettle();
    expect(scheduler.scheduled, hasLength(16));

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Mon, Wed, Fri, Sun · 6:00 PM'), findsOneWidget);
  });

  testWidgets('permission refused: stays off and explains', (tester) async {
    final scheduler = FakeReminderScheduler(grant: false);
    await _pump(tester, scheduler);
    await tester.tap(find.text('Workout reminders'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Remind me to train'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Notifications are blocked for PrimalLift'),
      findsOneWidget,
    );
    expect(find.text('Days'), findsNothing);
    expect(scheduler.scheduled, isEmpty);
  });

  testWidgets('no day picked: warns and schedules nothing', (tester) async {
    final scheduler = FakeReminderScheduler();
    await _pump(
      tester,
      scheduler,
      prefsValues: {
        'workout_reminders':
            '{"enabled":true,"weekdays":[1],"minuteOfDay":1080}',
      },
    );
    expect(scheduler.scheduled, hasLength(4));
    await tester.tap(find.text('Workout reminders'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilterChip, 'Mon'));
    await tester.pumpAndSettle();

    expect(find.text('Pick at least one day.'), findsOneWidget);
    expect(scheduler.scheduled, isEmpty);
  });

  testWidgets('notification text follows the app language', (tester) async {
    final scheduler = FakeReminderScheduler();
    await _pump(
      tester,
      scheduler,
      locale: const Locale('fr'),
      prefsValues: {
        'workout_reminders':
            '{"enabled":true,"weekdays":[5],"minuteOfDay":450}',
      },
    );

    expect(scheduler.calls.last.text.title, "C'est l'heure de s'entraîner");
    expect(scheduler.scheduled.first, DateTime(2027, 1, 1, 7, 30));
    expect(find.text('ven. · 07:30'), findsOneWidget);
  });
}
