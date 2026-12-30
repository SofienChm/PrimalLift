import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/routines/domain/custom_program.dart';
import 'package:primallift/features/routines/domain/routine.dart';
import 'package:primallift/features/routines/presentation/custom_program_providers.dart';
import 'package:primallift/features/routines/presentation/routine_providers.dart';
import 'package:primallift/features/routines/presentation/widgets/library_cards.dart';
import 'package:primallift/features/routines/presentation/widgets/program_share_controls.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// One of the user's custom programs: its routines in order. Tapping a
/// routine opens it (and from there the set logger).
class CustomProgramDetailScreen extends ConsumerWidget {
  const CustomProgramDetailScreen({required this.programId, super.key});

  final String programId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final program = ref.watch(customProgramByIdProvider(programId));

    return switch (program) {
      AsyncData(value: final CustomProgram value) => _Loaded(program: value),
      AsyncData() || AsyncError() => Scaffold(
        appBar: AppBar(),
        body: Center(child: Text(l10n.customProgramNotFound)),
      ),
      _ => Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      ),
    };
  }
}

enum _Menu { delete }

class _Loaded extends ConsumerWidget {
  const _Loaded({required this.program});

  final CustomProgram program;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final routines = program.routinesFrom(
      ref.watch(routinesProvider).value ?? const <Routine>[],
    );

    Future<void> delete() async {
      // Taken now: once deleted, this widget is replaced by "not found".
      final navigator = Navigator.of(context);
      final actions = ref.read(customProgramActionsProvider);
      if (!await _confirmDelete(context, l10n)) return;
      await actions.delete(program.id);
      navigator.pop();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(program.name),
        actions: [
          ShareProgramButton(program: program, routines: routines),
          IconButton(
            tooltip: l10n.routineEdit,
            icon: const Icon(Icons.edit_rounded),
            onPressed: () =>
                unawaited(context.push('/custom-program/${program.id}/edit')),
          ),
          PopupMenuButton<_Menu>(
            tooltip: l10n.routineMore,
            onSelected: (_) => unawaited(delete()),
            itemBuilder: (context) => [
              PopupMenuItem(
                value: _Menu.delete,
                child: Text(l10n.customProgramDelete),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.lg,
          AppSpacing.xxl + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          ShareStatusCard(program: program, routines: routines),
          Text(
            routines.isEmpty
                ? l10n.customProgramNoRoutinesLeft
                : '${l10n.customProgramRoutineCount(routines.length)} · '
                      '${l10n.customProgramTapRoutine}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          for (final (index, routine) in routines.indexed) ...[
            LibraryItemCard(
              title: routine.name,
              subtitle: l10n.programExerciseCount(routine.exercises.length),
              leading: Text(
                '${index + 1}',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              onTap: () => unawaited(context.push('/routine/${routine.id}')),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
        ],
      ),
    );
  }

  static Future<bool> _confirmDelete(
    BuildContext context,
    AppLocalizations l10n,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.customProgramDeleteTitle),
        content: Text(l10n.customProgramDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.routineDeleteConfirm),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }
}
