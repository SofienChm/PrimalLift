import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';
import 'package:primallift/features/routines/domain/shared_program.dart';
import 'package:primallift/features/routines/presentation/custom_program_providers.dart';
import 'package:primallift/features/routines/presentation/program_sharing_providers.dart';
import 'package:primallift/features/routines/presentation/routine_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/fake_analytics.dart';
import 'fake_custom_program_repository.dart';
import 'fake_routine_repository.dart';
import 'fake_shared_program_repository.dart';

void main() {
  late FakeSharedProgramRepository cloud;
  late FakeRoutineRepository routineRepo;
  late FakeCustomProgramRepository programRepo;
  late FakeAnalytics analytics;
  late ProviderContainer container;

  final routines = [
    FakeRoutineRepository.routine('a', 'Day A', ['bench', 'pushup']),
    FakeRoutineRepository.routine('b', 'Day B', ['row']),
  ];
  final program = FakeCustomProgramRepository.program('p1', 'Split', [
    'a',
    'b',
  ]);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    cloud = FakeSharedProgramRepository();
    routineRepo = FakeRoutineRepository();
    programRepo = FakeCustomProgramRepository();
    analytics = FakeAnalytics();
    container = ProviderContainer(
      overrides: [
        sharedProgramRepositoryProvider.overrideWithValue(cloud),
        routineRepositoryProvider.overrideWithValue(routineRepo),
        customProgramRepositoryProvider.overrideWithValue(programRepo),
        sharedPreferencesProvider.overrideWithValue(prefs),
        currentUserIdProvider.overrideWithValue('u1'),
        analyticsProvider.overrideWithValue(analytics),
      ],
    );
    addTearDown(container.dispose);
  });

  ProgramSharingActions actions() =>
      container.read(programSharingActionsProvider);

  test('sharing publishes a copy and remembers its code', () async {
    expect(actions().needsNewCode(program, routines), isTrue);

    final code = await actions().share(program, routines, sharerName: 'Sam');

    final shared = cloud.docs[code]!;
    expect(cloud.owners[code], 'u1');
    expect(shared.name, 'Split');
    expect(shared.sharerName, 'Sam');
    expect([for (final r in shared.routines) r.name], ['Day A', 'Day B']);
    expect(container.read(shareRecordsProvider)['p1']?.code, code);
    expect(actions().needsNewCode(program, routines), isFalse);
    expect(analytics.events, ['program_shared {routines: 2}']);
  });

  test('an unchanged program keeps its code', () async {
    final first = await actions().share(program, routines);
    final again = await actions().share(program, routines);

    expect(again, first);
    expect(cloud.publishCalls, 1);
  });

  test('a changed program gets a new code; the old one is deleted', () async {
    final first = await actions().share(program, routines);
    final edited = [
      routines.first,
      FakeRoutineRepository.routine('b', 'Day B', ['row', 'bench']),
    ];
    expect(actions().needsNewCode(program, edited), isTrue);

    final second = await actions().share(program, edited);
    await pumpEventQueue();

    expect(second, isNot(first));
    expect(cloud.docs.keys, [second]);
    expect(container.read(shareRecordsProvider)['p1']?.code, second);
  });

  test('a taken code is replaced by another one', () async {
    cloud.takenTimes = 2;
    final code = await actions().share(program, routines);

    expect(cloud.publishCalls, 3);
    expect(cloud.docs.keys, [code]);
  });

  test('gives up after too many taken codes', () async {
    cloud.takenTimes = ProgramSharingActions.maxAttempts;
    await expectLater(
      actions().share(program, routines),
      throwsA(isA<ShareCodeTakenException>()),
    );
    expect(container.read(shareRecordsProvider), isEmpty);
  });

  test('offline sharing fails and records nothing', () async {
    cloud.offline = true;
    await expectLater(actions().share(program, routines), throwsException);
    expect(container.read(shareRecordsProvider), isEmpty);
  });

  test('stopping deletes the code and forgets it', () async {
    final code = await actions().share(program, routines);
    await actions().stopSharing('p1');

    expect(cloud.docs.containsKey(code), isFalse);
    expect(container.read(shareRecordsProvider), isEmpty);
    // Nothing shared: nothing to do.
    await actions().stopSharing('p1');
  });

  test('adding to the library copies routines and the program', () async {
    final shared = SharedProgram(
      code: 'K7Q2XM',
      name: 'Coach plan',
      routines: [
        SharedRoutine(
          name: 'Push',
          exercises: [RoutineDraft.defaultTarget('bench')],
        ),
        SharedRoutine(
          name: 'Pull',
          exercises: [RoutineDraft.defaultTarget('row')],
        ),
      ],
    );

    final id = await actions().addToLibrary(shared);

    final copied = routineRepo.routines;
    expect([for (final r in copied) r.name], ['Push', 'Pull']);
    final created = programRepo.programs.single;
    expect(created.id, id);
    expect(created.name, 'Coach plan');
    expect(created.routineIds, [for (final r in copied) r.id]);
    expect(analytics.events, [
      'routine_created {exercises: 1}',
      'routine_created {exercises: 1}',
      'custom_program_created {routines: 2}',
      'program_imported {routines: 2}',
    ]);
  });
}
