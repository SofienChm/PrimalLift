/// Where a new profile photo comes from.
enum PhotoSource { camera, gallery }

/// Keeps profile photos on the device. Photos are referenced by file name
/// only, because the app's storage folder can move between app updates.
abstract interface class ProfilePhotoStore {
  /// Copies the picked image at [sourcePath] into app storage and returns
  /// the stored file name.
  Future<String> save(String uid, String sourcePath);

  /// Full path of a stored photo, for display.
  Future<String> pathOf(String fileName);

  /// Deletes a stored photo; does nothing when it is already gone.
  Future<void> delete(String fileName);

  /// Deletes every stored photo, of every user of the device.
  Future<void> deleteAll();
}
