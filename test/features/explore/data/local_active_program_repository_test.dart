import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/explore/data/local_active_program_repository.dart';
import 'package:primallift/features/explore/domain/active_program.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SharedPreferences prefs;
  late LocalActiveProgramRepository repo;
  final program = ActiveProgram(
    programId: 'fullBody',
    startedOn: DateTime(2026, 12, 9),
  );

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    repo = LocalActiveProgramRepository(prefs);
  });

  test('is empty by default', () {
    expect(repo.load('u1'), isNull);
  });

  test('saves, reads back per user, and clears', () async {
    await repo.save('u1', program);
    expect(repo.load('u1'), program);
    expect(repo.load('u2'), isNull);

    await repo.save('u1', null);
    expect(repo.load('u1'), isNull);
  });

  test('unreadable data means no program', () async {
    await prefs.setString('active_program_u1', '{not json');
    expect(repo.load('u1'), isNull);
  });
}
