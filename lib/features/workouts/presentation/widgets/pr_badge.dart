import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_colors.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Trophy marking a personal record. [compact] shows the icon only.
class PrBadge extends StatelessWidget {
  const PrBadge({this.compact = false, super.key});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    const icon = Icon(
      Icons.emoji_events_rounded,
      size: 16,
      color: AppColors.warning,
    );

    return Semantics(
      label: l10n.prLabel,
      excludeSemantics: true,
      child: compact
          ? icon
          : DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.warning.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: 2,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    icon,
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      l10n.prBadge,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.warning,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
