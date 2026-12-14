import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/profile/domain/user_profile.dart';
import 'package:primallift/features/profile/presentation/profile_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/fake_auth_repository.dart';

Future<ProviderContainer> _container(FakeAuthRepository auth) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      authRepositoryProvider.overrideWithValue(auth),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  const user = AuthUser(uid: 'u1', isAnonymous: false, email: 'a@b.com');

  test('profile is saved per user and survives a new container', () async {
    final auth = FakeAuthRepository(initial: user);
    final container = await _container(auth);
    container.listen(authStateProvider, (_, _) {});
    await container.read(authStateProvider.future);

    await container
        .read(profileProvider.notifier)
        .save(
          const UserProfile(
            displayName: 'Sam',
            heightCm: 180,
            weightKg: 80,
            goal: FitnessGoal.buildMuscle,
            gender: Gender.male,
          ),
        );

    final prefs = await SharedPreferences.getInstance();
    final second = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(initial: user),
        ),
      ],
    );
    addTearDown(second.dispose);
    second.listen(authStateProvider, (_, _) {});
    await second.read(authStateProvider.future);

    final loaded = second.read(profileProvider);
    expect(loaded.displayName, 'Sam');
    expect(loaded.weightKg, 80);
    expect(loaded.goal, FitnessGoal.buildMuscle);
  });

  test('a different user does not see the profile', () async {
    final auth = FakeAuthRepository(initial: user);
    final container = await _container(auth);
    container.listen(authStateProvider, (_, _) {});
    await container.read(authStateProvider.future);
    await container
        .read(profileProvider.notifier)
        .save(const UserProfile(displayName: 'Sam'));

    await auth.signOut();
    await auth.signInAsGuest();
    await container.pump();

    expect(container.read(profileProvider).displayName, isNull);
  });

  test('ageAt handles birthdays that have not happened yet', () {
    final profile = UserProfile(birthDate: DateTime(2000, 6, 15));

    expect(profile.ageAt(DateTime(2026, 6, 14)), 25);
    expect(profile.ageAt(DateTime(2026, 6, 15)), 26);
    expect(const UserProfile().ageAt(DateTime(2026)), isNull);
  });
}
