import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';
import 'package:primallift/features/routines/presentation/target_label.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Opens the target editor for [initial]; returns the new target, or null
/// when dismissed.
Future<ProgramExercise?> showTargetSheet(
  BuildContext context,
  ProgramExercise initial,
) => showModalBottomSheet<ProgramExercise>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => TargetSheet(initial: initial),
);

/// Sets, unit and rep range (or hold time) of one exercise of a routine.
class TargetSheet extends ConsumerStatefulWidget {
  const TargetSheet({required this.initial, super.key});

  final ProgramExercise initial;

  @override
  ConsumerState<TargetSheet> createState() => _TargetSheetState();
}

class _TargetSheetState extends ConsumerState<TargetSheet> {
  late ProgramExercise _target = widget.initial;

  void _set(ProgramExercise next) => setState(() => _target = next);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final language = Localizations.localeOf(context).languageCode;
    final name = ref
        .watch(exerciseByIdProvider(_target.exerciseId))
        .value
        ?.localizedName(language);
    final t = _target;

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
              name ?? '',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              t.targetLabel(l10n),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            SegmentedButton<TargetUnit>(
              segments: [
                ButtonSegment(
                  value: TargetUnit.reps,
                  label: Text(l10n.targetReps),
                ),
                ButtonSegment(
                  value: TargetUnit.seconds,
                  label: Text(l10n.targetSeconds),
                ),
              ],
              selected: {t.unit},
              onSelectionChanged: (s) => _set(t.withUnit(s.single)),
            ),
            const SizedBox(height: AppSpacing.md),
            _Stepper(
              label: l10n.targetSets,
              value: t.sets,
              onChanged: (v) => _set(t.withSets(v)),
              min: TargetLimits.minSets,
              max: TargetLimits.maxSets,
            ),
            if (t.unit == TargetUnit.reps) ...[
              _Stepper(
                label: l10n.targetMinReps,
                value: t.min,
                onChanged: (v) => _set(t.withMinReps(v)),
                min: TargetLimits.minReps,
                max: TargetLimits.maxReps,
              ),
              _Stepper(
                label: l10n.targetMaxReps,
                value: t.max,
                onChanged: (v) => _set(t.withMaxReps(v)),
                min: TargetLimits.minReps,
                max: TargetLimits.maxReps,
              ),
            ] else
              _Stepper(
                label: l10n.targetHold,
                value: t.max,
                step: TargetLimits.secondsStep,
                onChanged: (v) => _set(t.withSeconds(v)),
                min: TargetLimits.minSeconds,
                max: TargetLimits.maxSeconds,
              ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(_target),
              child: Text(l10n.targetDone),
            ),
          ],
        ),
      ),
    );
  }
}

/// A labelled value with − and + buttons (48×48 touch targets).
class _Stepper extends StatelessWidget {
  const _Stepper({
    required this.label,
    required this.value,
    required this.onChanged,
    required this.min,
    required this.max,
    this.step = 1,
  });

  final String label;
  final int value;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;
  final int step;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(child: Text(label, style: theme.textTheme.bodyLarge)),
          IconButton.filledTonal(
            tooltip: l10n.targetDecrease(label),
            onPressed: value > min ? () => onChanged(value - step) : null,
            icon: const Icon(Icons.remove_rounded),
          ),
          SizedBox(
            width: 56,
            child: Text(
              '$value',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          IconButton.filledTonal(
            tooltip: l10n.targetIncrease(label),
            onPressed: value < max ? () => onChanged(value + step) : null,
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      ),
    );
  }
}
