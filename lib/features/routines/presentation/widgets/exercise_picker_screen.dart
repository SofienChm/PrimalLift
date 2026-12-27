import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/exercise_filter.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/exercises/presentation/muscle_group_ui.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_media.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Lets the user tick exercises to add to a routine. Pops with their ids in
/// the order they were ticked.
class ExercisePickerScreen extends ConsumerStatefulWidget {
  const ExercisePickerScreen({
    required this.alreadyAdded,
    required this.maxNew,
    super.key,
  });

  /// Shown ticked and locked.
  final Set<String> alreadyAdded;

  /// How many more the routine can hold.
  final int maxNew;

  @override
  ConsumerState<ExercisePickerScreen> createState() =>
      _ExercisePickerScreenState();
}

class _ExercisePickerScreenState extends ConsumerState<ExercisePickerScreen> {
  final _picked = <String>[];
  String _query = '';

  void _toggle(String id) => setState(() {
    if (!_picked.remove(id) && _picked.length < widget.maxNew) _picked.add(id);
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final all = ref.watch(exercisesProvider).value ?? const <Exercise>[];
    final shown = searchExercises(all, _query);
    final full = _picked.length >= widget.maxNew;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.routineAddExercises)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.sm,
            ),
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: l10n.pickerSearchHint,
                prefixIcon: const Icon(Icons.search_rounded),
              ),
            ),
          ),
          Expanded(
            child: shown.isEmpty && _query.trim().isNotEmpty
                ? Center(child: Text(l10n.librarySearchEmpty))
                : ListView.builder(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    itemCount: shown.length,
                    itemBuilder: (context, index) {
                      final exercise = shown[index];
                      final locked = widget.alreadyAdded.contains(exercise.id);
                      final picked = _picked.contains(exercise.id);
                      return _PickerRow(
                        exercise: exercise,
                        checked: locked || picked,
                        enabled: !locked && (picked || !full),
                        subtitle: locked ? l10n.pickerAlreadyAdded : null,
                        onTap: () => _toggle(exercise.id),
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: FilledButton(
            onPressed: _picked.isEmpty
                ? null
                : () => Navigator.of(context).pop(List.of(_picked)),
            child: Text(l10n.pickerAdd(_picked.length)),
          ),
        ),
      ),
    );
  }
}

class _PickerRow extends StatelessWidget {
  const _PickerRow({
    required this.exercise,
    required this.checked,
    required this.enabled,
    required this.onTap,
    this.subtitle,
  });

  final Exercise exercise;
  final bool checked;
  final bool enabled;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final language = Localizations.localeOf(context).languageCode;
    final subtitle = this.subtitle;
    return CheckboxListTile(
      value: checked,
      onChanged: enabled ? (_) => onTap() : null,
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      secondary: ClipRRect(
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        child: SizedBox.square(
          dimension: 48,
          child: ExerciseMedia(
            exerciseId: exercise.id,
            image: exercise.image,
            iconAsset: exercise.primaryMuscle.iconAsset,
          ),
        ),
      ),
      title: Text(
        exercise.localizedName(language),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: subtitle == null ? null : Text(subtitle),
    );
  }
}
