import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/routines/domain/custom_program.dart';
import 'package:primallift/features/routines/domain/custom_program_draft.dart';
import 'package:primallift/features/routines/domain/routine.dart';
import 'package:primallift/features/routines/presentation/custom_program_providers.dart';
import 'package:primallift/features/routines/presentation/routine_providers.dart';
import 'package:primallift/features/routines/presentation/widgets/custom_program_editor_list.dart';
import 'package:primallift/features/routines/presentation/widgets/routine_picker_sheet.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Creates a custom program, or edits the one with [programId].
class CustomProgramEditorScreen extends ConsumerWidget {
  const CustomProgramEditorScreen({this.programId, super.key});

  final String? programId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final routines = ref.watch(routinesProvider);
    final id = programId;
    // Read once: the editor keeps its own draft from then on.
    final program = id == null
        ? const AsyncData<CustomProgram?>(null)
        : ref.watch(customProgramByIdProvider(id));

    return switch ((program, routines)) {
      (AsyncData(:final value), AsyncData(value: final live))
          when id == null || value != null =>
        _Editor(
          initial: value == null
              ? const CustomProgramDraft()
              : CustomProgramDraft.of(value, {for (final r in live) r.id}),
        ),
      (AsyncError(), _) ||
      (_, AsyncError()) ||
      (AsyncData(), AsyncData()) => Scaffold(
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

class _Editor extends ConsumerStatefulWidget {
  const _Editor({required this.initial});

  final CustomProgramDraft initial;

  @override
  ConsumerState<_Editor> createState() => _EditorState();
}

class _EditorState extends ConsumerState<_Editor> {
  late CustomProgramDraft _draft = widget.initial;
  late final TextEditingController _name = TextEditingController(
    text: widget.initial.name,
  );
  bool _dirty = false;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _update(CustomProgramDraft next) => setState(() {
    _draft = next;
    _dirty = true;
  });

  Future<void> _addRoutines(List<Routine> all) async {
    final present = _draft.routineIds.toSet();
    final ids = await showRoutinePickerSheet(
      context,
      routines: [
        for (final r in all)
          if (!present.contains(r.id)) r,
      ],
      hasAnyRoutine: all.isNotEmpty,
      maxNew: CustomProgramDraft.maxRoutines - _draft.routineIds.length,
    );
    if (ids != null && ids.isNotEmpty) _update(_draft.addAll(ids));
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    setState(() => _saving = true);
    try {
      final id = await ref.read(customProgramActionsProvider).save(_draft);
      _dirty = false;
      messenger.showSnackBar(SnackBar(content: Text(l10n.customProgramSaved)));
      // A new program opens its page; an edited one returns to it.
      if (_draft.isNew) {
        unawaited(router.pushReplacement('/custom-program/$id'));
      } else if (router.canPop()) {
        router.pop();
      } else {
        router.go('/custom-program/$id');
      }
    } on Exception {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.customProgramSaveError)),
      );
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Live, so a routine created from the picker can be added at once.
    final all = ref.watch(routinesProvider).value ?? const <Routine>[];
    final byId = {for (final r in all) r.id: r};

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
            _draft.isNew
                ? l10n.customProgramNewTitle
                : l10n.customProgramEditTitle,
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
          child: CustomProgramEditorList(
            draft: _draft,
            routinesById: byId,
            nameController: _name,
            onRename: (value) => _update(_draft.rename(value)),
            onRemove: (index) => _update(_draft.removeAt(index)),
            onReorder: (from, to) => _update(_draft.reorder(from, to)),
            onAdd: () => unawaited(_addRoutines(all)),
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
        content: Text(l10n.customProgramDiscardBody),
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
