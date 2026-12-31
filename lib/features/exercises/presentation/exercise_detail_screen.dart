import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/presentation/exercise_media_providers.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/exercises/presentation/muscle_group_ui.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_guide_view.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_media.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_video_dialog.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// One exercise of the library, in tabs: About (picture and video,
/// muscles, equipment, how to do it), History and Progress, with a button
/// to log it.
///
/// History and Progress come from the workouts feature, which depends on
/// this one: the router passes them in.
class ExerciseDetailScreen extends ConsumerWidget {
  const ExerciseDetailScreen({
    required this.exerciseId,
    this.showLogButton = true,
    this.history,
    this.progress,
    super.key,
  });

  final String exerciseId;

  /// False when opened from the set logger, which is already logging it.
  final bool showLogButton;

  /// Contents of the History and Progress tabs; a tab is left out when null.
  final Widget? history;
  final Widget? progress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final language = Localizations.localeOf(context).languageCode;
    final exercise = ref.watch(exerciseByIdProvider(exerciseId));
    final guide = ref.watch(exerciseGuideProvider(exerciseId));

    final body = switch (exercise) {
      AsyncData(value: final Exercise e) => _Body(
        exercise: e,
        // A guide that fails to load must not hide the rest of the page.
        guideView: ExerciseGuideView(exercise: e, guide: guide.value),
        loadingGuide: guide.isLoading,
      ),
      AsyncLoading() => const Center(child: CircularProgressIndicator()),
      _ => Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Text(l10n.exercisesLoadError, textAlign: TextAlign.center),
        ),
      ),
    };

    final tabs = [
      (label: l10n.exerciseTabAbout, view: body),
      if (history case final Widget view)
        (label: l10n.exerciseTabHistory, view: view),
      if (progress case final Widget view)
        (label: l10n.progressTitle, view: view),
    ];

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: Text(exercise.value?.localizedName(language) ?? ''),
          bottom: tabs.length < 2
              ? null
              : TabBar(tabs: [for (final t in tabs) Tab(text: t.label)]),
        ),
        body: tabs.length < 2
            ? body
            : TabBarView(children: [for (final t in tabs) t.view]),
        bottomNavigationBar: showLogButton && exercise.value != null
            ? SafeArea(
                minimum: const EdgeInsets.all(AppSpacing.lg),
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(
                      AppSpacing.minTouchTarget + AppSpacing.sm,
                    ),
                  ),
                  icon: const Icon(Icons.add_rounded),
                  label: Text(l10n.exerciseLogThis),
                  onPressed: () =>
                      unawaited(context.push('/exercise-log/$exerciseId')),
                ),
              )
            : null,
      ),
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body({
    required this.exercise,
    required this.guideView,
    required this.loadingGuide,
  });

  final Exercise exercise;
  final Widget guideView;
  final bool loadingGuide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = Localizations.localeOf(context).languageCode;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
          child: AspectRatio(
            aspectRatio: 4 / 3,
            // The play badge shows once the video is on the device.
            child: PlayableExerciseMedia(
              video: ref.watch(exerciseVideoProvider(exercise.id)).value,
              title: exercise.localizedName(language),
              media: ExerciseMedia(
                exerciseId: exercise.id,
                image: exercise.image,
                iconAsset: exercise.primaryMuscle.iconAsset,
              ),
            ),
          ),
        ),
        if (loadingGuide)
          const Padding(
            padding: EdgeInsets.all(AppSpacing.xl),
            child: Center(child: CircularProgressIndicator()),
          )
        else
          guideView,
      ],
    );
  }
}
