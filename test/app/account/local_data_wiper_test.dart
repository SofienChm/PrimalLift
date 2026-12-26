import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/app/account/local_data_wiper.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/profile/fake_profile_photo_store.dart';

void main() {
  test('erases every table, every preference and the photos', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    SharedPreferences.setMockInitialValues({
      'profile_u1': '{}',
      'sync_mark.profile.u1': '{}',
    });
    final prefs = await SharedPreferences.getInstance();
    final photos = FakeProfilePhotoStore();
    await db
        .into(db.syncCursors)
        .insert(
          SyncCursorsCompanion.insert(
            userId: 'u1',
            collection: 'workout_sets',
            cursor: 'c',
          ),
        );

    await LocalDataWiper(db: db, prefs: prefs, photos: photos).wipe();

    expect(await db.select(db.syncCursors).get(), isEmpty);
    expect(prefs.getKeys(), isEmpty);
    expect(photos.deleteAllCalls, 1);
  });
}
