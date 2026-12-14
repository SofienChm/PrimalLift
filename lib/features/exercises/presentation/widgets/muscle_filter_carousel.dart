import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';
import 'package:primallift/features/exercises/presentation/muscle_group_ui.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Horizontal carousel of muscle filters. Exactly [visibleCount] fit on
/// screen; the rest are reached by scrolling.
class MuscleFilterCarousel extends StatelessWidget {
  const MuscleFilterCarousel({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  static const int visibleCount = 6;
  static const double _maxIconSize = 56;

  final MuscleGroup? selected;
  final ValueChanged<MuscleGroup> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        const padding = AppSpacing.lg;
        const gap = AppSpacing.sm;
        final itemWidth =
            (constraints.maxWidth - padding * 2 - gap * (visibleCount - 1)) /
            visibleCount;
        final iconSize = math.min(itemWidth, _maxIconSize);

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: padding),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final group in MuscleGroup.values) ...[
                if (group != MuscleGroup.values.first)
                  const SizedBox(width: gap),
                _MuscleChip(
                  label: group.label(l10n),
                  asset: group.iconAsset,
                  width: itemWidth,
                  iconSize: iconSize,
                  selected: group == selected,
                  onTap: () => onSelected(group),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _MuscleChip extends StatelessWidget {
  const _MuscleChip({
    required this.label,
    required this.asset,
    required this.width,
    required this.iconSize,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String asset;
  final double width;
  final double iconSize;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        child: ExcludeSemantics(
          child: SizedBox(
            width: width,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
              child: Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: iconSize,
                    height: iconSize,
                    padding: const EdgeInsets.all(AppSpacing.xs),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHighest,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: selected ? scheme.primary : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: SvgPicture.asset(asset),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: selected
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
