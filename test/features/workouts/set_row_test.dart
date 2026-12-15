import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/workouts/presentation/widgets/set_row.dart';

void main() {
  Future<void> pumpRow(WidgetTester tester) {
    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              SetRow(
                index: 1,
                weight: '',
                reps: '',
                onWeightChanged: (_) {},
                onRepsChanged: (_) {},
                onRemove: () {},
                removeLabel: 'Remove',
                done: false,
                onDone: () {},
                doneLabel: 'Done',
              ),
              const SizedBox(height: 200, child: Text('outside')),
            ],
          ),
        ),
      ),
    );
  }

  // A focused field holds an open text input connection (the keyboard).
  bool fieldFocused(WidgetTester tester) => tester.testTextInput.hasAnyClients;

  testWidgets('tapping the check button hides the keyboard', (tester) async {
    await pumpRow(tester);
    await tester.tap(find.byType(TextField).first);
    await tester.pump();
    expect(fieldFocused(tester), isTrue);

    await tester.tap(find.byTooltip('Done'));
    await tester.pump();
    expect(fieldFocused(tester), isFalse);
  });

  testWidgets('tapping the remove button hides the keyboard', (tester) async {
    await pumpRow(tester);
    await tester.tap(find.byType(TextField).last);
    await tester.pump();
    expect(fieldFocused(tester), isTrue);

    await tester.tap(find.byTooltip('Remove'));
    await tester.pump();
    expect(fieldFocused(tester), isFalse);
  });

  testWidgets('tapping outside hides the keyboard', (tester) async {
    await pumpRow(tester);
    await tester.tap(find.byType(TextField).first);
    await tester.pump();
    expect(fieldFocused(tester), isTrue);

    await tester.tap(find.text('outside'));
    await tester.pump();
    expect(fieldFocused(tester), isFalse);
  });

  testWidgets('moving to the other field keeps the keyboard', (tester) async {
    await pumpRow(tester);
    await tester.tap(find.byType(TextField).first);
    await tester.pump();

    await tester.tap(find.byType(TextField).last);
    await tester.pump();
    expect(fieldFocused(tester), isTrue);
  });
}
