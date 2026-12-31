import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/domain/exercise_progress.dart';
import 'package:primallift/features/workouts/presentation/exercise_progress_providers.dart';
import 'package:primallift/features/workouts/presentation/widgets/progress_chart.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Chart page of one exercise, opened from the set logger.
class ExerciseProgressScreen extends ConsumerWidget {
  const ExerciseProgressScreen({required this.exerciseId, super.key});

  final String exerciseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final language = Localizations.localeOf(context).languageCode;
    final exercise = ref.watch(exerciseByIdProvider(exerciseId)).value;
    return Scaffold(
      appBar: AppBar(
        title: Text(exercise?.localizedName(language) ?? l10n.progressTitle),
      ),
      body: ExerciseProgressView(exerciseId: exerciseId),
    );
  }
}

/// Chart of one exercise over time: best weight or volume (reps for
/// bodyweight exercises), over 1 month, 3 months or everything. Also the
/// exercise page's Progress tab.
class ExerciseProgressView extends ConsumerStatefulWidget {
  const ExerciseProgressView({required this.exerciseId, super.key});

  final String exerciseId;

  @override
  ConsumerState<ExerciseProgressView> createState() =>
      _ExerciseProgressViewState();
}

class _ExerciseProgressViewState extends ConsumerState<ExerciseProgressView> {
  /// Null until the user picks one: then the exercise's default.
  ProgressMetric? _metric;
  ProgressRange _range = ProgressRange.threeMonths;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final progress = ref.watch(exerciseProgressProvider(widget.exerciseId));

    return switch (progress) {
      AsyncData(:final value) when value.sessionCount < 2 => _Message(
        icon: Icons.show_chart_rounded,
        text: l10n.progressEmpty,
      ),
      AsyncData(:final value) => _content(context, value),
      AsyncError() => _Message(
        icon: Icons.error_outline_rounded,
        text: l10n.errorUnknown,
      ),
      _ => const Center(child: CircularProgressIndicator()),
    };
  }

  Widget _content(BuildContext context, ExerciseProgress progress) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final unit = ref.watch(settingsProvider.select((s) => s.weightUnit));
    final now = ref.watch(clockProvider)();
    final metrics = progress.metrics;
    final metric = metrics.contains(_metric) ? _metric! : metrics.first;

    final points = [
      for (final p in progress.series(metric, _range, now))
        (day: p.day, value: metric.isWeight ? unit.fromKg(p.value) : p.value),
    ];
    String format(double value) => metric.isWeight
        ? '${NumberFormat.decimalPattern(locale).format(_round(value))} '
              '${unit.symbol}'
        : l10n.progressRepsValue(value.round());

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        SegmentedButton<ProgressMetric>(
          showSelectedIcon: false,
          segments: [
            for (final m in metrics)
              ButtonSegment(value: m, label: Text(_metricLabel(l10n, m))),
          ],
          selected: {metric},
          onSelectionChanged: (s) => setState(() => _metric = s.first),
        ),
        const SizedBox(height: AppSpacing.md),
        SegmentedButton<ProgressRange>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
              value: ProgressRange.oneMonth,
              label: Text(l10n.progressRange1m),
            ),
            ButtonSegment(
              value: ProgressRange.threeMonths,
              label: Text(l10n.progressRange3m),
            ),
            ButtonSegment(
              value: ProgressRange.all,
              label: Text(l10n.progressRangeAll),
            ),
          ],
          selected: {_range},
          onSelectionChanged: (s) => setState(() => _range = s.first),
        ),
        const SizedBox(height: AppSpacing.xl),
        if (points.length < 2)
          _Message(
            icon: Icons.date_range_rounded,
            text: l10n.progressRangeEmpty,
          )
        else ...[
          Text(
            format(points.last.value),
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            l10n.progressChange(
              _signed(points.last.value - points.first.value, format),
              DateFormat.MMMd(locale).format(points.first.day),
            ),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          ProgressChart(
            points: points,
            format: format,
            semanticLabel: l10n.progressChartLabel(
              _metricLabel(l10n, metric),
              format(points.first.value),
              format(points.last.value),
            ),
          ),
        ],
      ],
    );
  }

  static String _metricLabel(AppLocalizations l10n, ProgressMetric m) =>
      switch (m) {
        ProgressMetric.bestWeight => l10n.progressMetricBestWeight,
        ProgressMetric.volume => l10n.progressMetricVolume,
        ProgressMetric.bestReps => l10n.progressMetricBestReps,
        ProgressMetric.totalReps => l10n.progressMetricTotalReps,
      };

  /// Weights keep one decimal (e.g. 62.5), volumes need none.
  static num _round(double value) =>
      value >= 1000 ? value.round() : (value * 10).round() / 10;

  /// "+12.5 kg", "−3 reps" or "0 kg".
  static String _signed(double delta, String Function(double) format) {
    final text = format(delta.abs());
    if (_round(delta.abs()) == 0) return text;
    return delta > 0 ? '+$text' : '−$text';
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: theme.colorScheme.onSurfaceVariant),
            const SizedBox(height: AppSpacing.md),
            Text(
              text,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
