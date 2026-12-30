import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/achievements/presentation/badges_screen.dart';
import 'package:primallift/features/health_sync/domain/health_workout.dart';
import 'package:primallift/features/health_sync/presentation/health_sync_host.dart';
import 'package:primallift/features/health_sync/presentation/health_sync_providers.dart';
import 'package:primallift/features/health_sync/presentation/health_sync_screen.dart';
import 'package:primallift/features/notifications/presentation/reminder_providers.dart';
import 'package:primallift/features/profile/presentation/widgets/training_card.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/fake_telemetry_gateway.dart';
import '../notifications/fake_reminder_scheduler.dart';
import '../workouts/fake_workout_repository.dart';
import 'fake_health_gateway.dart';

/// Wednesday 30 December 2026, 18:00.
final _now = DateTime(2026, 12, 30, 18);
final _today = DateTime(2026, 12, 30);
const _uid = 'u1';

/// Pumps the Training card inside a [HealthSyncHost] (like the shell), with
/// the health and badges screens one tap away.
Future<SharedPreferences> _pump(
  WidgetTester tester, {
  required FakeHealthGateway gateway,
  FakeWorkoutRepository? workouts,
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();

  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const HealthSyncHost(
          child: Scaffold(body: SingleChildScrollView(child: TrainingCard())),
        ),
        routes: [
          GoRoute(path: 'health', builder: (_, _) => const HealthSyncScreen()),
          GoRoute(path: 'badges', builder: (_, _) => const BadgesScreen()),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        telemetryGatewayProvider.overrideWithValue(FakeTelemetryGateway()),
        reminderSchedulerProvider.overrideWithValue(FakeReminderScheduler()),
        healthGatewayProvider.overrideWithValue(gateway),
        workoutRepositoryProvider.overrideWithValue(
          workouts ?? FakeWorkoutRepository(),
        ),
        currentUserIdProvider.overrideWithValue(_uid),
        clockProvider.overrideWithValue(() => _now),
      ],
      child: MaterialApp.router(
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

Future<void> _openHealth(WidgetTester tester) async {
  await tester.tap(find.text('Health Connect'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('no health app on this phone: no Health tile', (tester) async {
    await _pump(
      tester,
      gateway: FakeHealthGateway(available: HealthAvailability.unsupported),
    );
    expect(find.text('Health Connect'), findsNothing);
    expect(find.text('Badges'), findsOneWidget);
  });

  testWidgets('turning it on asks permission, then saves today', (
    tester,
  ) async {
    final gateway = FakeHealthGateway();
    final workouts = FakeWorkoutRepository();
    final prefs = await _pump(tester, gateway: gateway, workouts: workouts);
    expect(find.text('Off'), findsWidgets);

    await _openHealth(tester);
    expect(find.textContaining('as a strength workout'), findsOne);
    await tester.tap(find.text('Save my workouts'));
    await tester.pumpAndSettle();
    expect(gateway.permissionRequests, 1);
    expect(prefs.getBool('health_sync_enabled'), isTrue);

    // Nothing logged today: nothing written.
    await tester.pump(const Duration(seconds: 3));
    expect(gateway.written, isEmpty);

    await workouts.saveSession(_uid, 'bench', _today, [
      (weightKg: 40, reps: 8),
    ]);
    await tester.pump(const Duration(seconds: 3));
    expect(gateway.written, hasLength(1));
    expect(gateway.written.single.day, _today);
    expect(gateway.written.single.end, _now);

    // Removing every set of today removes the workout.
    await workouts.saveSession(_uid, 'bench', _today, const []);
    await tester.pump(const Duration(seconds: 3));
    expect(gateway.deleted, [_today]);
  });

  testWidgets('saves in a row are written once, after the pause', (
    tester,
  ) async {
    final gateway = FakeHealthGateway();
    final workouts = FakeWorkoutRepository();
    await _pump(tester, gateway: gateway, workouts: workouts);
    await _openHealth(tester);
    await tester.tap(find.text('Save my workouts'));
    await tester.pumpAndSettle();

    await workouts.saveSession(_uid, 'bench', _today, [
      (weightKg: 40, reps: 8),
    ]);
    await tester.pump(const Duration(seconds: 1));
    await workouts.saveSession(_uid, 'squat', _today, [
      (weightKg: 60, reps: 5),
    ]);
    await tester.pump(const Duration(seconds: 3));
    expect(gateway.written, hasLength(1));
  });

  testWidgets('refused: stays off and explains', (tester) async {
    final gateway = FakeHealthGateway(allow: false);
    final prefs = await _pump(tester, gateway: gateway);
    await _openHealth(tester);
    await tester.tap(find.text('Save my workouts'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Health Connect did not allow PrimalLift to save workouts. '
        'You can change this in Health Connect.',
      ),
      findsOneWidget,
    );
    expect(prefs.getBool('health_sync_enabled'), isNot(isTrue));
    final toggle = tester.widget<SwitchListTile>(
      find.byType(SwitchListTile).first,
    );
    expect(toggle.value, isFalse);
  });

  testWidgets('calories: asks to read, separately from workouts', (
    tester,
  ) async {
    final gateway = FakeHealthGateway();
    final prefs = await _pump(tester, gateway: gateway);
    await _openHealth(tester);
    await tester.tap(find.text('Show my calories on Home'));
    await tester.pumpAndSettle();

    expect(gateway.readPermissionRequests, 1);
    expect(gateway.permissionRequests, 0);
    expect(prefs.getBool('health_calories_enabled'), isTrue);
    expect(prefs.getBool('health_sync_enabled'), isNot(isTrue));

    await tester.tap(find.text('Show my calories on Home'));
    await tester.pumpAndSettle();
    expect(prefs.getBool('health_calories_enabled'), isFalse);
  });

  testWidgets('calories refused: stays off and explains', (tester) async {
    final gateway = FakeHealthGateway(allow: false);
    final prefs = await _pump(tester, gateway: gateway);
    await _openHealth(tester);
    await tester.tap(find.text('Show my calories on Home'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Health Connect did not allow PrimalLift to read your calories. '
        'You can change this in Health Connect.',
      ),
      findsOneWidget,
    );
    expect(prefs.getBool('health_calories_enabled'), isNot(isTrue));
  });

  testWidgets('Health Connect missing: offers to install it', (tester) async {
    final gateway = FakeHealthGateway(
      available: HealthAvailability.needsInstall,
    );
    await _pump(tester, gateway: gateway);
    await _openHealth(tester);

    expect(find.byType(SwitchListTile), findsNothing);
    await tester.tap(find.text('Get Health Connect'));
    await tester.pumpAndSettle();
    expect(gateway.installs, 1);
  });

  testWidgets('badges: summary on the card, details on their page', (
    tester,
  ) async {
    final workouts = FakeWorkoutRepository();
    await workouts.saveSession(_uid, 'bench', _today, [
      (weightKg: 40, reps: 8),
    ]);
    await _pump(tester, gateway: FakeHealthGateway(), workouts: workouts);
    expect(find.text('1 of 6 earned'), findsOneWidget);

    await tester.tap(find.text('Badges'));
    await tester.pumpAndSettle();
    expect(find.text('First workout'), findsOneWidget);
    expect(find.text('Earned on Dec 30, 2026'), findsOneWidget);
    expect(find.text('10 workouts'), findsOneWidget);
    expect(find.text('1 / 10 training days'), findsOneWidget);
  });
}
