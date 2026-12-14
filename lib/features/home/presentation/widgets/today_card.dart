import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/explore/presentation/program_labels.dart';
import 'package:primallift/features/explore/presentation/widgets/program_card.dart';
import 'package:primallift/features/explore/presentation/widgets/program_glow.dart';
import 'package:primallift/features/home/presentation/widgets/home_exercise_tile.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Today's planned session of the current program, or the rest day and the
/// next session.
class TodayCard extends StatelessWidget {
  const TodayCard({
    required this.program,
    required this.today,
    required this.loggedToday,
    super.key,
  });

  final Program program;
  final DateTime today;

  /// Exercises already logged today.
  final Set<String> loggedToday;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final session = program.sessionOn(today);

    return Card(
      margin: EdgeInsets.zero,
      // Keep each row its own node for screen readers.
      semanticContainer: false,
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          const Positioned.fill(child: ProgramGlow(strength: 0.22)),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.homeToday.toUpperCase(),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                    InkWell(
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusPill,
                      ),
                      onTap: () =>
                          unawaited(context.push('/program/${program.id}')),
                      child: ProgramPill(
                        label: program.kind.title(l10n),
                        icon: program.kind.icon,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                if (session == null)
                  _RestDay(program: program, today: today)
                else
                  _Session(
                    session: session,
                    today: today,
                    loggedToday: loggedToday,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Session extends StatelessWidget {
  const _Session({
    required this.session,
    required this.today,
    required this.loggedToday,
  });

  final ProgramDay session;
  final DateTime today;
  final Set<String> loggedToday;

  /// Opens the logger; when that saves the session's last missing exercise,
  /// shows the day summary as the end-of-workout moment.
  Future<void> _log(BuildContext context, String exerciseId) async {
    final missing = {
      for (final e in session.exercises)
        if (!loggedToday.contains(e.exerciseId)) e.exerciseId,
    };
    final logged = await context.push<bool>('/exercise-log/$exerciseId');
    final finished =
        (logged ?? false) &&
        missing.length == 1 &&
        missing.contains(exerciseId);
    if (finished && context.mounted) {
      await context.push('/day-summary?day=${dayKey(today)}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final total = session.exercises.length;
    final done = session.exercises
        .where((e) => loggedToday.contains(e.exerciseId))
        .length;
    final complete = total > 0 && done == total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          session.kind.title(l10n),
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            if (complete) ...[
              Icon(Icons.emoji_events_rounded, size: 18, color: scheme.primary),
              const SizedBox(width: AppSpacing.xs),
            ],
            Expanded(
              child: Text(
                complete
                    ? l10n.homeSessionComplete
                    : l10n.homeSessionProgress(done, total),
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
          child: LinearProgressIndicator(
            value: total == 0 ? 0 : done / total,
            minHeight: 8,
            color: scheme.primary,
            backgroundColor: scheme.surfaceContainerHighest,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        for (final item in session.exercises)
          HomeExerciseTile(
            exerciseId: item.exerciseId,
            subtitle: item.target(l10n),
            done: loggedToday.contains(item.exerciseId),
            onTap: () => unawaited(_log(context, item.exerciseId)),
          ),
      ],
    );
  }
}

class _RestDay extends StatelessWidget {
  const _RestDay({required this.program, required this.today});

  final Program program;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final next = program.nextSessionAfter(today);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.bedtime_rounded, color: scheme.primary),
            const SizedBox(width: AppSpacing.sm),
            Text(
              l10n.homeRestDay,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.homeRestBody,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        if (next != null) ...[
          const SizedBox(height: AppSpacing.lg),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
            ),
            child: Row(
              children: [
                Icon(Icons.event_rounded, size: 20, color: scheme.primary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    l10n.homeNextSession(
                      next.day.kind.title(l10n),
                      DateFormat.EEEE(locale).format(next.date),
                    ),
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
