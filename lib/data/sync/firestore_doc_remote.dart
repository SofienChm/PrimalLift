import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:primallift/data/sync/firestore_workout_set_remote.dart'
    show decodeCursor, encodeCursor;
import 'package:primallift/data/sync/synced_doc.dart';

/// [DocRemote] on Firestore, at `users/{uid}/state/{kind}`. Changes are read
/// by server time, like workout sets.
class FirestoreDocRemote implements DocRemote {
  FirestoreDocRemote(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _docs(String uid) =>
      _firestore.collection('users').doc(uid).collection('state');

  @override
  Future<void> push(String uid, RemoteDoc doc) => _docs(uid).doc(doc.kind).set({
    ...remoteDocToMap(doc),
    'serverUpdatedAt': FieldValue.serverTimestamp(),
  });

  @override
  Future<DocPullPage> pull(String uid, {String? cursor}) async {
    var query = _docs(
      uid,
    ).orderBy('serverUpdatedAt').orderBy(FieldPath.documentId);
    final after = decodeCursor(cursor);
    if (after != null) query = query.startAfter([after.time, after.id]);

    final docs = (await query.get()).docs;
    if (docs.isEmpty) return const DocPullPage([], null);
    final last = docs.last;
    return DocPullPage(
      [for (final doc in docs) remoteDocFromMap(doc.data())],
      encodeCursor(last.data()['serverUpdatedAt'] as Timestamp, last.id),
    );
  }
}

Map<String, Object?> remoteDocToMap(RemoteDoc doc) => {
  'kind': doc.kind,
  'data': doc.data,
  'updatedAt': Timestamp.fromDate(doc.updatedAt),
};

RemoteDoc remoteDocFromMap(Map<String, dynamic> map) => RemoteDoc(
  kind: map['kind'] as String,
  data: (map['data'] as Map<String, dynamic>?)?.cast<String, Object?>(),
  updatedAt: (map['updatedAt'] as Timestamp).toDate().toUtc(),
);
