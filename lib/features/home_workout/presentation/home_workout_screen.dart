import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/equipment.dart';
import 'package:primallift/features/exercises/presentation/equipment_ui.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_grid.dart';
import 'package:primallift/features/exercises/presentation/widgets/muscle_filter_carousel.dart';
import 'package:primallift/features/home_workout/presentation/home_workout_providers.dart';
import 'package:primallift/features/home_workout/presentation/widgets/equipment_picker.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Home workout: on the first visit, asks what equipment the user owns; then
/// shows the exercises doable with it. Tapping one opens the set logger for
/// today.
class HomeWorkoutScreen extends ConsumerWidget {
  const HomeWorkoutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final owned = ref.watch(homeEquipmentProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.homeWorkoutTitle)),
      body: owned == null
          ? EquipmentPicker(
              initial: null,
              onSave: (choice) => unawaited(
                ref.read(settingsProvider.notifier).setHomeEquipment(choice),
              ),
            )
          : _ExerciseList(owned: owned),
    );
  }
}

class _ExerciseList extends ConsumerWidget {
  const _ExerciseList({required this.owned});

  final Set<Equipment> owned;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final muscle = ref.watch(homeMuscleFilterProvider);
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final summary = owned.isEmpty
        ? l10n.equipmentNone
        : Equipment.homeOptions
              .where(owned.contains)
              .map((e) => e.label(l10n))
              .join(' · ');

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.sm,
              AppSpacing.sm,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.equipmentEditTitle,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      Text(summary, style: theme.textTheme.titleMedium),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      unawaited(context.push('/home-workout/equipment')),
                  child: Text(l10n.equipmentChange),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(
              top: AppSpacing.sm,
              bottom: AppSpacing.md,
            ),
            child: MuscleFilterCarousel(
              selected: muscle,
              onSelected: ref.read(homeMuscleFilterProvider.notifier).toggle,
            ),
          ),
        ),
        SliverExerciseGrid(
          exercises: ref.watch(homeExercisesProvider),
          emptyText: l10n.homeWorkoutEmpty,
          onTap: (exercise) =>
              unawaited(context.push('/exercise-log/${exercise.id}')),
          padding: EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.lg + bottomInset,
          ),
        ),
      ],
    );
  }
}
