import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/explore/presentation/program_labels.dart';
import 'package:primallift/features/explore/presentation/program_providers.dart';
import 'package:primallift/features/explore/presentation/widgets/program_action_bar.dart';
import 'package:primallift/features/explore/presentation/widgets/program_day_card.dart';
import 'package:primallift/features/explore/presentation/widgets/program_header.dart';
import 'package:primallift/features/explore/presentation/widgets/program_week_strip.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Full page of one program: overview, weekly schedule and each session's
/// exercises. Tapping an exercise opens the set logger for today.
class ProgramDetailScreen extends ConsumerWidget {
  const ProgramDetailScreen({required this.programId, super.key});

  final String programId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final program = ref.watch(programByIdProvider(programId));

    if (program == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text(l10n.programNotFound)),
      );
    }

    void openLog(String exerciseId) =>
        unawaited(context.push('/exercise-log/$exerciseId'));

    return Scaffold(
      bottomNavigationBar: ProgramActionBar(program: program),
      body: CustomScrollView(
        slivers: [
          ProgramHeader(program: program),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.xxl + MediaQuery.paddingOf(context).bottom,
            ),
            sliver: SliverList.list(
              children: [
                _Stats(program: program),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  program.kind.description(l10n),
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(height: 1.5),
                ),
                _SectionTitle(l10n.programWeekTitle),
                ProgramWeekStrip(schedule: program.weekSchedule),
                _SectionTitle(l10n.programSessionsTitle),
                Text(
                  l10n.programTapToLog,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                for (final (i, day) in program.days.indexed) ...[
                  const SizedBox(height: AppSpacing.md),
                  ProgramDayCard(
                    day: day,
                    index: i + 1,
                    onExerciseTap: openLog,
                    // Opens the editor prefilled: nothing is saved until
                    // the user taps Save there.
                    onSaveAsRoutine: () => unawaited(
                      context.push(
                        '/routine-edit',
                        extra: RoutineDraft(
                          name: day.kind.title(l10n),
                          exercises: day.exercises,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.xxl,
        bottom: AppSpacing.md,
      ),
      child: Semantics(
        header: true,
        child: Text(
          text,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}

class _Stats extends StatelessWidget {
  const _Stats({required this.program});

  final Program program;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        Expanded(
          child: _StatTile(
            icon: Icons.calendar_today_rounded,
            label: l10n.programDaysPerWeek(program.daysPerWeek),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _StatTile(
            icon: Icons.fitness_center_rounded,
            label: l10n.programExerciseCount(program.exerciseCount),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _StatTile(
            icon: Icons.signal_cellular_alt_rounded,
            label: program.level.label(l10n),
          ),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
      ),
      child: Column(
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.primary),
          const SizedBox(height: AppSpacing.sm),
          Text(
            label,
            textAlign: TextAlign.center,
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
