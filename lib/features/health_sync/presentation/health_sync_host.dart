import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/health_sync/domain/health_workout.dart';
import 'package:primallift/features/health_sync/presentation/health_sync_providers.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Today's sets, live-updated. Invalidated on app resume, when the day may
/// have changed.
final healthTodaySetsProvider = StreamProvider<List<WorkoutSet>>((ref) {
  final uid = ref.watch(currentUserIdProvider);
  if (uid == null) return Stream.value(const []);
  final now = ref.watch(clockProvider)();
  final today = DateTime(now.year, now.month, now.day);
  return ref.watch(workoutRepositoryProvider).watchDay(uid, today);
});

/// Saves today's training to the health app while [child] is shown, when
/// health sync is on. Waits [debounce] after a change, so saving several
/// exercises in a row writes once.
///
/// Listens through the [ProviderContainer], not the widget: Riverpod pauses
/// a widget's listeners while its route is covered, and sets are saved
/// from the logger, which covers the shell.
class HealthSyncHost extends StatefulWidget {
  const HealthSyncHost({
    required this.child,
    this.debounce = const Duration(seconds: 2),
    super.key,
  });

  final Widget child;
  final Duration debounce;

  @override
  State<HealthSyncHost> createState() => _HealthSyncHostState();
}

class _HealthSyncHostState extends State<HealthSyncHost> {
  late final ProviderContainer _container;
  late final AppLifecycleListener _lifecycle;
  late final ProviderSubscription<bool> _enabled;
  ProviderSubscription<AsyncValue<List<WorkoutSet>>>? _sets;
  Timer? _timer;

  /// Writes run one after another, so an older one never lands last.
  Future<void> _queue = Future.value();

  @override
  void initState() {
    super.initState();
    _container = ProviderScope.containerOf(context, listen: false);
    _lifecycle = AppLifecycleListener(
      onResume: () => _container.invalidate(healthTodaySetsProvider),
    );
    _enabled = _container.listen(
      healthSyncProvider,
      (_, enabled) => _watchSets(enabled: enabled),
      fireImmediately: true,
    );
  }

  /// Today's sets are only watched while health sync is on.
  void _watchSets({required bool enabled}) {
    _sets?.close();
    _sets = enabled
        ? _container.listen(
            healthTodaySetsProvider,
            (_, _) => _schedule(),
            fireImmediately: true,
          )
        : null;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _sets?.close();
    _enabled.close();
    _lifecycle.dispose();
    super.dispose();
  }

  void _schedule() {
    _timer?.cancel();
    _timer = Timer(widget.debounce, _sync);
  }

  void _sync() {
    if (!mounted || !_container.read(healthSyncProvider)) return;
    final sets = _container.read(healthTodaySetsProvider).value;
    if (sets == null) return;
    final repo = _container.read(healthSyncRepositoryProvider);
    final plan = planHealthSync(
      tracked: repo.tracked,
      signature: healthSignature(sets),
      now: _container.read(clockProvider)(),
    );
    if (plan == null) return;
    final gateway = _container.read(healthGatewayProvider);
    final title = AppLocalizations.of(context).healthWorkoutTitle;
    _queue = _queue.then((_) async {
      try {
        final done = switch (plan) {
          WriteHealthWorkout(:final workout) => await gateway.writeWorkout(
            workout,
            title: title,
          ),
          DeleteHealthWorkout(:final day) => await gateway.deleteWorkouts(day),
        };
        // Not done: the next change (or app resume) tries again.
        if (done) await repo.setTracked(plan.next);
      } on Object catch (error) {
        // Health sync is optional: never break the app for it.
        if (kDebugMode) debugPrint('Workout not saved to health: $error');
      }
    });
    unawaited(_queue);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
