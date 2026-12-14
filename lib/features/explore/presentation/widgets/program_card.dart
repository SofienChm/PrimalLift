import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/explore/presentation/program_labels.dart';
import 'package:primallift/features/explore/presentation/widgets/program_glow.dart';
import 'package:primallift/features/explore/presentation/widgets/week_dots.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Program preview on the Explore tab: level, title, tagline, training
/// frequency and a dot per weekday.
class ProgramCard extends StatelessWidget {
  const ProgramCard({
    required this.program,
    required this.onTap,
    this.isActive = false,
    super.key,
  });

  final Program program;
  final VoidCallback onTap;

  /// Whether the user follows this program.
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final scheme = theme.colorScheme;
    final title = program.kind.title(l10n);

    return Semantics(
      button: true,
      label: l10n.programOpen(title),
      excludeSemantics: true,
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            children: [
              const Positioned.fill(child: ProgramGlow()),
              Positioned(
                right: -AppSpacing.lg,
                top: -AppSpacing.lg,
                child: Icon(
                  program.kind.icon,
                  size: 140,
                  color: scheme.primary.withValues(alpha: 0.12),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: [
                        ProgramPill(label: program.level.label(l10n)),
                        if (isActive)
                          ProgramPill(
                            label: l10n.programActive,
                            icon: Icons.check_circle_rounded,
                            filled: true,
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Text(
                      title,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      program.kind.tagline(l10n),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.programDaysPerWeek(program.daysPerWeek),
                                style: theme.textTheme.labelLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              WeekDots(schedule: program.weekSchedule),
                            ],
                          ),
                        ),
                        _ArrowButton(color: scheme.primary),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Small rounded label, e.g. the program level.
class ProgramPill extends StatelessWidget {
  const ProgramPill({
    required this.label,
    this.icon,
    this.filled = false,
    super.key,
  });

  final String label;
  final IconData? icon;

  /// Solid accent background, for the strongest emphasis.
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final foreground = filled ? theme.colorScheme.onPrimary : primary;
    final icon = this.icon;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: filled ? primary : primary.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: foreground),
              const SizedBox(width: AppSpacing.xs),
            ],
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: foreground,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArrowButton extends StatelessWidget {
  const _ArrowButton({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSpacing.minTouchTarget,
      height: AppSpacing.minTouchTarget,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Icon(
        Icons.arrow_forward_rounded,
        color: Theme.of(context).colorScheme.onPrimary,
      ),
    );
  }
}
