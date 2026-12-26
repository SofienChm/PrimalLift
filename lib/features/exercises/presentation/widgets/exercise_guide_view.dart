import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/exercise_guide.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';
import 'package:primallift/features/exercises/presentation/equipment_ui.dart';
import 'package:primallift/features/exercises/presentation/muscle_group_ui.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Muscles, equipment, steps and tips of [exercise]. [guide] is null while
/// the exercise has no written guide yet.
class ExerciseGuideView extends StatelessWidget {
  const ExerciseGuideView({
    required this.exercise,
    required this.guide,
    super.key,
  });

  final Exercise exercise;
  final ExerciseGuide? guide;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final language = Localizations.localeOf(context).languageCode;
    final guide = this.guide;
    final steps = guide?.localizedSteps(language) ?? const <String>[];
    final tips = guide?.localizedTips(language) ?? const <String>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Heading(l10n.exerciseMuscles),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            _Pill(exercise.primaryMuscle.label(l10n), primary: true),
            for (final muscle
                in guide?.secondaryMuscles ?? const <MuscleGroup>[])
              _Pill(muscle.label(l10n)),
          ],
        ),
        _Heading(l10n.exerciseEquipment),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            if (exercise.equipment.isEmpty) _Pill(l10n.exerciseBodyweight),
            for (final item in exercise.equipment) _Pill(item.label(l10n)),
          ],
        ),
        if (steps.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.xl),
            child: Text(
              l10n.exerciseNoGuide,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else ...[
          _Heading(l10n.exerciseSteps),
          for (var i = 0; i < steps.length; i++)
            _Line(leading: '${i + 1}', text: steps[i]),
        ],
        if (tips.isNotEmpty) ...[
          _Heading(l10n.exerciseTips),
          for (final tip in tips) _Line(text: tip),
        ],
      ],
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.xl,
        bottom: AppSpacing.md,
      ),
      child: Semantics(
        header: true,
        child: Text(
          text,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill(this.label, {this.primary = false});

  final String label;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = primary ? scheme.primary : scheme.onSurface;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: primary ? 0.16 : 0.08),
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs + 2,
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// A numbered step ([leading] set) or a bulleted tip.
class _Line extends StatelessWidget {
  const _Line({required this.text, this.leading});

  final String text;
  final String? leading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final leading = this.leading;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 28,
            child: leading == null
                ? Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.check_circle_outline_rounded,
                      size: 18,
                      color: theme.colorScheme.primary,
                    ),
                  )
                : Text(
                    leading,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
          ),
          Expanded(child: Text(text, style: theme.textTheme.bodyLarge)),
        ],
      ),
    );
  }
}
