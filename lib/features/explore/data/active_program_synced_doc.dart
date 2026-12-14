import 'package:primallift/data/sync/synced_doc.dart';
import 'package:primallift/features/explore/data/local_active_program_repository.dart';
import 'package:primallift/features/explore/domain/active_program.dart';

/// Syncs the program the user follows; no program is synced as null.
class ActiveProgramSyncedDoc implements SyncedDoc {
  ActiveProgramSyncedDoc(this._repo);

  final ActiveProgramRepository _repo;

  @override
  String get kind => LocalActiveProgramRepository.kind;

  @override
  bool get perUser => true;

  @override
  Map<String, Object?>? read(String uid) => _repo.load(uid)?.toJson();

  @override
  Future<void> write(String uid, Map<String, Object?>? data) {
    final ActiveProgram? remote;
    try {
      remote = data == null ? null : ActiveProgram.fromJson(data);
    } on Object {
      // Unreadable (e.g. written by a newer app version): keep ours.
      return Future.value();
    }
    return _repo.save(uid, remote);
  }
}
