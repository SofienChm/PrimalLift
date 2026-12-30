import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/routines/domain/custom_program_draft.dart';
import 'package:primallift/features/routines/domain/routine.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Body of the custom program editor: name, reorderable routines, add
/// button.
class CustomProgramEditorList extends StatelessWidget {
  const CustomProgramEditorList({
    required this.draft,
    required this.routinesById,
    required this.nameController,
    required this.onRename,
    required this.onRemove,
    required this.onReorder,
    required this.onAdd,
    super.key,
  });

  final CustomProgramDraft draft;

  /// The user's live routines, to show names and exercise counts.
  final Map<String, Routine> routinesById;
  final TextEditingController nameController;
  final ValueChanged<String> onRename;
  final ValueChanged<int> onRemove;
  final void Function(int oldIndex, int newIndex) onReorder;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return ReorderableListView.builder(
      buildDefaultDragHandles: false,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.only(
        bottom: AppSpacing.xxl + MediaQuery.paddingOf(context).bottom,
      ),
      header: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.sm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: nameController,
              onChanged: onRename,
              maxLength: CustomProgramDraft.maxNameLength,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                labelText: l10n.customProgramNameLabel,
                hintText: l10n.customProgramNameHint,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Semantics(
              header: true,
              child: Text(
                l10n.customProgramRoutinesTitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              draft.routineIds.isEmpty
                  ? l10n.customProgramNoRoutines
                  : l10n.customProgramEditHint,
              style: muted,
            ),
          ],
        ),
      ),
      footer: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            OutlinedButton.icon(
              onPressed: draft.isFull ? null : onAdd,
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.customProgramAddRoutines),
            ),
            if (draft.isFull) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.customProgramFull(CustomProgramDraft.maxRoutines),
                textAlign: TextAlign.center,
                style: muted,
              ),
            ],
          ],
        ),
      ),
      itemCount: draft.routineIds.length,
      onReorder: onReorder,
      itemBuilder: (context, index) {
        final id = draft.routineIds[index];
        final routine = routinesById[id];
        return _Row(
          key: ValueKey(id),
          index: index,
          name: routine?.name ?? '…',
          exercises: routine?.exercises.length ?? 0,
          onRemove: () => onRemove(index),
        );
      },
    );
  }
}

/// A routine with its position, remove button and drag handle. The handle
/// starts the drag at once (no long press), as in the routine editor.
class _Row extends StatelessWidget {
  const _Row({
    required this.index,
    required this.name,
    required this.exercises,
    required this.onRemove,
    super.key,
  });

  final int index;
  final String name;
  final int exercises;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    return Material(
      type: MaterialType.transparency,
      child: Row(
        children: [
          Expanded(
            child: ListTile(
              contentPadding: const EdgeInsets.only(left: AppSpacing.lg),
              leading: CircleAvatar(
                backgroundColor: scheme.primary.withValues(alpha: 0.15),
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    color: scheme.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              title: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
              subtitle: Text(l10n.programExerciseCount(exercises)),
            ),
          ),
          IconButton(
            tooltip: l10n.routineRemoveExercise(name),
            icon: Icon(Icons.close_rounded, color: scheme.onSurfaceVariant),
            onPressed: onRemove,
          ),
          ReorderableDragStartListener(
            index: index,
            child: Semantics(
              label: l10n.routineReorder(name),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.sm,
                  AppSpacing.md,
                  AppSpacing.lg,
                  AppSpacing.md,
                ),
                child: Icon(
                  Icons.drag_handle_rounded,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
