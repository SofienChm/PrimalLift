import 'package:primallift/data/sync/routine_remote.dart';

/// In-memory cloud for routines. Every write gets the next "server time" (a
/// counter), and pulls return changes in that order.
class FakeRoutineRemote implements RoutineRemote {
  final _docs = <String, ({int serverTime, RemoteRoutine routine})>{};
  int _clock = 0;

  /// Called during a push, after the request was "sent".
  Future<void> Function()? duringPush;

  int pushCalls = 0;

  List<RemoteRoutine> get routines => [for (final d in _docs.values) d.routine];

  /// A write made by another device.
  void serverWrite(RemoteRoutine routine) =>
      _docs[routine.id] = (serverTime: ++_clock, routine: routine);

  @override
  Future<void> push(String uid, List<RemoteRoutine> routines) async {
    pushCalls++;
    await duringPush?.call();
    routines.forEach(serverWrite);
  }

  @override
  Future<RoutinePage> pull(
    String uid, {
    required int limit,
    String? cursor,
  }) async {
    final after = cursor == null ? 0 : int.parse(cursor);
    final changes =
        _docs.values
            .where((d) => d.routine.userId == uid && d.serverTime > after)
            .toList()
          ..sort((a, b) => a.serverTime.compareTo(b.serverTime));
    final page = changes.take(limit).toList();
    return RoutinePage(
      [for (final d in page) d.routine],
      page.isEmpty ? null : '${page.last.serverTime}',
    );
  }
}
