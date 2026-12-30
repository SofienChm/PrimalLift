import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/routines/domain/routine.dart';
import 'package:primallift/features/routines/presentation/routine_providers.dart';
import 'package:primallift/features/routines/presentation/widgets/library_cards.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// "My routines" on the Library tab: the user's routines, or an invitation
/// to build the first one.
class RoutinesSection extends ConsumerWidget {
  const RoutinesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final routines = ref.watch(routinesProvider).value ?? const <Routine>[];
    void create() => unawaited(context.push('/routine-edit'));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LibrarySectionHeader(
          title: l10n.routinesTitle,
          newLabel: l10n.routinesNew,
          onNew: routines.isEmpty ? null : create,
        ),
        const SizedBox(height: AppSpacing.sm),
        if (routines.isEmpty)
          EmptyInviteCard(
            icon: Icons.playlist_add_rounded,
            title: l10n.routinesEmptyTitle,
            body: l10n.routinesEmptyBody,
            action: l10n.routinesCreate,
            onAction: create,
          )
        else
          for (final routine in routines) ...[
            LibraryItemCard(
              title: routine.name,
              subtitle: l10n.programExerciseCount(routine.exercises.length),
              onTap: () => unawaited(context.push('/routine/${routine.id}')),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
      ],
    );
  }
}
