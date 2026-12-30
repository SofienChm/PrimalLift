import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/routines/domain/custom_program.dart';
import 'package:primallift/features/routines/domain/routine.dart';
import 'package:primallift/features/routines/presentation/custom_program_providers.dart';
import 'package:primallift/features/routines/presentation/routine_providers.dart';
import 'package:primallift/features/routines/presentation/widgets/add_from_code_button.dart';
import 'package:primallift/features/routines/presentation/widgets/library_cards.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// "My programs" on the Library tab: the user's custom programs, or an
/// invitation to build the first one.
class CustomProgramsSection extends ConsumerWidget {
  const CustomProgramsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final programs =
        ref.watch(customProgramsProvider).value ?? const <CustomProgram>[];
    final routines = ref.watch(routinesProvider).value ?? const <Routine>[];
    void create() => unawaited(context.push('/custom-program-edit'));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LibrarySectionHeader(
          title: l10n.customProgramsTitle,
          newLabel: l10n.routinesNew,
          onNew: programs.isEmpty ? null : create,
        ),
        const SizedBox(height: AppSpacing.sm),
        if (programs.isEmpty)
          EmptyInviteCard(
            icon: Icons.library_add_rounded,
            title: l10n.customProgramsEmptyTitle,
            body: l10n.customProgramsEmptyBody,
            action: l10n.customProgramsCreate,
            onAction: create,
          )
        else
          for (final program in programs) ...[
            LibraryItemCard(
              title: program.name,
              subtitle: l10n.customProgramRoutineCount(
                program.routinesFrom(routines).length,
              ),
              icon: Icons.calendar_view_week_rounded,
              onTap: () =>
                  unawaited(context.push('/custom-program/${program.id}')),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
        const SizedBox(height: AppSpacing.sm),
        const AddFromCodeButton(),
      ],
    );
  }
}
