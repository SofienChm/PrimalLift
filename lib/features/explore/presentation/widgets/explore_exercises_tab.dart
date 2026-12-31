import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/presentation/exercise_browse_providers.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_grid.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_search_field.dart';
import 'package:primallift/features/exercises/presentation/widgets/muscle_groups_grid.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Explore > Exercises: search, or pick a muscle group to see its
/// exercises.
class ExploreExercisesTab extends ConsumerWidget {
  const ExploreExercisesTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final searching = ref.watch(exerciseQueryProvider).trim().isNotEmpty;
    final groupsAsync = ref.watch(browsableMuscleGroupsProvider);
    final groups = groupsAsync.value ?? const [];
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final bottom = EdgeInsets.fromLTRB(
      AppSpacing.lg,
      0,
      AppSpacing.lg,
      AppSpacing.lg + bottomInset,
    );

    return GestureDetector(
      // Tapping outside the search field closes the keyboard.
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.translucent,
      child: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          const SliverPadding(
            padding: EdgeInsets.all(AppSpacing.lg),
            sliver: SliverToBoxAdapter(child: ExerciseSearchField()),
          ),
          if (searching)
            SliverExerciseGrid(
              exercises: ref.watch(exerciseSearchResultsProvider),
              emptyText: l10n.librarySearchEmpty,
              onTap: (exercise) =>
                  unawaited(context.push('/exercise/${exercise.id}')),
              padding: bottom,
            )
          else if (groupsAsync.error != null)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Text(
                    l10n.exercisesLoadError,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            )
          else ...[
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
                    l10n.exploreMuscleGroups,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: bottom,
              sliver: SliverMuscleGroupsGrid(
                groups: groups,
                onTap: (group) =>
                    unawaited(context.push('/muscle/${group.name}')),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
