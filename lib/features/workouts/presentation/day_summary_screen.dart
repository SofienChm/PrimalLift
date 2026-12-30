import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/core/widgets/guest_card.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/domain/day_summary.dart';
import 'package:primallift/features/workouts/presentation/calorie_providers.dart';
import 'package:primallift/features/workouts/presentation/day_summary_providers.dart';
import 'package:primallift/features/workouts/presentation/widgets/summary_widgets.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Totals, personal records and per-exercise progress of one training day.
class DaySummaryScreen extends ConsumerStatefulWidget {
  const DaySummaryScreen({required this.day, super.key});

  final DateTime day;

  @override
  ConsumerState<DaySummaryScreen> createState() => _DaySummaryScreenState();
}

class _DaySummaryScreenState extends ConsumerState<DaySummaryScreen> {
  /// Decided once, as soon as the user is known, so marking the prompt as
  /// shown does not hide the card while the user is reading it.
  bool? _showGuestCard;

  bool _decideGuestCard() {
    final decided = _showGuestCard;
    if (decided != null) return decided;
    final user = ref.watch(authStateProvider).value;
    if (user == null) return false;
    final show =
        user.isAnonymous && !ref.read(settingsProvider).summaryGuestPromptShown;
    _showGuestCard = show;
    if (show) {
      // Not during build: updating a provider there is not allowed.
      unawaited(
        Future.microtask(
          ref.read(settingsProvider.notifier).markSummaryGuestPromptShown,
        ),
      );
    }
    return show;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final summary = ref.watch(daySummaryProvider(widget.day));
    final showGuestCard = _decideGuestCard();

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.summaryTitle),
            Text(
              DateFormat.yMMMEd(locale).format(widget.day),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
      body: switch (summary) {
        AsyncData(:final value) when value.isEmpty => Center(
          child: Text(l10n.summaryEmpty),
        ),
        AsyncData(:final value) => _Body(
          summary: value,
          showGuestCard: showGuestCard,
        ),
        AsyncError() => Center(child: Text(l10n.errorUnknown)),
        _ => const Center(child: CircularProgressIndicator()),
      },
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.summaryDone),
          ),
        ),
      ),
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body({required this.summary, required this.showGuestCard});

  final DaySummary summary;
  final bool showGuestCard;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final language = Localizations.localeOf(context).languageCode;
    final unit = ref.watch(settingsProvider.select((s) => s.weightUnit));
    final exercises = {
      for (final e in ref.watch(exercisesProvider).value ?? const <Exercise>[])
        e.id: e,
    };
    String name(String id) => exercises[id]?.localizedName(language) ?? id;
    final heading = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
    );
    final estimate = ref.watch(dayWorkoutEstimateProvider(summary.day));

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: AppSpacing.sm,
          crossAxisSpacing: AppSpacing.sm,
          childAspectRatio: 2.2,
          children: [
            SummaryStat(
              label: l10n.summaryExercises,
              value: '${summary.exercises.length}',
            ),
            SummaryStat(label: l10n.summarySets, value: '${summary.setCount}'),
            SummaryStat(label: l10n.summaryReps, value: '${summary.reps}'),
            SummaryStat(
              label: l10n.summaryVolume,
              value:
                  '${formatVolume(locale, unit, summary.volumeKg)} '
                  '${unit.symbol}',
            ),
          ],
        ),
        // Shown only when the profile has a body weight.
        if (estimate != null) ...[
          const SizedBox(height: AppSpacing.sm),
          SummaryStat(
            label: l10n.summaryCalories,
            value: l10n.caloriesValue(
              NumberFormat.decimalPattern(locale).format(estimate.kcal.round()),
            ),
          ),
        ],
        if (summary.prs.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xl),
          Text(l10n.summaryRecords, style: heading),
          for (final pr in summary.prs)
            SummaryRecordTile(
              record: pr,
              exerciseName: name(pr.exerciseId),
              unit: unit,
            ),
        ],
        const SizedBox(height: AppSpacing.xl),
        Text(l10n.summaryExercisesTitle, style: heading),
        for (final line in summary.exercises)
          SummaryExerciseLine(
            line: line,
            exerciseName: name(line.exerciseId),
            unit: unit,
          ),
        if (showGuestCard) ...[
          const SizedBox(height: AppSpacing.xl),
          GuestCard(
            title: l10n.guestCardTitle,
            body: l10n.guestBanner,
            actionLabel: l10n.createAccount,
            onAction: () => context.push('/sign-up'),
          ),
        ],
      ],
    );
  }
}
