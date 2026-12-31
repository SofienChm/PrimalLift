import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/routines/data/share_record_store.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';
import 'package:primallift/features/routines/domain/shared_program.dart';
import 'package:primallift/features/routines/presentation/custom_program_detail_screen.dart';

import 'custom_program_test_app.dart';
import 'fake_custom_program_repository.dart';
import 'fake_routine_repository.dart';
import 'fake_shared_program_repository.dart';

FakeRoutineRepository _days() => FakeRoutineRepository([
  FakeRoutineRepository.routine('a', 'Day A', ['bench', 'pushup']),
  FakeRoutineRepository.routine('b', 'Day B', ['row']),
]);

FakeCustomProgramRepository _split() => FakeCustomProgramRepository([
  FakeCustomProgramRepository.program('p1', 'Split', ['a', 'b']),
]);

final _coachPlan = SharedProgram(
  code: 'K7Q2XM',
  name: 'Coach plan',
  sharerName: 'Coach Sam',
  routines: [
    SharedRoutine(
      name: 'Push',
      exercises: [RoutineDraft.defaultTarget('bench')],
    ),
    SharedRoutine(name: 'Pull', exercises: [RoutineDraft.defaultTarget('row')]),
  ],
);

Future<void> _openShareDialog(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Share'));
  await tester.pumpAndSettle();
}

