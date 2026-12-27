import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/routines/domain/routine.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';
import 'package:primallift/features/routines/presentation/routine_providers.dart';
import 'package:primallift/features/routines/presentation/widgets/exercise_picker_screen.dart';
import 'package:primallift/features/routines/presentation/widgets/routine_editor_list.dart';
import 'package:primallift/features/routines/presentation/widgets/target_sheet.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Creates a routine, or edits the one with [routineId]. [initial] prefills
/// a new routine (e.g. copied from a program day).
class RoutineEditorScreen extends ConsumerWidget {
  const RoutineEditorScreen({this.routineId, this.initial, super.key});

  final String? routineId;
  final RoutineDraft? initial;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = routineId;
    if (id == null) return _Editor(initial: initial ?? const RoutineDraft());

    final l10n = AppLocalizations.of(context);
    // Read once: the editor keeps its own draft from then on.
    return switch (ref.watch(routineByIdProvider(id))) {
      AsyncData(value: final Routine routine) => _Editor(
        initial: RoutineDraft.of(routine),
      ),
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

class _Editor extends ConsumerStatefulWidget {
  const _Editor({required this.initial});

  final RoutineDraft initial;

  @override
  ConsumerState<_Editor> createState() => _EditorState();
}

class _EditorState extends ConsumerState<_Editor> {
  late RoutineDraft _draft = widget.initial;
  late final TextEditingController _name = TextEditingController(
    text: widget.initial.name,
  );

  /// A prefilled new routine is not saved yet, so leaving asks first too.
  late bool _dirty =
      widget.initial.isNew && widget.initial.exercises.isNotEmpty;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _update(RoutineDraft next) => setState(() {
    _draft = next;
    _dirty = true;
  });

  Future<void> _addExercises() async {
    final ids = await Navigator.of(context).push<List<String>>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => ExercisePickerScreen(
          alreadyAdded: _draft.exerciseIds,
          maxNew: RoutineDraft.maxExercises - _draft.exercises.length,
        ),
      ),
    );
    if (ids != null && ids.isNotEmpty) _update(_draft.addAll(ids));
  }

  Future<void> _editTarget(int index) async {
    final next = await showTargetSheet(context, _draft.exercises[index]);
    if (next != null) _update(_draft.replaceAt(index, next));
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    setState(() => _saving = true);
    try {
      final id = await ref.read(routineActionsProvider).save(_draft);
      _dirty = false;
      messenger.showSnackBar(SnackBar(content: Text(l10n.routineSaved)));
      // A new routine opens its page; an edited one returns to it.
      if (_draft.isNew) {
        unawaited(router.pushReplacement('/routine/$id'));
      } else if (router.canPop()) {
        router.pop();
      } else {
        router.go('/routine/$id');
      }
    } on Exception {
      messenger.showSnackBar(SnackBar(content: Text(l10n.routineSaveError)));
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final navigator = Navigator.of(context);
        if (await _confirmDiscard(context, l10n)) navigator.pop();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            _draft.isNew ? l10n.routineNewTitle : l10n.routineEditTitle,
          ),
          actions: [
            TextButton(
              onPressed: _draft.canSave && !_saving ? _save : null,
              child: Text(l10n.routineSave),
            ),
            const SizedBox(width: AppSpacing.sm),
          ],
        ),
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          behavior: HitTestBehavior.translucent,
          child: RoutineEditorList(
            draft: _draft,
            nameController: _name,
            onRename: (value) => _update(_draft.rename(value)),
            onTapExercise: (index) => unawaited(_editTarget(index)),
            onRemove: (index) => _update(_draft.removeAt(index)),
            onReorder: (from, to) => _update(_draft.reorder(from, to)),
            onAdd: () => unawaited(_addExercises()),
          ),
        ),
      ),
    );
  }

  static Future<bool> _confirmDiscard(
    BuildContext context,
    AppLocalizations l10n,
  ) async {
    final discard = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.logDiscardTitle),
        content: Text(l10n.routineDiscardBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.logKeepEditing),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.logDiscard),
          ),
        ],
      ),
    );
    return discard ?? false;
  }
}
