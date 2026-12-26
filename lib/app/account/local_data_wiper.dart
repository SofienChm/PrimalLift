import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/features/profile/domain/profile_photo_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Erases everything the app keeps on the device, as after a fresh install.
/// Used once the account is deleted: nothing of the user may stay behind.
class LocalDataWiper {
  LocalDataWiper({
    required AppDatabase db,
    required SharedPreferences prefs,
    required ProfilePhotoStore photos,
  }) : _db = db,
       _prefs = prefs,
       _photos = photos;

  final AppDatabase _db;
  final SharedPreferences _prefs;
  final ProfilePhotoStore _photos;

  Future<void> wipe() async {
    await _db.clearAll();
    // Profiles, settings, programs and sync marks; consents too, so the
    // next person on this phone starts opted out.
    await _prefs.clear();
    await _photos.deleteAll();
  }
}