void main() {
  group('Sharing a program', () {
    testWidgets('explains, publishes and opens the share sheet', (
      tester,
    ) async {
      final cloud = FakeSharedProgramRepository();
      final shared = <String>[];
      await pumpCustomProgramApp(
        tester,
        programs: _split(),
        routines: _days(),
        cloud: cloud,
        shared: shared,
        initial: '/custom-program/p1',
      );

      await _openShareDialog(tester);
      expect(find.text('Share this program'), findsOneWidget);
      expect(find.widgetWithText(TextField, 'Sam'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'Coach Sam');
      await tester.tap(find.widgetWithText(FilledButton, 'Share'));
      await tester.pumpAndSettle();

      final code = cloud.docs.keys.single;
      expect(cloud.docs[code]!.sharerName, 'Coach Sam');
      expect(shared.single, contains(code));
      expect(shared.single, contains('"Split"'));
      expect(find.text('Shared · code $code'), findsOneWidget);
    });

    testWidgets('the message holds the program link and the code', (
      tester,
    ) async {
      final cloud = FakeSharedProgramRepository();
      final shared = <String>[];
      await pumpCustomProgramApp(
        tester,
        programs: _split(),
        routines: _days(),
        cloud: cloud,
        shared: shared,
        linkHost: 'primallift-dev.web.app',
        initial: '/custom-program/p1',
      );

      await _openShareDialog(tester);
      await tester.tap(find.widgetWithText(FilledButton, 'Share'));
      await tester.pumpAndSettle();

      final code = cloud.docs.keys.single;
      expect(
        shared.single,
        contains('Open it: https://primallift-dev.web.app/p/$code\n'),
      );
      expect(shared.single, endsWith('enter: $code'));
    });

    testWidgets('an unchanged program reopens the sheet with its code', (
      tester,
    ) async {
      final cloud = FakeSharedProgramRepository();
      final shared = <String>[];
      await pumpCustomProgramApp(
        tester,
        programs: _split(),
        routines: _days(),
        cloud: cloud,
        shared: shared,
        initial: '/custom-program/p1',
      );
      await _openShareDialog(tester);
      await tester.tap(find.widgetWithText(FilledButton, 'Share'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Send again'));
      await tester.pumpAndSettle();

      expect(
        find.text('Share this program'),
        findsNothing,
        reason: 'no dialog',
      );
      expect(cloud.publishCalls, 1);
      expect(shared, hasLength(2));
      expect(shared.last, shared.first);
    });

    testWidgets('a program changed since sharing warns about the new code', (
      tester,
    ) async {
      await pumpCustomProgramApp(
        tester,
        programs: _split(),
        routines: _days(),
        prefs: {
          ShareRecordStore.key:
              '{"p1": {"code": "ABCDEF", "fingerprint": "old"}}',
        },
        initial: '/custom-program/p1',
      );
      expect(find.text('Shared · code ABCDEF'), findsOneWidget);

      await _openShareDialog(tester);
      expect(
        find.textContaining('Sharing makes a new code'),
        findsOneWidget,
      );
    });

    testWidgets('offline sharing shows an error', (tester) async {
      await pumpCustomProgramApp(
        tester,
        programs: _split(),
        routines: _days(),
        cloud: FakeSharedProgramRepository()..offline = true,
        initial: '/custom-program/p1',
      );
      await _openShareDialog(tester);
      await tester.tap(find.widgetWithText(FilledButton, 'Share'));
      await tester.pumpAndSettle();

      expect(
        find.text("Couldn't share. Check your connection and try again."),
        findsOneWidget,
      );
      expect(find.textContaining('Shared · code'), findsNothing);
    });

    testWidgets('guests are invited to create an account', (tester) async {
      final cloud = FakeSharedProgramRepository();
      await pumpCustomProgramApp(
        tester,
        programs: _split(),
        routines: _days(),
        cloud: cloud,
        hasAccount: false,
        initial: '/custom-program/p1',
      );
      await _openShareDialog(tester);

      expect(find.text('Create an account to share'), findsOneWidget);
      await tester.tap(find.text('Create an account'));
      await tester.pumpAndSettle();
      expect(find.text('sign up'), findsOneWidget);
      expect(cloud.publishCalls, 0);
    });

    testWidgets('stop sharing deletes the code after confirming', (
      tester,
    ) async {
      final cloud = FakeSharedProgramRepository({'ABCDEF': _coachPlan});
      await pumpCustomProgramApp(
        tester,
        programs: _split(),
        routines: _days(),
        cloud: cloud,
        prefs: {
          ShareRecordStore.key:
              '{"p1": {"code": "ABCDEF", "fingerprint": "f"}}',
        },
        initial: '/custom-program/p1',
      );

      await tester.tap(find.text('Stop sharing'));
      await tester.pumpAndSettle();
      expect(find.text('Stop sharing this program?'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Stop sharing'));
      await tester.pumpAndSettle();

      expect(cloud.docs, isEmpty);
      expect(find.textContaining('Shared · code'), findsNothing);
    });
  });

  group('Adding from a code', () {
    Future<void> enterCode(WidgetTester tester, String code) async {
      await tester.tap(find.text('Add from code'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), code);
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
    }

    testWidgets('a malformed code is refused in the dialog', (tester) async {
      await pumpCustomProgramApp(
        tester,
        programs: FakeCustomProgramRepository(),
      );
      await enterCode(tester, 'abc');

      expect(find.text('A code has 6 letters and digits.'), findsOneWidget);
    });

    testWidgets('previews the program and adds it to the library', (
      tester,
    ) async {
      final programs = FakeCustomProgramRepository();
      final routines = FakeRoutineRepository();
      await pumpCustomProgramApp(
        tester,
        programs: programs,
        routines: routines,
        cloud: FakeSharedProgramRepository({'K7Q2XM': _coachPlan}),
      );
      await enterCode(tester, 'k7q 2xm');

      expect(find.text('Coach plan'), findsOneWidget);
      expect(find.text('Shared by Coach Sam'), findsOneWidget);
      expect(find.text('1. Push'), findsOneWidget);
      expect(find.text('2. Pull'), findsOneWidget);
      expect(find.text('Bench Press'), findsOneWidget);

      await tester.tap(find.text('Add to my library'));
      await tester.pumpAndSettle();

      expect([for (final r in routines.routines) r.name], ['Push', 'Pull']);
      expect(programs.programs.single.name, 'Coach plan');
      expect(find.byType(CustomProgramDetailScreen), findsOneWidget);
      expect(find.text('Added to your library.'), findsOneWidget);
    });

    testWidgets('an unknown code says so', (tester) async {
      await pumpCustomProgramApp(
        tester,
        programs: FakeCustomProgramRepository(),
        initial: '/library/shared-program/ZZZZZZ',
      );
      expect(
        find.textContaining('No program found for this code'),
        findsOneWidget,
      );
    });

    testWidgets('offline shows an error with a retry', (tester) async {
      final cloud = FakeSharedProgramRepository({'K7Q2XM': _coachPlan})
        ..offline = true;
      await pumpCustomProgramApp(
        tester,
        programs: FakeCustomProgramRepository(),
        cloud: cloud,
        initial: '/library/shared-program/K7Q2XM',
      );
      expect(
        find.text("Couldn't load the program. Check your connection."),
        findsOneWidget,
      );

      cloud.offline = false;
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(find.text('Coach plan'), findsOneWidget);
    });
  });
}
