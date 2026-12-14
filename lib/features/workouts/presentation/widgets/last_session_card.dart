import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// What the user did on this exercise last time, or a first-time tip.
class LastSessionCard extends StatelessWidget {
  const LastSessionCard({
    required this.previous,
    required this.unit,
    super.key,
  });

  final ExerciseSession? previous;
  final WeightUnit unit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final previous = this.previous;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: previous == null
            ? Text(l10n.logFirstTime, style: muted)
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.history_rounded,
                        size: 18,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          l10n.logLastTime(
                            DateFormat.MMMEd(locale).format(previous.day),
                          ),
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final set in previous.sets)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs + 2,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusPill,
                            ),
                          ),
                          child: Text(
                            formatSet(l10n, unit, set),
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}
