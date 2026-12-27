import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/workouts/domain/overload_advisor.dart';
import 'package:primallift/features/workouts/domain/pr_detector.dart';
import 'package:primallift/features/workouts/presentation/exercise_log_controller.dart';
import 'package:primallift/features/workouts/presentation/overload_providers.dart';
import 'package:primallift/features/workouts/presentation/rest_timer_controller.dart';
import 'package:primallift/features/workouts/presentation/widgets/exercise_log_body.dart';
import 'package:primallift/features/workouts/presentation/widgets/rest_alerts_prompt.dart';
import 'package:primallift/features/workouts/presentation/widgets/rest_timer_bar.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Full-screen page where the user logs the sets (weight × reps) of one
/// exercise on one day. A page rather than a popup: it holds several inputs
/// with the keyboard open, the previous session, and works with system back.
class ExerciseLogScreen extends ConsumerWidget {
  const ExerciseLogScreen({
    required this.exerciseId,
    required this.day,
    this.routineId,
    super.key,
  });

  final String exerciseId;
  final DateTime day;

  /// The routine the logger was opened from; its target then replaces the
  /// active program's one.
  final String? routineId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final args = (exerciseId: exerciseId, day: day);
    final exercise = ref.watch(exerciseByIdProvider(exerciseId)).value;
    final log = ref.watch(exerciseLogControllerProvider(args));
    final controller = ref.read(exerciseLogControllerProvider(args).notifier);
    final language = Localizations.localeOf(context).languageCode;
    final dirty = log.value?.dirty ?? false;
    // Badges match rows only while they still show the saved sets.
    final prSets = dirty
        ? const <int>{}
        : {
            for (final pr
                in ref.watch(exercisePrsProvider(args)).value ??
                    const <PersonalRecord>[])
              pr.set.setIndex,
          };

    Future<void> save() async {
      final messenger = ScaffoldMessenger.of(context);
      final outcome = await controller.save();
      messenger.showSnackBar(
        SnackBar(
          content: Text(switch (outcome) {
            SaveOutcome.failed => l10n.logSaveError,
            SaveOutcome.saved => l10n.logSaved,
            SaveOutcome.savedWithPr => l10n.logSavedPr,
          }),
        ),
      );
      if (outcome != SaveOutcome.failed && context.mounted) {
        // Tells the opener whether this exercise now has sets on the day.
        Navigator.of(
          context,
        ).pop(ref.read(exerciseLogControllerProvider(args)).value?.hadSession);
      }
    }

    // Ticking a set starts the rest; unticking leaves the timer alone.
    Future<void> onDone(int key) async {
      if (!controller.toggleDone(key)) return;
      ref.read(restTimerProvider.notifier).start();
      await askRestAlertsOnce(context, ref);
    }

    return PopScope(
      canPop: !dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final navigator = Navigator.of(context);
        if (await _confirmDiscard(context, l10n)) navigator.pop();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(exercise?.localizedName(language) ?? l10n.logTitle),
          actions: [
            IconButton(
              tooltip: l10n.exerciseSteps,
              icon: const Icon(Icons.info_outline_rounded),
              onPressed: () => unawaited(
                context.push('/exercise/$exerciseId?from=log'),
              ),
            ),
            IconButton(
              tooltip: l10n.progressTitle,
              icon: const Icon(Icons.show_chart_rounded),
              onPressed: () =>
                  unawaited(context.push('/exercise-progress/$exerciseId')),
            ),
          ],
        ),
        body: switch (log) {
          AsyncData(:final value) => ExerciseLogBody(
            exercise: exercise,
            day: day,
            state: value,
            controller: controller,
            onDone: onDone,
            prSets: prSets,
            advice: adviseOverload(
              last: value.previous,
              target: _target(ref),
              unit: value.unit,
            ),
          ),
          AsyncError() => Center(child: Text(l10n.errorUnknown)),
          _ => const Center(child: CircularProgressIndicator()),
        },
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RestTimerBar(
              exerciseName: exercise?.localizedName(language) ?? l10n.logTitle,
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.sm,
                  AppSpacing.lg,
                  AppSpacing.lg,
                ),
                child: FilledButton(
                  onPressed: log.value?.canSave ?? false ? save : null,
                  child: Text(l10n.logSave),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ProgramExercise? _target(WidgetRef ref) {
    final routine = routineId;
    return routine == null
        ? ref.watch(programTargetProvider(exerciseId))
        : ref.watch(
            routineTargetProvider((routineId: routine, exerciseId: exerciseId)),
          );
  }

  static Future<bool> _confirmDiscard(
    BuildContext context,
    AppLocalizations l10n,
  ) async {
    final discard = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.logDiscardTitle),
        content: Text(l10n.logDiscardBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.logKeepEditing),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.logDiscard),
          ),
        ],
      ),
    );
    return discard ?? false;
  }
}
