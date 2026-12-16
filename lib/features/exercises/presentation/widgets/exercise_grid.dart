import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/presentation/muscle_group_ui.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_card.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Sliver grid (2 per row) of [exercises], with loading, error and empty
/// states. Cells are built lazily while scrolling.
class SliverExerciseGrid extends StatelessWidget {
  const SliverExerciseGrid({
    required this.exercises,
    required this.onTap,
    this.emptyText,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  final AsyncValue<List<Exercise>> exercises;
  final ValueChanged<Exercise> onTap;

  /// Shown when [exercises] is empty; defaults to the muscle-filter message.
  final String? emptyText;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final language = Localizations.localeOf(context).languageCode;

    return switch (exercises) {
      AsyncData(:final value) when value.isEmpty => _Message(
        emptyText ?? l10n.exercisesEmpty,
      ),
      AsyncData(:final value) => SliverPadding(
        padding: padding,
        sliver: SliverGrid.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: AppSpacing.md,
            crossAxisSpacing: AppSpacing.md,
            childAspectRatio: 0.78,
          ),
          itemCount: value.length,
          itemBuilder: (context, index) {
            final exercise = value[index];
            return ExerciseCard(
              exerciseId: exercise.id,
              name: exercise.localizedName(language),
              muscleLabel: exercise.primaryMuscle.label(l10n),
              iconAsset: exercise.primaryMuscle.iconAsset,
              image: exercise.image,
              onTap: () => onTap(exercise),
            );
          },
        ),
      ),
      AsyncError() => _Message(l10n.exercisesLoadError),
      _ => const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.xl),
          child: Center(child: CircularProgressIndicator()),
        ),
      ),
    };
  }
}

class _Message extends StatelessWidget {
  const _Message(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
