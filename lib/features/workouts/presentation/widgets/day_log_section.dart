import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/exercises/presentation/muscle_group_ui.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_media.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/domain/pr_detector.dart';
import 'package:primallift/features/workouts/domain/week.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';
import 'package:primallift/features/workouts/presentation/widgets/pr_badge.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Exercises logged on the selected day. Tapping one reopens it to edit.
class DayLogSection extends ConsumerWidget {
  const DayLogSection({
    required this.day,
    required this.today,
    required this.onOpen,
    required this.onSummary,
    super.key,
  });

  final DateTime day;
  final DateTime today;
  final ValueChanged<String> onOpen;
  final VoidCallback onSummary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final sessions = ref.watch(daySessionsProvider).value ?? const [];
    final prExercises = {
      for (final pr
          in ref.watch(dayPrsProvider).value ?? const <PersonalRecord>[])
        pr.exerciseId,
    };
    final exercises = {
      for (final e in ref.watch(exercisesProvider).value ?? const <Exercise>[])
        e.id: e,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                isSameDay(day, today)
                    ? l10n.dayLogToday
                    : l10n.dayLogTitle(DateFormat.MMMEd(locale).format(day)),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (sessions.isNotEmpty)
              TextButton.icon(
                onPressed: onSummary,
                icon: const Icon(Icons.insights_rounded, size: 18),
                label: Text(l10n.summaryButton),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        if (sessions.isEmpty)
          Text(
            l10n.dayLogEmpty,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          )
        else
          for (final session in sessions) ...[
            _SessionTile(
              session: session,
              exercise: exercises[session.exerciseId],
              isPr: prExercises.contains(session.exerciseId),
              onTap: () => onOpen(session.exerciseId),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
      ],
    );
  }
}

class _SessionTile extends ConsumerWidget {
  const _SessionTile({
    required this.session,
    required this.exercise,
    required this.isPr,
    required this.onTap,
  });

  final ExerciseSession session;
  final Exercise? exercise;
  final bool isPr;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final language = Localizations.localeOf(context).languageCode;
    final unit = ref.watch(settingsProvider.select((s) => s.weightUnit));
    final exercise = this.exercise;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              if (exercise != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                  child: SizedBox.square(
                    dimension: AppSpacing.minTouchTarget,
                    child: ExerciseMedia(
                      exerciseId: exercise.id,
                      image: exercise.image,
                      iconAsset: exercise.primaryMuscle.iconAsset,
                    ),
                  ),
                ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exercise?.localizedName(language) ?? session.exerciseId,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.dayLogSummary(
                        session.sets.length,
                        formatSet(l10n, unit, session.bestSet),
                      ),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (isPr) ...[
                const PrBadge(),
                const SizedBox(width: AppSpacing.xs),
              ],
              Icon(
                Icons.chevron_right_rounded,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
