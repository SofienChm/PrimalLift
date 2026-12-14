import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/data/sync/doc_sync_marks.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/profile/data/local_profile_photo_store.dart';
import 'package:primallift/features/profile/data/local_profile_repository.dart';
import 'package:primallift/features/profile/domain/profile_photo_store.dart';
import 'package:primallift/features/profile/domain/profile_repository.dart';
import 'package:primallift/features/profile/domain/user_profile.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) {
    final prefs = ref.watch(sharedPreferencesProvider);
    return LocalProfileRepository(prefs, marks: DocSyncMarks(prefs));
  },
);

final profilePhotoStoreProvider = Provider<ProfilePhotoStore>(
  (ref) => LocalProfilePhotoStore(
    getApplicationDocumentsDirectory,
    clock: ref.watch(clockProvider),
  ),
);

/// Opens the camera or the gallery; returns the picked file path, or null
/// when the user cancels.
typedef PhotoPicker = Future<String?> Function(PhotoSource source);

final photoPickerProvider = Provider<PhotoPicker>(
  (ref) => (source) async {
    final file = await ImagePicker().pickImage(
      source: switch (source) {
        PhotoSource.camera => ImageSource.camera,
        PhotoSource.gallery => ImageSource.gallery,
      },
      // An avatar never needs more; keeps the stored file small.
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 85,
    );
    return file?.path;
  },
);

/// The signed-in user's profile. Reloads when the user changes.
class ProfileNotifier extends Notifier<UserProfile> {
  @override
  UserProfile build() {
    final uid = ref.watch(authStateProvider.select((a) => a.value?.uid));
    if (uid == null) return const UserProfile();
    return ref.watch(profileRepositoryProvider).load(uid);
  }

  Future<void> save(UserProfile profile) async {
    final uid = ref.read(authStateProvider).value?.uid;
    state = profile;
    if (uid == null) return;
    await ref.read(profileRepositoryProvider).save(uid, profile);
  }

  /// Lets the user pick a new photo from [source] and keeps it. Returns
  /// false when it failed (e.g. permission denied); a cancel is not a
  /// failure.
  Future<bool> pickPhoto(PhotoSource source) async {
    final uid = ref.read(authStateProvider).value?.uid;
    if (uid == null) return false;
    final store = ref.read(profilePhotoStoreProvider);
    try {
      final picked = await ref.read(photoPickerProvider)(source);
      if (picked == null) return true;
      final name = await store.save(uid, picked);
      final old = state.photoFile;
      await save(state.copyWith(photoFile: name));
      if (old != null) await store.delete(old);
      return true;
    } on Object {
      return false;
    }
  }

  /// Removes the photo; the initials are shown again.
  Future<void> removePhoto() async {
    final old = state.photoFile;
    if (old == null) return;
    await save(state.copyWith(photoFile: null));
    try {
      await ref.read(profilePhotoStoreProvider).delete(old);
    } on Object {
      // The profile no longer points at the file; a leftover is harmless.
    }
  }
}

final profileProvider = NotifierProvider<ProfileNotifier, UserProfile>(
  ProfileNotifier.new,
);

/// Full path of the profile photo, or null when there is none.
final profilePhotoPathProvider = FutureProvider<String?>((ref) async {
  final name = ref.watch(profileProvider.select((p) => p.photoFile));
  if (name == null) return null;
  return ref.watch(profilePhotoStoreProvider).pathOf(name);
});
