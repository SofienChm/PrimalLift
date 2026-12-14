import 'package:primallift/data/sync/synced_doc.dart';
import 'package:primallift/features/profile/data/local_profile_repository.dart';
import 'package:primallift/features/profile/domain/profile_repository.dart';
import 'package:primallift/features/profile/domain/user_profile.dart';

/// Syncs the profile, except the photo: its file stays on the device until
/// photos move to cloud storage.
class ProfileSyncedDoc implements SyncedDoc {
  ProfileSyncedDoc(this._repo);

  final ProfileRepository _repo;

  @override
  String get kind => LocalProfileRepository.kind;

  @override
  bool get perUser => true;

  @override
  Map<String, Object?>? read(String uid) {
    final json = _repo.load(uid).toJson()..remove('photoFile');
    return json.values.every((v) => v == null) ? null : json;
  }

  @override
  Future<void> write(String uid, Map<String, Object?>? data) {
    final UserProfile remote;
    try {
      remote = data == null ? const UserProfile() : UserProfile.fromJson(data);
    } on Object {
      // Unreadable (e.g. written by a newer app version): keep ours.
      return Future.value();
    }
    final photo = _repo.load(uid).photoFile;
    return _repo.save(uid, remote.copyWith(photoFile: photo));
  }
}
