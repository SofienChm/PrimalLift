import 'dart:async';

/// Live total of several pending-change counts: emits once every stream
/// has given a first value, then on each change of any of them.
Stream<int> sumOfLatest(List<Stream<int>> counts) {
  late final StreamController<int> controller;
  final latest = List<int?>.filled(counts.length, null);
  final subs = <StreamSubscription<int>>[];

  void emit() {
    if (latest.any((c) => c == null)) return;
    controller.add(latest.fold<int>(0, (sum, c) => sum + c!));
  }

  controller = StreamController<int>(
    onListen: () {
      for (final (i, stream) in counts.indexed) {
        subs.add(
          stream.listen((count) {
            latest[i] = count;
            emit();
          }, onError: controller.addError),
        );
      }
    },
    onCancel: () => Future.wait([for (final s in subs) s.cancel()]),
  );
  return controller.stream;
}
