import 'package:primallift/features/routines/domain/shared_program.dart';

/// In-memory cloud of shared programs, keyed by code.
class FakeSharedProgramRepository implements SharedProgramRepository {
  FakeSharedProgramRepository([Map<String, SharedProgram> initial = const {}])
    : docs = {...initial};

  final Map<String, SharedProgram> docs;
  final owners = <String, String>{};

  /// Makes every call fail, like being offline.
  bool offline = false;

  /// The next this many publishes find their code already taken.
  int takenTimes = 0;

  int publishCalls = 0;

  @override
  Future<void> publish(String ownerId, SharedProgram program) async {
    publishCalls++;
    if (offline) throw Exception('offline');
    if (takenTimes > 0 || docs.containsKey(program.code)) {
      if (takenTimes > 0) takenTimes--;
      throw const ShareCodeTakenException();
    }
    docs[program.code] = program;
    owners[program.code] = ownerId;
  }

  @override
  Future<SharedProgram?> fetch(String code) async {
    if (offline) throw Exception('offline');
    return docs[code];
  }

  @override
  Future<void> delete(String code) async {
    if (offline) throw Exception('offline');
    docs.remove(code);
    owners.remove(code);
  }
}
