import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/app/account/data_export.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/features/explore/domain/active_program.dart';
import 'package:primallift/features/profile/domain/user_profile.dart';
import 'package:primallift/features/settings/domain/app_settings.dart';

WorkoutSet _set(
  String id, {
  String day = '2026-12-20',
  String exercise = 'bench',
  int index = 1,
  DateTime? deletedAt,
}) => WorkoutSet(
  id: id,
  userId: 'u1',
  exerciseId: exercise,
  day: day,
  setIndex: index,
  weightKg: 60,
  reps: 8,
  createdAt: DateTime.utc(2026, 12, 20),
  updatedAt: DateTime.utc(2026, 12, 21),
  deletedAt: deletedAt,
  pendingSync: false,
);

void main() {
  Map<String, Object?> build({List<WorkoutSet> sets = const []}) =>
      buildDataExport(
        exportedAt: DateTime.utc(2026, 12, 26, 9),
        userId: 'u1',
        email: 'a@b.c',
        profile: const UserProfile(displayName: 'Sam', photoFile: 'x.jpg'),
        settings: const AppSettings(weightUnit: WeightUnit.lb),
        activeProgram: ActiveProgram(
          programId: 'fullBody',
          startedOn: DateTime(2026, 12, 7),
        ),
        sets: sets,
      );

  test('includes account, profile, settings and program', () {
    final data = build();

    expect(data['formatVersion'], exportFormatVersion);
    expect(data['exportedAt'], '2026-12-26T09:00:00.000Z');
    expect(data['account'], {'userId': 'u1', 'email': 'a@b.c'});
    final profile = data['profile']! as Map<String, Object?>;
    expect(profile['displayName'], 'Sam');
    expect(profile['hasPhoto'], isTrue);
    expect(profile.containsKey('photoFile'), isFalse);
    expect((data['settings']! as Map)['weightUnit'], 'lb');
    expect((data['activeProgram']! as Map)['programId'], 'fullBody');
  });

  test('lists live sets in kg, in day, exercise and set order', () {
    final data = build(
      sets: [
        _set('c', day: '2026-12-21'),
        _set('b', exercise: 'squat'),
        _set('gone', deletedAt: DateTime.utc(2026, 12, 22)),
        _set('a2', index: 2),
        _set('a1'),
      ],
    );

    final sets = (data['workoutSets']! as List).cast<Map<String, Object?>>();
    expect(sets.map((s) => s['id']), ['a1', 'a2', 'b', 'c']);
    expect(sets.first, {
      'id': 'a1',
      'day': '2026-12-20',
      'exerciseId': 'bench',
      'setIndex': 1,
      'weightKg': 60.0,
      'reps': 8,
      'createdAt': '2026-12-20T00:00:00.000Z',
      'updatedAt': '2026-12-21T00:00:00.000Z',
    });
    expect(data['units'], {'weight': 'kg', 'length': 'cm'});
  });
}
