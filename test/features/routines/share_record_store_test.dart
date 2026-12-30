import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/routines/data/share_record_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('writes, reads and removes records per program', () async {
    SharedPreferences.setMockInitialValues({});
    final store = ShareRecordStore(await SharedPreferences.getInstance());

    expect(store.readAll(), isEmpty);
    await store.write(
      'p1',
      const ShareRecord(code: 'K7Q2XM', fingerprint: 'f1'),
    );
    await store.write(
      'p2',
      const ShareRecord(code: 'ABCDEF', fingerprint: 'f2'),
    );
    expect(store.read('p1')?.code, 'K7Q2XM');
    expect(store.read('p2')?.fingerprint, 'f2');

    await store.write('p1', null);
    expect(store.read('p1'), isNull);
    expect(store.readAll().keys, ['p2']);
  });

  test('unreadable stored text reads as nothing shared', () async {
    SharedPreferences.setMockInitialValues({
      ShareRecordStore.key: 'not json',
    });
    final store = ShareRecordStore(await SharedPreferences.getInstance());
    expect(store.readAll(), isEmpty);

    SharedPreferences.setMockInitialValues({
      ShareRecordStore.key:
          '{"p1": {"code": 3}, "p2": {"code": "A", "fingerprint": "f"}}',
    });
    final again = ShareRecordStore(await SharedPreferences.getInstance());
    expect(again.readAll().keys, ['p2']);
  });
}
