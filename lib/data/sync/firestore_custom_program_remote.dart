import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:primallift/data/sync/custom_program_remote.dart';
import 'package:primallift/data/sync/firestore_workout_set_remote.dart'
    show decodeCursor, encodeCursor;

/// [CustomProgramRemote] on Firestore, at `users/{uid}/custom_programs/{id}`.
/// Read by server time like the workout sets (see
/// `FirestoreWorkoutSetRemote`).
class FirestoreCustomProgramRemote implements CustomProgramRemote {
  FirestoreCustomProgramRemote(this._firestore);

  final FirebaseFirestore _firestore;

  /// A Firestore batch holds at most 500 writes.
  static const maxBatch = 500;

  CollectionReference<Map<String, dynamic>> _programs(String uid) =>
      _firestore.collection('users').doc(uid).collection('custom_programs');

  @override
  Future<void> push(String uid, List<RemoteCustomProgram> programs) async {
    assert(programs.length <= maxBatch, 'split pushes into batches of 500');
    final batch = _firestore.batch();
    for (final program in programs) {
      batch.set(_programs(uid).doc(program.id), {
        ...customProgramToMap(program),
        'serverUpdatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
  }

  @override
  Future<CustomProgramPage> pull(
    String uid, {
    required int limit,
    String? cursor,
  }) async {
    var query = _programs(
      uid,
    ).orderBy('serverUpdatedAt').orderBy(FieldPath.documentId).limit(limit);
    final after = decodeCursor(cursor);
    if (after != null) query = query.startAfter([after.time, after.id]);

    final docs = (await query.get()).docs;
    if (docs.isEmpty) return const CustomProgramPage([], null);
    final last = docs.last;
    return CustomProgramPage(
      [for (final doc in docs) customProgramFromMap(doc.data())],
      encodeCursor(last.data()['serverUpdatedAt'] as Timestamp, last.id),
    );
  }
}

/// Firestore fields of [program], without the server timestamp.
Map<String, Object?> customProgramToMap(RemoteCustomProgram program) => {
  'id': program.id,
  'userId': program.userId,
  'name': program.name,
  'routineIds': program.routineIds,
  'createdAt': Timestamp.fromDate(program.createdAt),
  'updatedAt': Timestamp.fromDate(program.updatedAt),
  'deletedAt': program.deletedAt == null
      ? null
      : Timestamp.fromDate(program.deletedAt!),
};

/// Inverse of [customProgramToMap]; times are returned in UTC.
RemoteCustomProgram customProgramFromMap(Map<String, dynamic> data) =>
    RemoteCustomProgram(
      id: data['id'] as String,
      userId: data['userId'] as String,
      name: data['name'] as String,
      routineIds: [
        for (final id in data['routineIds'] as List? ?? const [])
          if (id is String) id,
      ],
      createdAt: (data['createdAt'] as Timestamp).toDate().toUtc(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate().toUtc(),
      deletedAt: (data['deletedAt'] as Timestamp?)?.toDate().toUtc(),
    );
