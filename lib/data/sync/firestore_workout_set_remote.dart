import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:primallift/data/sync/workout_set_remote.dart';

/// [WorkoutSetRemote] on Firestore, at `users/{uid}/workout_sets/{id}`.
///
/// Each write also stores `serverUpdatedAt` (server time). Changes are read
/// by that field, not by the client `updatedAt`, so a device with a wrong
/// clock cannot hide its changes from the others.
class FirestoreWorkoutSetRemote implements WorkoutSetRemote {
  FirestoreWorkoutSetRemote(this._firestore);

  final FirebaseFirestore _firestore;

  /// A Firestore batch holds at most 500 writes.
  static const maxBatch = 500;

  CollectionReference<Map<String, dynamic>> _sets(String uid) =>
      _firestore.collection('users').doc(uid).collection('workout_sets');

  @override
  Future<void> push(String uid, List<RemoteWorkoutSet> sets) async {
    assert(sets.length <= maxBatch, 'split pushes into batches of 500');
    final batch = _firestore.batch();
    for (final set in sets) {
      batch.set(_sets(uid).doc(set.id), {
        ...workoutSetToMap(set),
        'serverUpdatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
  }

  @override
  Future<PullPage> pull(
    String uid, {
    required int limit,
    String? cursor,
  }) async {
    var query = _sets(
      uid,
    ).orderBy('serverUpdatedAt').orderBy(FieldPath.documentId).limit(limit);
    final after = decodeCursor(cursor);
    // Ordering by id too means sets written in the same batch (same server
    // time) are never skipped at a page boundary.
    if (after != null) query = query.startAfter([after.time, after.id]);

    final snapshot = await query.get();
    final docs = snapshot.docs;
    if (docs.isEmpty) return const PullPage([], null);
    final last = docs.last;
    return PullPage(
      [for (final doc in docs) workoutSetFromMap(doc.data())],
      encodeCursor(last.data()['serverUpdatedAt'] as Timestamp, last.id),
    );
  }
}

/// Firestore fields of [set], without the server timestamp.
Map<String, Object?> workoutSetToMap(RemoteWorkoutSet set) => {
  'id': set.id,
  'userId': set.userId,
  'exerciseId': set.exerciseId,
  'day': set.day,
  'setIndex': set.setIndex,
  'weightKg': set.weightKg,
  'reps': set.reps,
  'createdAt': Timestamp.fromDate(set.createdAt),
  'updatedAt': Timestamp.fromDate(set.updatedAt),
  'deletedAt': set.deletedAt == null
      ? null
      : Timestamp.fromDate(set.deletedAt!),
};

/// Inverse of [workoutSetToMap]; times are returned in UTC.
RemoteWorkoutSet workoutSetFromMap(Map<String, dynamic> data) =>
    RemoteWorkoutSet(
      id: data['id'] as String,
      userId: data['userId'] as String,
      exerciseId: data['exerciseId'] as String,
      day: data['day'] as String,
      setIndex: (data['setIndex'] as num).toInt(),
      // Firestore returns whole doubles (e.g. 60.0) as ints.
      weightKg: (data['weightKg'] as num).toDouble(),
      reps: (data['reps'] as num).toInt(),
      createdAt: (data['createdAt'] as Timestamp).toDate().toUtc(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate().toUtc(),
      deletedAt: (data['deletedAt'] as Timestamp?)?.toDate().toUtc(),
    );

/// `seconds.nanoseconds.docId`; doc ids are UUIDs, so they contain no dot.
String encodeCursor(Timestamp time, String id) =>
    '${time.seconds}.${time.nanoseconds}.$id';

/// Inverse of [encodeCursor]; null when [cursor] is null or malformed (the
/// next pull then starts over, which is safe: applying a set twice is a no-op).
({Timestamp time, String id})? decodeCursor(String? cursor) {
  if (cursor == null) return null;
  final parts = cursor.split('.');
  if (parts.length != 3) return null;
  final seconds = int.tryParse(parts[0]);
  final nanos = int.tryParse(parts[1]);
  if (seconds == null || nanos == null || parts[2].isEmpty) return null;
  return (time: Timestamp(seconds, nanos), id: parts[2]);
}
