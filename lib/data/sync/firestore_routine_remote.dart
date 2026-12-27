import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:primallift/data/sync/firestore_workout_set_remote.dart'
    show decodeCursor, encodeCursor;
import 'package:primallift/data/sync/routine_remote.dart';

/// [RoutineRemote] on Firestore, at `users/{uid}/routines/{id}`. Read by
/// server time like the workout sets (see `FirestoreWorkoutSetRemote`).
class FirestoreRoutineRemote implements RoutineRemote {
  FirestoreRoutineRemote(this._firestore);

  final FirebaseFirestore _firestore;

  /// A Firestore batch holds at most 500 writes.
  static const maxBatch = 500;

  CollectionReference<Map<String, dynamic>> _routines(String uid) =>
      _firestore.collection('users').doc(uid).collection('routines');

  @override
  Future<void> push(String uid, List<RemoteRoutine> routines) async {
    assert(routines.length <= maxBatch, 'split pushes into batches of 500');
    final batch = _firestore.batch();
    for (final routine in routines) {
      batch.set(_routines(uid).doc(routine.id), {
        ...routineToMap(routine),
        'serverUpdatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
  }

  @override
  Future<RoutinePage> pull(
    String uid, {
    required int limit,
    String? cursor,
  }) async {
    var query = _routines(
      uid,
    ).orderBy('serverUpdatedAt').orderBy(FieldPath.documentId).limit(limit);
    final after = decodeCursor(cursor);
    if (after != null) query = query.startAfter([after.time, after.id]);

    final docs = (await query.get()).docs;
    if (docs.isEmpty) return const RoutinePage([], null);
    final last = docs.last;
    return RoutinePage(
      [for (final doc in docs) routineFromMap(doc.data())],
      encodeCursor(last.data()['serverUpdatedAt'] as Timestamp, last.id),
    );
  }
}

/// Firestore fields of [routine], without the server timestamp.
Map<String, Object?> routineToMap(RemoteRoutine routine) => {
  'id': routine.id,
  'userId': routine.userId,
  'name': routine.name,
  'exercises': routine.exercises,
  'createdAt': Timestamp.fromDate(routine.createdAt),
  'updatedAt': Timestamp.fromDate(routine.updatedAt),
  'deletedAt': routine.deletedAt == null
      ? null
      : Timestamp.fromDate(routine.deletedAt!),
};

/// Inverse of [routineToMap]; times are returned in UTC.
RemoteRoutine routineFromMap(Map<String, dynamic> data) => RemoteRoutine(
  id: data['id'] as String,
  userId: data['userId'] as String,
  name: data['name'] as String,
  exercises: List<Object?>.of(data['exercises'] as List? ?? const []),
  createdAt: (data['createdAt'] as Timestamp).toDate().toUtc(),
  updatedAt: (data['updatedAt'] as Timestamp).toDate().toUtc(),
  deletedAt: (data['deletedAt'] as Timestamp?)?.toDate().toUtc(),
);
