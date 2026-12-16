import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/presentation/exercise_media_providers.dart';
import 'package:primallift/features/exercises/presentation/muscle_group_ui.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_media.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_video_dialog.dart';
import 'package:primallift/features/workouts/domain/overload_advisor.dart';
import 'package:primallift/features/workouts/presentation/exercise_log_controller.dart';
import 'package:primallift/features/workouts/presentation/widgets/last_session_card.dart';
import 'package:primallift/features/workouts/presentation/widgets/overload_hint.dart';
import 'package:primallift/features/workouts/presentation/widgets/set_row.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Scrollable content of the set logger: exercise header, last time, tip
/// and the editable set rows.
class ExerciseLogBody extends StatelessWidget {
  const ExerciseLogBody({
    required this.exercise,
    required this.day,
    required this.state,
    required this.controller,
    required this.onDone,
    required this.prSets,
    required this.advice,
    super.key,
  });

  final Exercise? exercise;
  final DateTime day;
  final ExerciseLogState state;
  final ExerciseLogController controller;
  final ValueChanged<int> onDone;

  /// Positions (from 1) of the saved sets that are personal records.
  final Set<int> prSets;

  /// Progressive overload tip; null outside a program.
  final OverloadAdvice? advice;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final exercise = this.exercise;
    final previousSets = state.previous?.sets ?? const [];
    final columnStyle = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    );

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Row(
          children: [
            if (exercise != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                child: SizedBox.square(
                  dimension: 72,
                  // The play badge shows once the video is on the device.
                  child: Consumer(
                    builder: (context, ref, _) => PlayableExerciseMedia(
                      video: ref
                          .watch(exerciseVideoProvider(exercise.id))
                          .value,
                      title: exercise.localizedName(
                        Localizations.localeOf(context).languageCode,
                      ),
                      media: ExerciseMedia(
                        exerciseId: exercise.id,
                        image: exercise.image,
                        iconAsset: exercise.primaryMuscle.iconAsset,
                      ),
                    ),
                  ),
                ),
              ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (exercise != null)
                    Text(
                      exercise.primaryMuscle.label(l10n),
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  Text(
                    DateFormat.yMMMMEEEEd(locale).format(day),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        LastSessionCard(previous: state.previous, unit: state.unit),
        if (advice != null) ...[
          const SizedBox(height: AppSpacing.md),
          OverloadHint(advice: advice!, unit: state.unit),
        ],
        const SizedBox(height: AppSpacing.xl),
        Row(
          children: [
            SizedBox(
              width: setNumberWidth,
              child: Text(
                l10n.logSet.toUpperCase(),
                textAlign: TextAlign.center,
                style: columnStyle,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                state.unit.symbol.toUpperCase(),
                textAlign: TextAlign.center,
                style: columnStyle,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                l10n.logReps.toUpperCase(),
                textAlign: TextAlign.center,
                style: columnStyle,
              ),
            ),
            // Done and remove buttons.
            const SizedBox(width: AppSpacing.minTouchTarget * 2),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        for (final (i, row) in state.rows.indexed) ...[
          SetRow(
            key: ValueKey(row.key),
            index: i + 1,
            isPr: prSets.contains(i + 1),
            weight: row.weight,
            reps: row.reps,
            weightHint: i < previousSets.length
                ? formatNumber(state.unit.fromKg(previousSets[i].weightKg))
                : null,
            repsHint: i < previousSets.length
                ? '${previousSets[i].reps}'
                : null,
            onWeightChanged: (text) => controller.setWeight(row.key, text),
            onRepsChanged: (text) => controller.setReps(row.key, text),
            onRemove: () => controller.removeSet(row.key),
            removeLabel: l10n.logRemoveSet(i + 1),
            done: row.done,
            onDone: () => onDone(row.key),
            doneLabel: l10n.logSetDone(i + 1),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        const SizedBox(height: AppSpacing.sm),
        OutlinedButton.icon(
          onPressed: state.saving ? null : controller.addSet,
          icon: const Icon(Icons.add_rounded),
          label: Text(l10n.logAddSet),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          l10n.logBodyweightHint,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
