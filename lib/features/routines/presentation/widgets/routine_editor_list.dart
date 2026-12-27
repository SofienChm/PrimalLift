import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';
import 'package:primallift/features/routines/presentation/widgets/routine_exercise_tile.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Body of the routine editor: name, reorderable exercises, add button.
class RoutineEditorList extends StatelessWidget {
  const RoutineEditorList({
    required this.draft,
    required this.nameController,
    required this.onRename,
    required this.onTapExercise,
    required this.onRemove,
    required this.onReorder,
    required this.onAdd,
    super.key,
  });

  final RoutineDraft draft;
  final TextEditingController nameController;
  final ValueChanged<String> onRename;
  final ValueChanged<int> onTapExercise;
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
              maxLength: RoutineDraft.maxNameLength,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                labelText: l10n.routineNameLabel,
                hintText: l10n.routineNameHint,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Semantics(
              header: true,
              child: Text(
                l10n.routineExercisesTitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              draft.exercises.isEmpty
                  ? l10n.routineNoExercises
                  : l10n.routineEditHint,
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
              label: Text(l10n.routineAddExercises),
            ),
            if (draft.isFull) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.routineFull(RoutineDraft.maxExercises),
                textAlign: TextAlign.center,
                style: muted,
              ),
            ],
          ],
        ),
      ),
      itemCount: draft.exercises.length,
      onReorder: onReorder,
      itemBuilder: (context, index) {
        final item = draft.exercises[index];
        return _EditorRow(
          key: ValueKey(item.exerciseId),
          index: index,
          onRemove: () => onRemove(index),
          exerciseId: item.exerciseId,
          child: RoutineExerciseTile(
            item: item,
            onTap: () => onTapExercise(index),
          ),
        );
      },
    );
  }
}

/// A tile with its remove button and drag handle. The handle starts the
/// drag at once (no long press), which beginners find more easily.
class _EditorRow extends ConsumerWidget {
  const _EditorRow({
    required this.index,
    required this.child,
    required this.onRemove,
    required this.exerciseId,
    super.key,
  });

  final int index;
  final Widget child;
  final VoidCallback onRemove;
  final String exerciseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final language = Localizations.localeOf(context).languageCode;
    final name =
        ref
            .watch(exerciseByIdProvider(exerciseId))
            .value
            ?.localizedName(
              language,
            ) ??
        exerciseId;

    return Material(
      type: MaterialType.transparency,
      child: Row(
        children: [
          Expanded(child: child),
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
