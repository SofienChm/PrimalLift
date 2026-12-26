import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/profile/data/local_profile_photo_store.dart';

void main() {
  late Directory root;
  late LocalProfilePhotoStore store;

  setUp(() {
    root = Directory.systemTemp.createTempSync('photos_test');
    store = LocalProfilePhotoStore(
      () async => root,
      clock: () => DateTime.utc(2026, 12, 9),
    );
  });

  tearDown(() => root.deleteSync(recursive: true));

  test('save copies the picked file and returns its name', () async {
    final picked = File('${root.path}/picked.jpg')..writeAsBytesSync([1, 2]);

    final name = await store.save('u1', picked.path);

    expect(name, 'u1_${DateTime.utc(2026, 12, 9).millisecondsSinceEpoch}.jpg');
    final stored = File(await store.pathOf(name));
    expect(stored.path, contains('profile_photos'));
    expect(stored.readAsBytesSync(), [1, 2]);
  });

  test('delete removes the photo and ignores a missing one', () async {
    final picked = File('${root.path}/picked.jpg')..writeAsBytesSync([1]);
    final name = await store.save('u1', picked.path);

    await store.delete(name);
    expect(File(await store.pathOf(name)).existsSync(), isFalse);
    await store.delete(name);
  });

  test('deleteAll removes the folder and ignores a missing one', () async {
    final picked = File('${root.path}/picked.jpg')..writeAsBytesSync([1]);
    final name = await store.save('u1', picked.path);

    await store.deleteAll();
    expect(File(await store.pathOf(name)).existsSync(), isFalse);
    expect(picked.existsSync(), isTrue, reason: 'only app photos go');
    await store.deleteAll();
  });
}
