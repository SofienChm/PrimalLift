import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:primallift/core/theme/app_colors.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/workouts/presentation/widgets/pr_badge.dart';

/// Width of the set-number column, shared with the header row.
const double setNumberWidth = 40;

/// One set of the logging screen: number, weight, reps, a "done" check that
/// starts the rest timer, and a remove button.
class SetRow extends StatelessWidget {
  const SetRow({
    required this.index,
    required this.weight,
    required this.reps,
    required this.onWeightChanged,
    required this.onRepsChanged,
    required this.onRemove,
    required this.removeLabel,
    required this.done,
    required this.onDone,
    required this.doneLabel,
    this.weightHint,
    this.repsHint,
    this.isPr = false,
    super.key,
  });

  final int index;

  /// Whether this saved set is a personal record.
  final bool isPr;
  final String weight;
  final String reps;

  /// Values of the same set last time, shown greyed in the empty fields.
  final String? weightHint;
  final String? repsHint;
  final ValueChanged<String> onWeightChanged;
  final ValueChanged<String> onRepsChanged;
  final VoidCallback onRemove;
  final String removeLabel;
  final bool done;
  final VoidCallback onDone;
  final String doneLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        SizedBox(
          width: setNumberWidth,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$index',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (isPr) const PrBadge(compact: true),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _NumberField(
            value: weight,
            hint: weightHint,
            decimal: true,
            onChanged: onWeightChanged,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _NumberField(
            value: reps,
            hint: repsHint,
            decimal: false,
            onChanged: onRepsChanged,
          ),
        ),
        IconButton(
          tooltip: doneLabel,
          isSelected: done,
          onPressed: onDone,
          color: theme.colorScheme.onSurfaceVariant,
          selectedIcon: const Icon(
            Icons.check_circle_rounded,
            color: AppColors.success,
          ),
          icon: const Icon(Icons.check_circle_outline_rounded),
        ),
        IconButton(
          tooltip: removeLabel,
          onPressed: onRemove,
          icon: const Icon(Icons.close_rounded),
        ),
      ],
    );
  }
}

class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.value,
    required this.decimal,
    required this.onChanged,
    this.hint,
  });

  final String value;
  final String? hint;
  final bool decimal;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextFormField(
      initialValue: value,
      onChanged: onChanged,
      // Number pads have no "done" key: any tap outside the fields (screen,
      // check or remove button) closes the keyboard. Tapping another field
      // is not "outside", so moving between fields keeps it open.
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      textAlign: TextAlign.center,
      textInputAction: TextInputAction.next,
      keyboardType: TextInputType.numberWithOptions(decimal: decimal),
      inputFormatters: [
        if (decimal)
          FilteringTextInputFormatter.allow(RegExp(r'^\d{0,4}([.,]\d{0,2})?'))
        else
          FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(decimal ? 7 : 3),
      ],
      style: theme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      decoration: InputDecoration(
        isDense: true,
        hintText: hint,
        hintStyle: theme.textTheme.titleMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: AppSpacing.md,
          horizontal: AppSpacing.sm,
        ),
      ),
    );
  }
}
