import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/sync/sync_scheduler.dart';

/// Timers are real but tiny: tests wait for events, not for wall time.
void main() {
  late List<String> calls;
  late StreamController<int> pending;
  late Future<void> Function(String uid) onSync;
  late SyncScheduler scheduler;

  SyncScheduler build({Duration timeout = const Duration(seconds: 5)}) =>
      SyncScheduler(
        sync: (uid) {
          calls.add(uid);
          return onSync(uid);
        },
        pendingCount: (_) => pending.stream,
        debounce: const Duration(milliseconds: 1),
        minRetry: const Duration(milliseconds: 1),
        maxRetry: const Duration(milliseconds: 4),
        timeout: timeout,
      );

  setUp(() {
    calls = [];
    pending = StreamController<int>.broadcast();
    onSync = (_) async {};
    scheduler = build();
  });
  tearDown(() async {
    scheduler.dispose();
    await pending.close();
  });

  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 30));

  test('syncs as soon as an account user is set', () async {
    scheduler.setUser('u1');
    await settle();

    expect(calls, ['u1']);
  });

  test('a guest or signed-out user is never synced', () async {
    scheduler
      ..setUser(null)
      ..requestSync();
    pending.add(3);
    await settle();

    expect(calls, isEmpty);
  });

  test('local changes trigger a sync; zero pending does not', () async {
    scheduler.setUser('u1');
    await settle();

    pending.add(0);
    await settle();
    expect(calls, hasLength(1));

    pending.add(2);
    await settle();
    expect(calls, hasLength(2));
  });

  test('retries after a failure until it succeeds', () async {
    var failures = 2;
    onSync = (_) async {
      if (failures-- > 0) throw Exception('offline');
    };
    final errors = <Object>[];
    scheduler = SyncScheduler(
      sync: (uid) {
        calls.add(uid);
        return onSync(uid);
      },
      pendingCount: (_) => pending.stream,
      minRetry: const Duration(milliseconds: 1),
      maxRetry: const Duration(milliseconds: 4),
      onError: (e, _) => errors.add(e),
    )..setUser('u1');
    await settle();

    expect(calls, hasLength(3));
    expect(errors, hasLength(2));
  });

  test(
    'never runs two syncs at once; a request during a sync runs after',
    () async {
      final gate = Completer<void>();
      var running = 0;
      var maxRunning = 0;
      onSync = (_) async {
        running++;
        maxRunning = running > maxRunning ? running : maxRunning;
        if (calls.length == 1) await gate.future;
        running--;
      };

      scheduler.setUser('u1');
      await settle();
      scheduler
        ..requestSync()
        ..requestSync();
      gate.complete();
      await settle();

      expect(calls, hasLength(2), reason: 'requests are merged into one');
      expect(maxRunning, 1);
    },
  );

  test('a hanging sync times out and is retried', () async {
    final hang = Completer<void>();
    onSync = (_) => calls.length == 1 ? hang.future : Future.value();
    scheduler = build(timeout: const Duration(milliseconds: 5))..setUser('u1');
    await settle();

    expect(calls.length, greaterThanOrEqualTo(2));
  });

  test('requestSoon merges a burst of edits into one sync', () async {
    scheduler.setUser('u1');
    await settle();

    scheduler
      ..requestSoon()
      ..requestSoon()
      ..requestSoon();
    await settle();

    expect(calls, hasLength(2));
  });

  test('signing out stops the sync', () async {
    scheduler
      ..setUser('u1')
      ..setUser(null);
    await settle();
    final before = calls.length;

    pending.add(1);
    scheduler.requestSync();
    await settle();

    expect(calls.length, before);
  });

  group('hold', () {
    test('waits for the running sync and blocks new ones', () async {
      final gate = Completer<void>();
      onSync = (_) => gate.future;
      scheduler.setUser('u1');
      await settle();

      var held = false;
      final holding = scheduler.hold().then((_) => held = true);
      await settle();
      expect(held, isFalse, reason: 'a sync is still running');

      gate.complete();
      await holding;
      onSync = (_) async {};
      scheduler
        ..requestSync()
        ..setUser('u2');
      pending.add(2);
      await settle();

      expect(calls, ['u1']);
    });

    test('release syncs the latest user set during the hold', () async {
      scheduler.setUser('u1');
      await settle();
      await scheduler.hold();
      scheduler
        ..setUser(null)
        ..setUser('u2')
        ..release();
      await settle();

      expect(calls, ['u1', 'u2']);
    });

    test('release after a hold with no change resumes the same user', () async {
      scheduler.setUser('u1');
      await settle();
      await scheduler.hold();
      scheduler.release();
      await settle();

      expect(calls, ['u1', 'u1']);
    });
  });
}
