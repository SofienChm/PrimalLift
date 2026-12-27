import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/achievements/domain/workout_badges.dart';
import 'package:primallift/features/achievements/presentation/badge_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// `/badges`: workout-count badges, earned or with their progress.
class BadgesScreen extends ConsumerWidget {
  const BadgesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final badges = ref.watch(workoutBadgesProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.badgesTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Text(
            l10n.badgesIntro,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          for (final badge in badges) ...[
            _BadgeTile(badge: badge),
            const SizedBox(height: AppSpacing.md),
          ],
        ],
      ),
    );
  }
}

class _BadgeTile extends StatelessWidget {
  const _BadgeTile({required this.badge});

  final WorkoutBadge badge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final scheme = theme.colorScheme;
    final earnedOn = badge.earnedOn;
    final subtitle = earnedOn != null
        ? l10n.badgeEarnedOn(
            DateFormat.yMMMd(
              Localizations.localeOf(context).toLanguageTag(),
            ).format(earnedOn),
          )
        : l10n.badgeProgress(badge.progress, badge.milestone);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: badge.earned
                  ? scheme.primary
                  : scheme.surfaceContainerHighest,
              child: Icon(
                badge.earned
                    ? Icons.military_tech_rounded
                    : Icons.lock_outline_rounded,
                color: badge.earned
                    ? scheme.onPrimary
                    : scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.badgeWorkoutTitle(badge.milestone),
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  if (!badge.earned) ...[
                    const SizedBox(height: AppSpacing.sm),
                    LinearProgressIndicator(
                      value: badge.progress / badge.milestone,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
