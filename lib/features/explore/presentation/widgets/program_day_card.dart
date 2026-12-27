import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/exercises/presentation/muscle_group_ui.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_media.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/explore/presentation/program_labels.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// One training day of a program and its exercises with their targets.
class ProgramDayCard extends StatelessWidget {
  const ProgramDayCard({
    required this.day,
    required this.index,
    required this.onExerciseTap,
    this.onSaveAsRoutine,
    super.key,
  });

  final ProgramDay day;

  /// Position of the day in the program, from 1.
  final int index;
  final ValueChanged<String> onExerciseTap;

  /// Copies this day into a new routine of the user; hidden when null.
  final VoidCallback? onSaveAsRoutine;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    return Card(
      margin: EdgeInsets.zero,
      // Keep each row its own node for screen readers.
      semanticContainer: false,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.sm,
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$index',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      day.kind.title(l10n),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                Text(
                  l10n.programExerciseCount(day.exercises.length),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                if (onSaveAsRoutine case final onSave?)
                  IconButton(
                    tooltip: l10n.routineSaveAsRoutine,
                    icon: const Icon(Icons.bookmark_add_outlined),
                    onPressed: onSave,
                  ),
              ],
            ),
          ),
          for (final item in day.exercises)
            _ExerciseTile(
              item: item,
              onTap: () => onExerciseTap(item.exerciseId),
            ),
          const SizedBox(height: AppSpacing.sm),
        ],
      ),
    );
  }
}

class _ExerciseTile extends ConsumerWidget {
  const _ExerciseTile({required this.item, required this.onTap});

  final ProgramExercise item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final language = Localizations.localeOf(context).languageCode;
    final exercise = ref.watch(exerciseByIdProvider(item.exerciseId)).value;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
              child: SizedBox.square(
                dimension: 56,
                child: exercise == null
                    ? ColoredBox(color: scheme.surfaceContainerHighest)
                    : ExerciseMedia(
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
                    exercise?.localizedName(language) ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    item.target(l10n),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
