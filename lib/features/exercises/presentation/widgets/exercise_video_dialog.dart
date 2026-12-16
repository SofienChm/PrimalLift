import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_colors.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:video_player/video_player.dart';

/// Creates the player of a video; replaced by a fake in tests.
typedef VideoControllerBuilder =
    VideoPlayerController Function(ExerciseVideo video);

VideoPlayerController _controllerFor(ExerciseVideo video) => video.bundled
    ? VideoPlayerController.asset(video.path)
    : VideoPlayerController.file(File(video.path));

/// Plays an exercise tutorial in a dialog: muted, looping, starts on open.
/// Tapping the video pauses or resumes it.
class ExerciseVideoDialog extends StatefulWidget {
  const ExerciseVideoDialog({
    required this.video,
    required this.title,
    this.controllerBuilder = _controllerFor,
    super.key,
  });

  final ExerciseVideo video;
  final String title;
  final VideoControllerBuilder controllerBuilder;

  @override
  State<ExerciseVideoDialog> createState() => _ExerciseVideoDialogState();
}

class _ExerciseVideoDialogState extends State<ExerciseVideoDialog> {
  late final VideoPlayerController _controller = widget.controllerBuilder(
    widget.video,
  );
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    unawaited(_start());
  }

  Future<void> _start() async {
    try {
      await _controller.initialize();
      await _controller.setVolume(0);
      await _controller.setLooping(true);
      await _controller.play();
    } on Object {
      // A missing or unreadable file must not crash the logger.
      if (mounted) setState(() => _failed = true);
      return;
    }
    if (mounted) setState(() {});
  }

  void _togglePause() {
    unawaited(
      _controller.value.isPlaying ? _controller.pause() : _controller.play(),
    );
    setState(() {});
  }

  @override
  void dispose() {
    unawaited(_controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final value = _controller.value;

    final Widget content;
    if (_failed) {
      content = Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Text(l10n.exerciseVideoError, textAlign: TextAlign.center),
      );
    } else if (!value.isInitialized) {
      content = const AspectRatio(
        aspectRatio: 1,
        child: Center(child: CircularProgressIndicator()),
      );
    } else {
      content = Semantics(
        button: true,
        label: value.isPlaying
            ? l10n.exerciseVideoPause
            : l10n.exerciseVideoPlay,
        child: GestureDetector(
          onTap: _togglePause,
          child: ColoredBox(
            color: AppColors.mediaBackground,
            child: AspectRatio(
              aspectRatio: value.aspectRatio,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  VideoPlayer(_controller),
                  if (!value.isPlaying)
                    const _PlayBadge(size: AppSpacing.xxl * 2),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Dialog(
      clipBehavior: Clip.antiAlias,
      insetPadding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.xs,
              AppSpacing.xs,
              AppSpacing.xs,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
          ),
          // Shrinks the video to fit short screens or large text.
          Flexible(child: Center(child: content)),
        ],
      ),
    );
  }
}

/// Round play icon drawn over a picture or a paused video.
class _PlayBadge extends StatelessWidget {
  const _PlayBadge({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: scheme.primary, shape: BoxShape.circle),
      child: Icon(
        Icons.play_arrow_rounded,
        color: scheme.onPrimary,
        size: size * 0.7,
      ),
    );
  }
}

/// Exercise picture with a play badge in its top-left corner; tapping it
/// opens the video tutorial. Plain picture when there is no [video].
class PlayableExerciseMedia extends StatelessWidget {
  const PlayableExerciseMedia({
    required this.media,
    required this.title,
    this.video,
    this.controllerBuilder = _controllerFor,
    super.key,
  });

  /// The picture (usually an `ExerciseMedia`).
  final Widget media;
  final String title;
  final ExerciseVideo? video;
  final VideoControllerBuilder controllerBuilder;

  @override
  Widget build(BuildContext context) {
    final video = this.video;
    if (video == null) return media;

    return Semantics(
      button: true,
      label: AppLocalizations.of(context).exerciseVideoPlay,
      child: InkWell(
        onTap: () => unawaited(
          showDialog<void>(
            context: context,
            builder: (_) => ExerciseVideoDialog(
              video: video,
              title: title,
              controllerBuilder: controllerBuilder,
            ),
          ),
        ),
        child: Stack(
          fit: StackFit.passthrough,
          children: [
            media,
            const Positioned(
              left: AppSpacing.xs,
              top: AppSpacing.xs,
              child: _PlayBadge(size: AppSpacing.xl),
            ),
          ],
        ),
      ),
    );
  }
}
