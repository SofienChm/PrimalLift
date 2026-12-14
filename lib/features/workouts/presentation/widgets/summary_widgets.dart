import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_colors.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/features/workouts/domain/day_summary.dart';
import 'package:primallift/features/workouts/domain/pr_detector.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Volume in the user's unit, rounded, with locale grouping ("12,340").
String formatVolume(String locale, WeightUnit unit, double volumeKg) =>
    NumberFormat.decimalPattern(locale).format(unit.fromKg(volumeKg).round());

/// One headline number of the summary.
class SummaryStat extends StatelessWidget {
  const SummaryStat({required this.label, required this.value, super.key});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A personal record of the day, with what it beat.
class SummaryRecordTile extends StatelessWidget {
  const SummaryRecordTile({
    required this.record,
    required this.exerciseName,
    required this.unit,
    super.key,
  });

  final PersonalRecord record;
  final String exerciseName;
  final WeightUnit unit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final kind = switch (record.type) {
      PrType.weight => l10n.summaryPrWeight,
      PrType.reps => l10n.summaryPrReps,
    };
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.emoji_events_rounded, color: AppColors.warning),
      title: Text(
        exerciseName,
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        '$kind · ${formatSet(l10n, unit, record.set)}\n'
        '${l10n.summaryPrWas(formatSet(l10n, unit, record.previousBest))}',
      ),
    );
  }
}

/// One exercise of the day and how it compares with last time.
class SummaryExerciseLine extends StatelessWidget {
  const SummaryExerciseLine({
    required this.line,
    required this.exerciseName,
    required this.unit,
    super.key,
  });

  final ExerciseDayLine line;
  final String exerciseName;
  final WeightUnit unit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final muted = theme.colorScheme.onSurfaceVariant;
    final detail = line.volumeKg > 0
        ? l10n.summaryLineVolume(
            line.sets.length,
            formatVolume(locale, unit, line.volumeKg),
            unit.symbol,
          )
        : l10n.summaryLineReps(line.sets.length, line.reps);
    final percent = line.changePercent?.abs();
    final (icon, color, label) = switch (line.trend) {
      Trend.firstTime => (
        Icons.fiber_new_rounded,
        theme.colorScheme.primary,
        l10n.summaryTrendFirst,
      ),
      Trend.same => (Icons.trending_flat_rounded, muted, l10n.summaryTrendSame),
      // Not red: a lighter day is normal and must not feel like failing.
      Trend.down => (
        Icons.trending_down_rounded,
        muted,
        l10n.summaryTrendDown(percent ?? 0),
      ),
      Trend.up => (
        Icons.trending_up_rounded,
        AppColors.success,
        percent == null
            ? l10n.summaryTrendUpNoPercent
            : l10n.summaryTrendUp(percent),
      ),
    };

    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        exerciseName,
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(detail),
      trailing: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 140),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: AppSpacing.xs),
            Flexible(
              child: Text(
                label,
                textAlign: TextAlign.end,
                style: theme.textTheme.labelMedium?.copyWith(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
