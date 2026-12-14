import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:primallift/core/theme/app_colors.dart';

/// One destination of [GlassNavBar].
class GlassNavItem {
  const GlassNavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    this.isAction = false,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;

  /// Renders as a raised accent button (the center "Workout" action).
  final bool isAction;
}

/// Floating, translucent bottom bar with labels under the icons.
class GlassNavBar extends StatelessWidget {
  const GlassNavBar({
    required this.items,
    required this.currentIndex,
    required this.onSelected,
    super.key,
  });

  /// Height of the bar itself, without margins.
  static const double height = 68;

  /// Space between the bar and the screen edges.
  static const double margin = 16;

  static const double _radius = 32;
  static const double _actionSize = 48;

  final List<GlassNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(margin, 0, margin, margin),
      child: SizedBox(
        height: height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(_radius),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: scheme.surface.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(_radius),
                      border: Border.all(
                        color: scheme.onSurface.withValues(alpha: 0.08),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                for (var i = 0; i < items.length; i++)
                  Expanded(
                    child: _NavButton(
                      item: items[i],
                      selected: i == currentIndex,
                      onTap: () {
                        unawaited(HapticFeedback.selectionClick());
                        onSelected(i);
                      },
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final GlassNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = selected ? scheme.onSurface : scheme.onSurfaceVariant;

    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        radius: 36,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 32,
              child: item.isAction
                  ? _ActionButton(icon: item.selectedIcon)
                  : Icon(
                      selected ? item.selectedIcon : item.icon,
                      size: 26,
                      color: color,
                    ),
            ),
            const SizedBox(height: 4),
            Text(
              item.label,
              maxLines: 1,
              style: TextStyle(
                fontSize: 11,
                height: 1,
                color: color,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The raised red "+" button. It protrudes above the bar.
class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return OverflowBox(
      maxHeight: GlassNavBar._actionSize,
      maxWidth: GlassNavBar._actionSize,
      child: Transform.translate(
        offset: const Offset(0, -8),
        child: Container(
          width: GlassNavBar._actionSize,
          height: GlassNavBar._actionSize,
          decoration: BoxDecoration(
            color: AppColors.accent,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.accent.withValues(alpha: 0.45),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
      ),
    );
  }
}
