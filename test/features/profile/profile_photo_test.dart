import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/profile/data/local_profile_repository.dart';
import 'package:primallift/features/profile/domain/profile_photo_store.dart';
import 'package:primallift/features/profile/presentation/profile_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/fake_auth_repository.dart';
import 'fake_profile_photo_store.dart';

Future<(ProviderContainer, FakeProfilePhotoStore, SharedPreferences)> _setup(
  PhotoPicker picker,
) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final store = FakeProfilePhotoStore();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      authRepositoryProvider.overrideWithValue(
        FakeAuthRepository(
          initial: const AuthUser(uid: 'u1', isAnonymous: true),
        ),
      ),
      profilePhotoStoreProvider.overrideWithValue(store),
      photoPickerProvider.overrideWithValue(picker),
    ],
  );
  addTearDown(container.dispose);
  // Keep the auth stream alive and let it deliver the user.
  container
    ..listen(authStateProvider, (_, _) {})
    ..listen(profileProvider, (_, _) {});
  await container.read(authStateProvider.future);
  return (container, store, prefs);
}

void main() {
  test('a picked photo is stored and saved in the profile', () async {
    PhotoSource? asked;
    final (container, store, prefs) = await _setup((source) async {
      asked = source;
      return '/tmp/picked.jpg';
    });

    final ok = await container
        .read(profileProvider.notifier)
        .pickPhoto(PhotoSource.gallery);

    expect(ok, isTrue);
    expect(asked, PhotoSource.gallery);
    expect(container.read(profileProvider).photoFile, 'u1_1.jpg');
    expect(LocalProfileRepository(prefs).load('u1').photoFile, 'u1_1.jpg');
    expect(
      await container.read(profilePhotoPathProvider.future),
      '/photos/u1_1.jpg',
    );
  });

  test('a new photo replaces and deletes the old one', () async {
    final (container, store, _) = await _setup((_) async => '/tmp/p.jpg');
    final notifier = container.read(profileProvider.notifier);

    await notifier.pickPhoto(PhotoSource.camera);
    await notifier.pickPhoto(PhotoSource.camera);

    expect(container.read(profileProvider).photoFile, 'u1_2.jpg');
    expect(store.deleted, ['u1_1.jpg']);
  });

  test('cancelling keeps the current photo', () async {
    final (container, store, _) = await _setup((_) async => null);

    final ok = await container
        .read(profileProvider.notifier)
        .pickPhoto(PhotoSource.camera);

    expect(ok, isTrue);
    expect(container.read(profileProvider).photoFile, isNull);
    expect(store.saved, isEmpty);
  });

  test('a picker error (e.g. permission denied) reports a failure', () async {
    final (container, _, _) = await _setup(
      (_) async => throw Exception('camera_access_denied'),
    );

    final ok = await container
        .read(profileProvider.notifier)
        .pickPhoto(PhotoSource.camera);

    expect(ok, isFalse);
    expect(container.read(profileProvider).photoFile, isNull);
  });

  test('removing the photo clears it and deletes the file', () async {
    final (container, store, _) = await _setup((_) async => '/tmp/p.jpg');
    final notifier = container.read(profileProvider.notifier);
    await notifier.pickPhoto(PhotoSource.gallery);

    await notifier.removePhoto();

    expect(container.read(profileProvider).photoFile, isNull);
    expect(store.deleted, ['u1_1.jpg']);
    expect(await container.read(profilePhotoPathProvider.future), isNull);
  });
}
