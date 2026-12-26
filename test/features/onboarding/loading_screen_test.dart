import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/onboarding/presentation/loading_screen.dart';

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  bool reduceMotion = false,
}) async {
  final container = ProviderContainer();
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MediaQuery(
        data: MediaQueryData(disableAnimations: reduceMotion),
        child: const MaterialApp(home: LoadingScreen()),
      ),
    ),
  );
  return container;
}

void main() {
  testWidgets('marks the splash done once the arc is drawn', (tester) async {
    final container = await _pump(tester);
    expect(container.read(splashDoneProvider), isFalse);

    await tester.pump(LoadingScreen.duration ~/ 2);
    expect(container.read(splashDoneProvider), isFalse);

    await tester.pump(LoadingScreen.duration);
    expect(container.read(splashDoneProvider), isTrue);
  });

  testWidgets('reduced motion skips the animation', (tester) async {
    final container = await _pump(tester, reduceMotion: true);
    await tester.pump();
    expect(container.read(splashDoneProvider), isTrue);
  });

  test('the reveal grows from nothing to the whole arc', () {
    const size = Size(100, 100);
    final empty = ArcRevealClipper(0).getClip(size);
    final full = ArcRevealClipper(1).getClip(size);

    // Right of the center (3 o'clock) is mid-arc.
    const right = Offset(85, 50);
    expect(empty.contains(right), isFalse);
    expect(full.contains(right), isTrue);
    // The dot, on the left below the middle, is only revealed at the end.
    const dot = Offset(15, 62);
    expect(ArcRevealClipper(0.5).getClip(size).contains(dot), isFalse);
    expect(full.contains(dot), isTrue);
    // The empty top-left part of the circle is never revealed.
    expect(full.contains(const Offset(20, 20)), isFalse);
  });
}
