import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/explore/presentation/program_providers.dart';
import 'package:primallift/features/explore/presentation/widgets/program_card.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Explore > Programs: the ready-made programs to follow.
class ExploreProgramsTab extends ConsumerWidget {
  const ExploreProgramsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final programs = ref.watch(programsProvider);
    final activeId = ref.watch(
      activeProgramProvider.select((a) => a?.programId),
    );
    // The floating nav bar sits over the bottom; let the list scroll under it.
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return ListView.separated(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg + bottomInset,
      ),
      itemCount: programs.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.lg),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Text(
            l10n.exploreSubtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          );
        }
        final program = programs[index - 1];
        return ProgramCard(
          program: program,
          isActive: program.id == activeId,
          onTap: () => unawaited(context.push('/program/${program.id}')),
        );
      },
    );
  }
}
