import 'package:primallift/data/sync/custom_program_remote.dart';

/// In-memory cloud for custom programs. Every write gets the next "server
/// time" (a counter), and pulls return changes in that order.
class FakeCustomProgramRemote implements CustomProgramRemote {
  final _docs = <String, ({int serverTime, RemoteCustomProgram program})>{};
  int _clock = 0;

  /// Called during a push, after the request was "sent".
  Future<void> Function()? duringPush;

  int pushCalls = 0;

  List<RemoteCustomProgram> get programs => [
    for (final d in _docs.values) d.program,
  ];

  /// A write made by another device.
  void serverWrite(RemoteCustomProgram program) =>
      _docs[program.id] = (serverTime: ++_clock, program: program);

  @override
  Future<void> push(String uid, List<RemoteCustomProgram> programs) async {
    pushCalls++;
    await duringPush?.call();
    programs.forEach(serverWrite);
  }

  @override
  Future<CustomProgramPage> pull(
    String uid, {
    required int limit,
    String? cursor,
  }) async {
    final after = cursor == null ? 0 : int.parse(cursor);
    final changes =
        _docs.values
            .where((d) => d.program.userId == uid && d.serverTime > after)
            .toList()
          ..sort((a, b) => a.serverTime.compareTo(b.serverTime));
    final page = changes.take(limit).toList();
    return CustomProgramPage(
      [for (final d in page) d.program],
      page.isEmpty ? null : '${page.last.serverTime}',
    );
  }
}
