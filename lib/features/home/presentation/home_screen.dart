import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/explore/presentation/program_providers.dart';
import 'package:primallift/features/home/presentation/home_providers.dart';
import 'package:primallift/features/home/presentation/widgets/calories_card.dart';
import 'package:primallift/features/home/presentation/widgets/home_shortcuts_carousel.dart';
import 'package:primallift/features/home/presentation/widgets/no_program_card.dart';
import 'package:primallift/features/home/presentation/widgets/today_card.dart';
import 'package:primallift/features/home/presentation/widgets/week_card.dart';
import 'package:primallift/features/profile/presentation/profile_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/domain/week_summary.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Home tab: greeting, today's session of the current program (or the way
/// to pick one), other ways to train, today's calories and the week's
/// activity.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final today = ref.watch(todayProvider);
    final week = ref.watch(currentWeekProvider);
    final program = ref.watch(currentProgramProvider);
    final unit = ref.watch(settingsProvider.select((s) => s.weightUnit));
    final name = ref.watch(profileProvider.select((p) => p.displayName));
    // While the first query runs, show an empty week rather than a spinner:
    // it resolves from the local database almost instantly.
    final sets = ref.watch(weekSetsProvider).value ?? const [];
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg + bottomInset,
          ),
          children: [
            Text(
              DateFormat.MMMMEEEEd(locale).format(today),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Semantics(
              header: true,
              child: Text(
                l10n.homeGreeting(
                  (name == null || name.trim().isEmpty)
                      ? l10n.athleteFallback
                      : name.trim(),
                ),
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            if (program == null)
              const NoProgramCard()
            else
              TodayCard(
                program: program,
                today: today,
                loggedToday: TrainingSummary.exercisesOn(sets, today),
              ),
            const SizedBox(height: AppSpacing.lg),
            const HomeShortcutsCarousel(),
            const SizedBox(height: AppSpacing.lg),
            const CaloriesCard(),
            const SizedBox(height: AppSpacing.lg),
            WeekCard(
              week: week,
              today: today,
              summary: summarize(sets),
              goal: ref.watch(goalProgressProvider),
              unit: unit,
              program: program,
            ),
          ],
        ),
      ),
    );
  }
}
