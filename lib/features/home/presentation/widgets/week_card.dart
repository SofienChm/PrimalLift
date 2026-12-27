import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_colors.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/workouts/domain/week.dart';
import 'package:primallift/features/workouts/domain/week_summary.dart';
import 'package:primallift/features/workouts/domain/weekly_goal.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// The current week: weekly goal and streak, a cell per day (done /
/// planned / today) and totals.
class WeekCard extends StatelessWidget {
  const WeekCard({
    required this.week,
    required this.today,
    required this.summary,
    required this.goal,
    required this.unit,
    this.program,
    super.key,
  });

  /// Monday to Sunday.
  final List<DateTime> week;
  final DateTime today;
  final TrainingSummary summary;
  final GoalProgress goal;
  final WeightUnit unit;
  final Program? program;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final program = this.program;
    final volume = NumberFormat.decimalPattern(
      locale,
    ).format(unit.fromKg(summary.volumeKg).round());

    return Card(
      margin: EdgeInsets.zero,
      // Keep each row its own node for screen readers.
      semanticContainer: false,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.homeWeekTitle,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                if (goal.streakWeeks > 0) _StreakChip(weeks: goal.streakWeeks),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            _GoalLine(goal: goal),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                for (final (i, day) in week.indexed)
                  Expanded(
                    child: _DayCell(
                      weekday: DateFormat.E(locale).format(day),
                      done: summary.trainedDays.any((d) => isSameDay(d, day)),
                      planned: program?.weekSchedule[i] != null,
                      isToday: isSameDay(day, today),
                      isPast: day.isBefore(today),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                _Stat(
                  label: l10n.homeStatWorkouts,
                  value: '${goal.daysThisWeek} / ${goal.goal}',
                ),
                _Stat(label: l10n.homeStatSets, value: '${summary.setCount}'),
                _Stat(
                  label: l10n.homeStatVolume,
                  value: '$volume ${unit.symbol}',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// "2 more days to reach your goal", or a check once it is reached.
class _GoalLine extends StatelessWidget {
  const _GoalLine({required this.goal});

  final GoalProgress goal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    if (!goal.met) {
      return Text(
        l10n.homeGoalRemaining(goal.remaining),
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }
    const color = AppColors.success;
    return Row(
      children: [
        const Icon(Icons.check_circle_rounded, size: 18, color: color),
        const SizedBox(width: AppSpacing.xs),
        Text(
          l10n.homeGoalMet,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _StreakChip extends StatelessWidget {
  const _StreakChip({required this.weeks});

  final int weeks;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.local_fire_department_rounded,
            size: 16,
            color: scheme.primary,
          ),
          const SizedBox(width: AppSpacing.xs),
          Text(
            AppLocalizations.of(context).homeStreak(weeks),
            style: theme.textTheme.labelMedium?.copyWith(
              color: scheme.primary,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.weekday,
    required this.done,
    required this.planned,
    required this.isToday,
    required this.isPast,
  });

  final String weekday;
  final bool done;
  final bool planned;
  final bool isToday;
  final bool isPast;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final label = done
        ? l10n.homeDayDone(weekday)
        : planned
        ? l10n.homeDayPlanned(weekday)
        : l10n.homeDayEmpty(weekday);
    // A planned day that has passed without a workout fades out.
    final ring = planned
        ? scheme.primary.withValues(alpha: isPast ? 0.35 : 1)
        : scheme.surfaceContainerHighest;

    return Semantics(
      label: label,
      excludeSemantics: true,
      child: Column(
        children: [
          Text(
            weekday,
            style: theme.textTheme.labelSmall?.copyWith(
              color: isToday ? scheme.onSurface : scheme.onSurfaceVariant,
              fontWeight: isToday ? FontWeight.w800 : FontWeight.w500,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done ? scheme.primary : Colors.transparent,
              border: done ? null : Border.all(color: ring, width: 2),
            ),
            child: done
                ? Icon(Icons.check_rounded, size: 18, color: scheme.onPrimary)
                : null,
          ),
          const SizedBox(height: AppSpacing.xs),
          // Marks today under its cell.
          Container(
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isToday ? scheme.primary : Colors.transparent,
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        ),
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
