import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:primallift/features/routines/data/routine_codec.dart';
import 'package:primallift/features/routines/domain/shared_program.dart';

/// [SharedProgramRepository] on Firestore, at `shared_programs/{code}`.
/// Any signed-in user (guests included) may read one code; nobody may list
/// them, and only the owner may delete (see `firestore.rules`).
class FirestoreSharedProgramRepository implements SharedProgramRepository {
  FirestoreSharedProgramRepository(this._firestore);

  final FirebaseFirestore _firestore;

  /// Raised when the meaning of the document's fields changes.
  static const formatVersion = 1;

  DocumentReference<Map<String, dynamic>> _doc(String code) =>
      _firestore.collection('shared_programs').doc(code);

  @override
  Future<void> publish(String ownerId, SharedProgram program) {
    final doc = _doc(program.code);
    // A transaction, so two people drawing the same code never overwrite
    // each other (the rules also refuse updates).
    return _firestore.runTransaction((tx) async {
      if ((await tx.get(doc)).exists) throw const ShareCodeTakenException();
      tx.set(doc, {
        ...sharedProgramToMap(program, ownerId),
        'createdAt': FieldValue.serverTimestamp(),
      });
    });
  }

  @override
  Future<SharedProgram?> fetch(String code) async {
    final snapshot = await _doc(code).get();
    final data = snapshot.data();
    return data == null ? null : sharedProgramFromMap(code, data);
  }

  @override
  Future<void> delete(String code) => _doc(code).delete();
}

/// Firestore fields of [program], without the server timestamp.
Map<String, Object?> sharedProgramToMap(
  SharedProgram program,
  String ownerId,
) => {
  'code': program.code,
  'ownerId': ownerId,
  'formatVersion': FirestoreSharedProgramRepository.formatVersion,
  'name': program.name,
  'sharerName': program.sharerName,
  'routines': [
    for (final r in program.routines)
      {'name': r.name, 'exercises': routineExercisesToJson(r.exercises)},
  ],
};

/// Inverse of [sharedProgramToMap]. Lenient: the document may come from
/// another app version, so unreadable routines are skipped.
SharedProgram sharedProgramFromMap(String code, Map<String, dynamic> data) {
  final name = data['name'];
  final sharer = data['sharerName'];
  final routines = data['routines'];
  return SharedProgram(
    code: code,
    name: name is String ? name : '',
    sharerName: sharer is String && sharer.isNotEmpty ? sharer : null,
    routines: [
      if (routines is List)
        for (final r in routines)
          if (r is Map && r['name'] is String)
            SharedRoutine(
              name: r['name'] as String,
              exercises: routineExercisesFromJson(r['exercises']),
            ),
    ],
  );
}
