import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/domain/exercise_history.dart';
import 'package:primallift/features/workouts/presentation/exercise_progress_providers.dart';
import 'package:primallift/features/workouts/presentation/widgets/pr_badge.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// The exercise page's History tab: every day the exercise was logged,
/// newest first, with its sets and a trophy on personal records.
class ExerciseHistoryView extends ConsumerWidget {
  const ExerciseHistoryView({required this.exerciseId, super.key});

  final String exerciseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final unit = ref.watch(settingsProvider.select((s) => s.weightUnit));

    return switch (ref.watch(exerciseHistoryProvider(exerciseId))) {
      AsyncData(:final value) when value.isEmpty => Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.history_rounded,
                size: 48,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.historyEmpty,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
      AsyncData(:final value) => ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
        itemCount: value.length,
        separatorBuilder: (_, _) => const Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
          child: Divider(indent: AppSpacing.lg, endIndent: AppSpacing.lg),
        ),
        itemBuilder: (context, index) =>
            _DaySection(day: value[index], unit: unit),
      ),
      AsyncError() => Center(child: Text(l10n.errorUnknown)),
      _ => const Center(child: CircularProgressIndicator()),
    };
  }
}

class _DaySection extends StatelessWidget {
  const _DaySection({required this.day, required this.unit});

  final HistoryDay day;
  final WeightUnit unit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final headerStyle = theme.textTheme.labelMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Semantics(
            header: true,
            child: Text(
              DateFormat.yMMMMEEEEd(locale).format(day.day),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Row(
              children: [
                SizedBox(
                  width: _setColumn,
                  child: Text(l10n.historySetHeader, style: headerStyle),
                ),
                Text(l10n.historyWeightRepsHeader, style: headerStyle),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        for (final (i, set) in day.sets.indexed)
          ColoredBox(
            // Every other row is shaded, so long days stay easy to read.
            color: i.isOdd
                ? scheme.surfaceContainerHighest.withValues(alpha: 0.4)
                : Colors.transparent,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: _setColumn,
                    child: Text(
                      '${set.setIndex}',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      formatSet(l10n, unit, set),
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  if (day.prSetIds.contains(set.id)) const PrBadge(),
                ],
              ),
            ),
          ),
      ],
    );
  }

  static const double _setColumn = 56;
}
