import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/routines/domain/routine.dart';
import 'package:primallift/features/routines/presentation/routine_providers.dart';
import 'package:primallift/features/routines/presentation/widgets/routine_exercise_tile.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// One of the user's routines. Tapping an exercise opens the set logger for
/// today, with the routine's target behind the "add weight" tip.
class RoutineDetailScreen extends ConsumerWidget {
  const RoutineDetailScreen({required this.routineId, super.key});

  final String routineId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final routine = ref.watch(routineByIdProvider(routineId));

    return switch (routine) {
      AsyncData(value: final Routine value) => _Loaded(routine: value),
      AsyncData() || AsyncError() => Scaffold(
        appBar: AppBar(),
        body: Center(child: Text(l10n.routineNotFound)),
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
  const _Loaded({required this.routine});

  final Routine routine;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    Future<void> delete() async {
      // Taken now: once deleted, this widget is replaced by "not found".
      final navigator = Navigator.of(context);
      final actions = ref.read(routineActionsProvider);
      if (!await _confirmDelete(context, l10n)) return;
      await actions.delete(routine.id);
      navigator.pop();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(routine.name),
        actions: [
          IconButton(
            tooltip: l10n.routineEdit,
            icon: const Icon(Icons.edit_rounded),
            onPressed: () =>
                unawaited(context.push('/routine/${routine.id}/edit')),
          ),
          PopupMenuButton<_Menu>(
            tooltip: l10n.routineMore,
            onSelected: (_) => unawaited(delete()),
            itemBuilder: (context) => [
              PopupMenuItem(
                value: _Menu.delete,
                child: Text(l10n.routineDelete),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.only(
          top: AppSpacing.sm,
          bottom: AppSpacing.xxl + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              0,
              AppSpacing.lg,
              AppSpacing.sm,
            ),
            child: Text(
              '${l10n.programExerciseCount(routine.exercises.length)} · '
              '${l10n.routineTapToLog}',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          for (final item in routine.exercises)
            RoutineExerciseTile(
              item: item,
              onTap: () => unawaited(
                context.push(
                  '/exercise-log/${item.exerciseId}?routine=${routine.id}',
                ),
              ),
              trailing: Icon(
                Icons.chevron_right_rounded,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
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
        title: Text(l10n.routineDeleteTitle),
        content: Text(l10n.routineDeleteBody),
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
