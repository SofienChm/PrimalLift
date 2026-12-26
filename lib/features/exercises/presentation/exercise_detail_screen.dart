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

/// One exercise of the library: picture and video, muscles, equipment, how
/// to do it, and shortcuts to log it or see its progress.
class ExerciseDetailScreen extends ConsumerWidget {
  const ExerciseDetailScreen({
    required this.exerciseId,
    this.showLogButton = true,
    super.key,
  });

  final String exerciseId;

  /// False when opened from the set logger, which is already logging it.
  final bool showLogButton;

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

    return Scaffold(
      appBar: AppBar(
        title: Text(exercise.value?.localizedName(language) ?? ''),
        actions: [
          IconButton(
            tooltip: l10n.progressTitle,
            icon: const Icon(Icons.show_chart_rounded),
            onPressed: () =>
                unawaited(context.push('/exercise-progress/$exerciseId')),
          ),
        ],
      ),
      body: body,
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
