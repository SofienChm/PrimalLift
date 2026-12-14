import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/theme/app_colors.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/core/time/duration_format.dart';
import 'package:primallift/features/workouts/domain/rest_timer.dart';
import 'package:primallift/features/workouts/presentation/rest_timer_controller.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Countdown shown above the Save button while the user rests between sets.
/// Hidden when no rest is running.
class RestTimerBar extends ConsumerStatefulWidget {
  const RestTimerBar({required this.exerciseName, super.key});

  /// Named in the background notification.
  final String exerciseName;

  @override
  ConsumerState<RestTimerBar> createState() => _RestTimerBarState();
}

class _RestTimerBarState extends ConsumerState<RestTimerBar> {
  Timer? _ticker;
  late final AppLifecycleListener _lifecycle;
  bool _wasOver = false;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: _onHide, onShow: _onShow);
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  void _onHide() {
    final l10n = AppLocalizations.of(context);
    final text = (
      title: l10n.restOver,
      body: l10n.restNotifBody(widget.exerciseName),
      channelName: l10n.restTitle,
    );
    unawaited(ref.read(restTimerProvider.notifier).onBackground(text));
  }

  void _onShow() {
    // An end missed in the background was already announced by the system.
    _wasOver = ref.read(restTimerProvider)?.isOver(_now()) ?? false;
    unawaited(ref.read(restTimerProvider.notifier).onForeground());
  }

  DateTime _now() => ref.read(clockProvider)();

  void _tick(Timer _) {
    final timer = ref.read(restTimerProvider);
    if (timer == null || !mounted) return;
    final over = timer.isOver(_now());
    if (over && !_wasOver) unawaited(HapticFeedback.heavyImpact());
    _wasOver = over;
    setState(() {});
  }

  void _syncTicker(RestTimer? timer) {
    if (timer == null) {
      _ticker?.cancel();
      _ticker = null;
      return;
    }
    _ticker ??= Timer.periodic(const Duration(milliseconds: 250), _tick);
  }

  @override
  Widget build(BuildContext context) {
    final timer = ref.watch(restTimerProvider);
    _syncTicker(timer);
    if (timer == null) return const SizedBox.shrink();

    final now = _now();
    final over = timer.isOver(now);
    if (!over) _wasOver = false;
    return _BarView(
      remaining: timer.remaining(now),
      progress: timer.progress(now),
      over: over,
      controller: ref.read(restTimerProvider.notifier),
    );
  }
}

class _BarView extends StatelessWidget {
  const _BarView({
    required this.remaining,
    required this.progress,
    required this.over,
    required this.controller,
  });

  final Duration remaining;
  final double progress;
  final bool over;
  final RestTimerController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final accent = over ? AppColors.success : theme.colorScheme.primary;

    return Material(
      color: theme.colorScheme.surfaceContainerHigh,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          LinearProgressIndicator(
            value: progress,
            minHeight: 3,
            color: accent,
            backgroundColor: Colors.transparent,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.xs,
              AppSpacing.sm,
              AppSpacing.xs,
            ),
            child: Row(
              children: [
                Icon(
                  over ? Icons.check_circle_rounded : Icons.timer_outlined,
                  color: accent,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Semantics(
                    liveRegion: over,
                    child: Text(
                      over
                          ? l10n.restOver
                          : '${l10n.restLabel} ${formatMinSec(remaining)}',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
                if (!over) ...[
                  IconButton(
                    tooltip: l10n.restLess,
                    onPressed: () => controller.adjust(-RestTimer.step),
                    icon: const Icon(Icons.remove_rounded),
                  ),
                  IconButton(
                    tooltip: l10n.restMore,
                    onPressed: () => controller.adjust(RestTimer.step),
                    icon: const Icon(Icons.add_rounded),
                  ),
                ],
                TextButton(
                  onPressed: controller.skip,
                  child: Text(over ? l10n.restClose : l10n.restSkip),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
