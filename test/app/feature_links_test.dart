import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/app/feature_links.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/explore/presentation/program_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/overload_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/explore/fake_program_repository.dart';

Future<ProviderContainer> _container({required bool following}) async {
  SharedPreferences.setMockInitialValues({
    if (following)
      'active_program_u1':
          '{"programId":"fullBody","startedOn":"2026-12-07T00:00:00.000"}',
  });
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      currentUserIdProvider.overrideWithValue('u1'),
      programRepositoryProvider.overrideWithValue(FakeProgramRepository()),
      // Wednesday: full body B day.
      clockProvider.overrideWithValue(() => DateTime(2026, 12, 9, 10)),
      ...featureLinks,
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('program targets come from the active program', () async {
    final container = await _container(following: true);

    final bench = container.read(programTargetProvider('bench'))!;
    expect((bench.sets, bench.min, bench.max), (3, 8, 12));
    expect(container.read(programTargetProvider('row'))!.sets, 2);
    expect(container.read(programTargetProvider('squat')), isNull);
  });

  test('no program, no target', () async {
    final container = await _container(following: false);
    expect(container.read(programTargetProvider('bench')), isNull);
  });
}
