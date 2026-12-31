import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/exercise_filter.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/exercises/presentation/muscle_group_ui.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_grid.dart';
import 'package:primallift/features/exercises/presentation/widgets/muscle_filter_carousel.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Exercises of one muscle group (`/muscle/{group}`), opened from Explore >
/// Exercises. The carousel switches group without leaving the page;
/// tapping the selected group again shows every exercise.
class MuscleExercisesScreen extends ConsumerStatefulWidget {
  const MuscleExercisesScreen({required this.initial, super.key});

  /// The group opened; null shows every exercise.
  final MuscleGroup? initial;

  @override
  ConsumerState<MuscleExercisesScreen> createState() =>
      _MuscleExercisesScreenState();
}

class _MuscleExercisesScreenState extends ConsumerState<MuscleExercisesScreen> {
  late MuscleGroup? _group = widget.initial;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final group = _group;
    final exercises = ref
        .watch(exercisesProvider)
        .whenData((all) => filterByMuscle(all, group));
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      appBar: AppBar(
        title: Text(group?.label(l10n) ?? l10n.exploreAllExercises),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(
                top: AppSpacing.sm,
                bottom: AppSpacing.lg,
              ),
              child: MuscleFilterCarousel(
                selected: group,
                onSelected: (tapped) => setState(
                  () => _group = tapped == _group ? null : tapped,
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              0,
              AppSpacing.lg,
              AppSpacing.md,
            ),
            sliver: SliverToBoxAdapter(
              child: Semantics(
                header: true,
                child: Text(
                  l10n.exploreAllExercises,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
          SliverExerciseGrid(
            exercises: exercises,
            onTap: (exercise) =>
                unawaited(context.push('/exercise/${exercise.id}')),
            padding: EdgeInsets.fromLTRB(
              AppSpacing.lg,
              0,
              AppSpacing.lg,
              AppSpacing.lg + bottomInset,
            ),
          ),
        ],
      ),
    );
  }
}
