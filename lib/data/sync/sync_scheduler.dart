import 'dart:async';

/// Decides when to sync: right away when a user is set, shortly after local
/// changes, on demand (e.g. app resumed), and again with a growing delay
/// after a failure (e.g. offline). Never runs two syncs at once.
class SyncScheduler {
  SyncScheduler({
    required Future<void> Function(String uid) sync,
    required Stream<int> Function(String uid) pendingCount,
    this.debounce = const Duration(seconds: 2),
    this.minRetry = const Duration(seconds: 30),
    this.maxRetry = const Duration(minutes: 10),
    this.timeout = const Duration(minutes: 1),
    void Function(Object error, StackTrace stack)? onError,
  }) : _sync = sync,
       _pendingCount = pendingCount,
       _onError = onError;

  final Future<void> Function(String uid) _sync;
  final Stream<int> Function(String uid) _pendingCount;
  final void Function(Object error, StackTrace stack)? _onError;

  /// Wait after a local change, so a burst of edits is uploaded at once.
  final Duration debounce;
  final Duration minRetry;
  final Duration maxRetry;

  /// A sync that hangs (e.g. a write waiting for the network) counts as a
  /// failure, so later syncs are not blocked. Rows stay pending until a
  /// sync confirms them, and uploading one twice is harmless.
  final Duration timeout;

  String? _uid;
  StreamSubscription<int>? _pendingSub;
  Timer? _debounceTimer;
  Timer? _retryTimer;
  int _failures = 0;
  bool _running = false;
  bool _runAgain = false;
  bool _disposed = false;
  Completer<void>? _idle;

  /// While held, nothing syncs; the latest user set is applied on release.
  bool _held = false;
  String? _heldUid;

  /// Sets the user to sync, or null to stop (guest or signed out).
  void setUser(String? uid) {
    if (_held) {
      _heldUid = uid;
      return;
    }
    if (uid == _uid || _disposed) return;
    _stop();
    _uid = uid;
    if (uid == null) return;
    _pendingSub = _pendingCount(uid).listen((count) {
      if (count > 0) _schedule(debounce);
    });
    unawaited(_run());
  }

  /// Syncs now (or right after the running sync), if a user is set.
  void requestSync() {
    if (_uid != null && !_disposed) unawaited(_run());
  }

  /// Syncs after [debounce], so a burst of edits is uploaded at once.
  void requestSoon() {
    if (_uid != null && !_disposed) _schedule(debounce);
  }

  /// Stops syncing until [release] and waits for a running sync to end, so
  /// nothing is uploaded while the account is being deleted.
  Future<void> hold() async {
    if (!_held) {
      _held = true;
      _heldUid = _uid;
      _stop();
      _uid = null;
      _runAgain = false;
    }
    await _idle?.future;
  }

  /// Ends a [hold]: syncs again for the latest user set meanwhile.
  void release() {
    if (!_held) return;
    _held = false;
    setUser(_heldUid);
    _heldUid = null;
  }

  void dispose() {
    _disposed = true;
    _stop();
    _uid = null;
  }

  void _stop() {
    unawaited(_pendingSub?.cancel());
    _pendingSub = null;
    _debounceTimer?.cancel();
    _retryTimer?.cancel();
    _failures = 0;
  }

  void _schedule(Duration delay) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(delay, () => unawaited(_run()));
  }

  Future<void> _run() async {
    final uid = _uid;
    if (uid == null) return;
    if (_running) {
      _runAgain = true;
      return;
    }
    _running = true;
    _idle = Completer<void>();
    _retryTimer?.cancel();
    try {
      await _sync(uid).timeout(timeout);
      _failures = 0;
    } on Object catch (error, stack) {
      _onError?.call(error, stack);
      // The user may have changed while the sync ran; retry only for the
      // current one.
      if (_uid == uid && !_disposed) {
        _retryTimer = Timer(_retryDelay(_failures++), () => unawaited(_run()));
      }
    } finally {
      _running = false;
      _idle?.complete();
      _idle = null;
    }
    if (_runAgain) {
      _runAgain = false;
      await _run();
    }
  }

  Duration _retryDelay(int failures) {
    final delay = minRetry * (1 << (failures.clamp(0, 10)));
    return delay > maxRetry ? maxRetry : delay;
  }
}
