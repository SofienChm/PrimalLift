import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/sync/firestore_doc_remote.dart';
import 'package:primallift/data/sync/synced_doc.dart';

void main() {
  test('a doc survives the round trip to Firestore fields', () {
    final doc = RemoteDoc(
      kind: 'settings',
      data: const {
        'weightUnit': 'lb',
        'homeEquipment': ['dumbbells'],
      },
      updatedAt: DateTime.utc(2026, 12, 10, 9, 0, 0, 1, 2),
    );

    final back = remoteDocFromMap(remoteDocToMap(doc));

    expect(back.kind, 'settings');
    expect(back.data, doc.data);
    expect(back.updatedAt, doc.updatedAt);
  });

  test('no value is stored as a null data field', () {
    final doc = RemoteDoc(
      kind: 'program',
      data: null,
      updatedAt: DateTime.utc(2026, 12, 10),
    );
    final map = remoteDocToMap(doc);

    expect(map.containsKey('data'), isTrue, reason: 'rules require it');
    expect(remoteDocFromMap(map).data, isNull);
  });
}
