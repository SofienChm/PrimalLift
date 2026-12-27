import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/sync/pending_counts.dart';

void main() {
  test('sums the latest counts once every stream has one', () async {
    final a = StreamController<int>();
    final b = StreamController<int>();
    final values = <int>[];
    final sub = sumOfLatest([a.stream, b.stream]).listen(values.add);

    a.add(2);
    await pumpEventQueue();
    expect(values, isEmpty, reason: 'b has no value yet');

    b.add(0);
    a.add(3);
    b.add(1);
    await pumpEventQueue();
    expect(values, [2, 3, 4]);

    await sub.cancel();
    expect(a.hasListener, isFalse);
    expect(b.hasListener, isFalse);
  });
}
