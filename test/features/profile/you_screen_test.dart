import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/app/app.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/profile/domain/user_profile.dart';
import 'package:primallift/features/profile/presentation/profile_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/fake_telemetry_gateway.dart';
import '../auth/fake_auth_repository.dart';
import '../workouts/fake_workout_repository.dart';
import 'fake_profile_photo_store.dart';

Future<ProviderContainer> _pumpYouTab(
  WidgetTester tester, {
  required AuthUser user,
  PhotoPicker? picker,
}) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      telemetryGatewayProvider.overrideWithValue(FakeTelemetryGateway()),
      // Badges read the training days: no database in widget tests.
      workoutRepositoryProvider.overrideWithValue(FakeWorkoutRepository()),
      authRepositoryProvider.overrideWithValue(
        FakeAuthRepository(initial: user),
      ),
      profilePhotoStoreProvider.overrideWithValue(FakeProfilePhotoStore()),
      photoPickerProvider.overrideWithValue(
        picker ?? (_) async => '/tmp/picked.jpg',
      ),
    ],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: const PrimalLiftApp(),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('You'));
  await tester.pumpAndSettle();
  return container;
}

void main() {
  testWidgets('guest sees the guest card and empty stats', (tester) async {
    await _pumpYouTab(
      tester,
      user: const AuthUser(uid: 'g', isAnonymous: true),
    );

    expect(find.text('Guest'), findsWidgets);
    expect(find.text('Back up your progress'), findsOneWidget);
    expect(find.text('—'), findsNWidgets(3));
  });

  testWidgets('signed-in user sees name, email and saved stats', (
    tester,
  ) async {
    final container = await _pumpYouTab(
      tester,
      user: const AuthUser(uid: 'u', isAnonymous: false, email: 'sam@x.com'),
    );
    await container
        .read(profileProvider.notifier)
        .save(
          const UserProfile(
            displayName: 'Sam Lee',
            heightCm: 180,
            weightKg: 80,
            goal: FitnessGoal.getStronger,
          ),
        );
    await tester.pumpAndSettle();

    expect(find.text('Sam Lee'), findsOneWidget);
    expect(find.text('sam@x.com'), findsOneWidget);
    expect(find.text('SL'), findsOneWidget);
    expect(find.text('Get stronger'), findsOneWidget);
    expect(find.text('80'), findsOneWidget);
    expect(find.text('180'), findsOneWidget);
    expect(find.text('Back up your progress'), findsNothing);
  });

  testWidgets('switching to lb converts the weight tile', (tester) async {
    final container = await _pumpYouTab(
      tester,
      user: const AuthUser(uid: 'u', isAnonymous: false, email: 'a@b.com'),
    );
    await container
        .read(profileProvider.notifier)
        .save(const UserProfile(weightKg: 100));
    await tester.pumpAndSettle();

    // Below the Training card: bring it on screen, then back to the stats.
    await tester.ensureVisible(find.text('lb'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('lb'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('220.5'),
      -300,
      scrollable: find
          .ancestor(of: find.text('lb'), matching: find.byType(Scrollable))
          .first,
    );

    expect(find.text('220.5'), findsOneWidget);
  });

  testWidgets('language picker switches the app to French', (tester) async {
    await _pumpYouTab(
      tester,
      user: const AuthUser(uid: 'u', isAnonymous: false, email: 'a@b.com'),
    );

    // Below the Training card: bring it on screen first.
    await tester.ensureVisible(find.text('System default'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('System default'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Français').last);
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Modifier le profil'),
      -300,
      scrollable: find
          .ancestor(
            of: find.text('Langue'),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('Modifier le profil'), findsOneWidget);
    expect(find.text('Accueil'), findsOneWidget);
  });

  testWidgets('tapping the avatar offers camera and gallery', (tester) async {
    final container = await _pumpYouTab(
      tester,
      user: const AuthUser(uid: 'u', isAnonymous: false, email: 'a@b.com'),
    );
    final handle = tester.ensureSemantics();
    await tester.pump();
    expect(find.bySemanticsLabel('Change profile photo'), findsOneWidget);
    handle.dispose();

    await tester.tap(find.byIcon(Icons.photo_camera_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Take photo'), findsOneWidget);
    expect(find.text('Choose from gallery'), findsOneWidget);
    expect(find.text('Remove photo'), findsNothing);

    await tester.tap(find.text('Choose from gallery'));
    await tester.pumpAndSettle();
    expect(container.read(profileProvider).photoFile, 'u_1.jpg');

    // With a photo, it can be removed.
    await tester.tap(find.byIcon(Icons.photo_camera_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove photo'));
    await tester.pumpAndSettle();
    expect(container.read(profileProvider).photoFile, isNull);
  });

  testWidgets('a failed pick shows a message', (tester) async {
    await _pumpYouTab(
      tester,
      user: const AuthUser(uid: 'u', isAnonymous: false, email: 'a@b.com'),
      picker: (_) async => throw Exception('denied'),
    );

    await tester.tap(find.byIcon(Icons.photo_camera_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Take photo'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining("Couldn't get the photo."),
      findsOneWidget,
    );
  });
}
