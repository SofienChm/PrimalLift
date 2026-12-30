import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/routines/domain/routine.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Lets the user tick routines to add to a program. Returns their ids in the
/// list's order, or null when closed. [routines] are the ones not in the
/// program yet; at most [maxNew] can be ticked.
Future<List<String>?> showRoutinePickerSheet(
  BuildContext context, {
  required List<Routine> routines,
  required bool hasAnyRoutine,
  required int maxNew,
}) => showModalBottomSheet<List<String>>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => _RoutinePicker(
    routines: routines,
    hasAnyRoutine: hasAnyRoutine,
    maxNew: maxNew,
  ),
);

class _RoutinePicker extends StatefulWidget {
  const _RoutinePicker({
    required this.routines,
    required this.hasAnyRoutine,
    required this.maxNew,
  });

  final List<Routine> routines;
  final bool hasAnyRoutine;
  final int maxNew;

  @override
  State<_RoutinePicker> createState() => _RoutinePickerState();
}

class _RoutinePickerState extends State<_RoutinePicker> {
  final _picked = <String>{};

  void _toggle(String id) => setState(() {
    if (!_picked.remove(id) && _picked.length < widget.maxNew) _picked.add(id);
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    final Widget body;
    if (!widget.hasAnyRoutine) {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.routinePickerNone, style: muted),
          const SizedBox(height: AppSpacing.lg),
          FilledButton.icon(
            onPressed: () {
              final router = GoRouter.of(context);
              Navigator.of(context).pop();
              unawaited(router.push('/routine-edit'));
            },
            icon: const Icon(Icons.add_rounded),
            label: Text(l10n.routinesCreate),
          ),
        ],
      );
    } else if (widget.routines.isEmpty) {
      body = Text(l10n.routinePickerAllAdded, style: muted);
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Flexible(
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final routine in widget.routines)
                  CheckboxListTile(
                    value: _picked.contains(routine.id),
                    onChanged: (_) => _toggle(routine.id),
                    contentPadding: EdgeInsets.zero,
                    title: Text(routine.name),
                    subtitle: Text(
                      l10n.programExerciseCount(routine.exercises.length),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          FilledButton(
            onPressed: _picked.isEmpty
                ? null
                : () => Navigator.of(context).pop([
                    for (final r in widget.routines)
                      if (_picked.contains(r.id)) r.id,
                  ]),
            child: Text(l10n.routinePickerAdd(_picked.length)),
          ),
        ],
      );
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.customProgramAddRoutines,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Flexible(child: body),
          ],
        ),
      ),
    );
  }
}
