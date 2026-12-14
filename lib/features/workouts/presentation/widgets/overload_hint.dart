import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/features/workouts/domain/overload_advisor.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// One-line progressive overload tip under "Last time".
class OverloadHint extends StatelessWidget {
  const OverloadHint({required this.advice, required this.unit, super.key});

  final OverloadAdvice advice;
  final WeightUnit unit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    String weight(double value) => '${formatNumber(value)} ${unit.symbol}';
    final text = switch (advice) {
      AddWeightAdvice(:final reps, weight: final w) => l10n.overloadAddWeight(
        reps,
        weight(w),
      ),
      MoreRepsAdvice(weight: final w?) => l10n.overloadMoreReps(weight(w)),
      MoreRepsAdvice() => l10n.overloadMoreRepsBodyweight,
    };

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.tips_and_updates_outlined,
          size: 20,
          color: theme.colorScheme.primary,
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
