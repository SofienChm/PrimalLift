import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/theme/app_theme.dart';
import 'package:primallift/core/widgets/app_dialog.dart';

Future<void> _pump(
  WidgetTester tester,
  Future<void> Function(BuildContext context) onTap,
) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.dark,
      home: Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () => onTap(context),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  // Not pumpAndSettle: a busy spinner never settles.
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

Future<bool?> _confirm(WidgetTester tester) async {
  bool? result;
  await _pump(tester, (context) async {
    result = await showConfirmDialog(
      context,
      title: 'Delete this?',
      body: 'It cannot be undone.',
      confirmLabel: 'Delete',
      cancelLabel: 'Cancel',
      icon: Icons.delete_outline_rounded,
      tone: AppDialogTone.destructive,
    );
  });
  return result;
}

void main() {
  testWidgets('shows icon, title, body and both buttons', (tester) async {
    await _confirm(tester);

    expect(find.byIcon(Icons.delete_outline_rounded), findsOneWidget);
    expect(find.text('Delete this?'), findsOneWidget);
    expect(find.text('It cannot be undone.'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Delete'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Cancel'), findsOneWidget);
  });

  testWidgets('confirm returns true', (tester) async {
    bool? result;
    await _pump(tester, (context) async {
      result = await showConfirmDialog(
        context,
        title: 'T',
        body: 'B',
        confirmLabel: 'Yes',
        cancelLabel: 'No',
      );
    });
    await tester.tap(find.text('Yes'));
    await tester.pumpAndSettle();
    expect(result, isTrue);
    expect(find.byType(AppDialog), findsNothing);
  });

  testWidgets('cancel and tapping outside return false', (tester) async {
    final results = <bool>[];
    Future<void> open(BuildContext context) async {
      results.add(
        await showConfirmDialog(
          context,
          title: 'T',
          body: 'B',
          confirmLabel: 'Yes',
          cancelLabel: 'No',
        ),
      );
    }

    await _pump(tester, open);
    await tester.tap(find.text('No'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();

    expect(results, [false, false]);
  });

  testWidgets('a busy action shows a spinner and cannot be tapped', (
    tester,
  ) async {
    await _pump(
      tester,
      (context) => showAppDialog<void>(
        context,
        builder: (_) => AppDialog(
          title: 'T',
          primary: AppDialogAction(label: 'Go', onPressed: () {}, busy: true),
        ),
      ),
    );

    expect(find.text('Go'), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });
}
