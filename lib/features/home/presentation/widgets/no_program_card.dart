import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/explore/presentation/widgets/program_glow.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Shown on Home when the user follows no program.
class NoProgramCard extends StatelessWidget {
  const NoProgramCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    return Card(
      margin: EdgeInsets.zero,
      // Keep each row its own node for screen readers.
      semanticContainer: false,
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          const Positioned.fill(child: ProgramGlow(strength: 0.35)),
          Positioned(
            right: -AppSpacing.lg,
            top: -AppSpacing.lg,
            child: Icon(
              Icons.route_rounded,
              size: 130,
              color: scheme.primary.withValues(alpha: 0.12),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homeNoProgramTitle,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.homeNoProgramBody,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                FilledButton.icon(
                  onPressed: () => context.go('/explore'),
                  icon: const Icon(Icons.explore_rounded),
                  label: Text(l10n.homeBrowsePrograms),
                ),
                const SizedBox(height: AppSpacing.sm),
                OutlinedButton(
                  onPressed: () => context.go('/workout'),
                  child: Text(l10n.homeFreeWorkout),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
