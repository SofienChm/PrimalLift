import 'package:primallift/data/sync/workout_set_remote.dart';

/// In-memory cloud. Every write gets the next "server time" (a counter), and
/// pulls return changes in that order, like Firestore's `serverUpdatedAt`.
class FakeWorkoutSetRemote implements WorkoutSetRemote {
  final _docs = <String, ({int serverTime, RemoteWorkoutSet set})>{};
  int _clock = 0;

  /// Thrown by the next push when set.
  Exception? failNextPush;

  /// Called during a push, after the request was "sent".
  Future<void> Function()? duringPush;

  int pushCalls = 0;
  int pulledSets = 0;

  List<RemoteWorkoutSet> get sets => [for (final d in _docs.values) d.set];

  /// A write made by another device.
  void serverWrite(RemoteWorkoutSet set) =>
      _docs[set.id] = (serverTime: ++_clock, set: set);

  @override
  Future<void> push(String uid, List<RemoteWorkoutSet> sets) async {
    pushCalls++;
    final error = failNextPush;
    if (error != null) {
      failNextPush = null;
      throw error;
    }
    await duringPush?.call();
    sets.forEach(serverWrite);
  }

  @override
  Future<PullPage> pull(
    String uid, {
    required int limit,
    String? cursor,
  }) async {
    final after = cursor == null ? 0 : int.parse(cursor);
    final changes =
        _docs.values
            .where((d) => d.set.userId == uid && d.serverTime > after)
            .toList()
          ..sort((a, b) => a.serverTime.compareTo(b.serverTime));
    final page = changes.take(limit).toList();
    pulledSets += page.length;
    return PullPage(
      [for (final d in page) d.set],
      page.isEmpty ? null : '${page.last.serverTime}',
    );
  }
}
