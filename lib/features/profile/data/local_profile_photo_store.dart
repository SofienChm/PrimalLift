import 'dart:io';

import 'package:primallift/features/profile/domain/profile_photo_store.dart';

/// Stores profile photos in a `profile_photos` folder of the app's private
/// storage. Never uploaded: cloud backup comes with profile sync.
class LocalProfilePhotoStore implements ProfilePhotoStore {
  LocalProfilePhotoStore(this._baseDir, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final Future<Directory> Function() _baseDir;
  final DateTime Function() _clock;

  Future<Directory> _folder() async =>
      Directory('${(await _baseDir()).path}/profile_photos');

  @override
  Future<String> save(String uid, String sourcePath) async {
    final folder = await _folder();
    await folder.create(recursive: true);
    // A new name per photo, so the old picture is never served from the
    // image cache after a change.
    final name = '${uid}_${_clock().millisecondsSinceEpoch}.jpg';
    await File(sourcePath).copy('${folder.path}/$name');
    return name;
  }

  @override
  Future<String> pathOf(String fileName) async =>
      '${(await _folder()).path}/$fileName';

  @override
  Future<void> delete(String fileName) async {
    final file = File(await pathOf(fileName));
    if (file.existsSync()) await file.delete();
  }

  @override
  Future<void> deleteAll() async {
    final folder = await _folder();
    if (folder.existsSync()) await folder.delete(recursive: true);
  }
}
