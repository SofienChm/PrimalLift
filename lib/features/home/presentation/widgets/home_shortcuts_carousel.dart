import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Ways to train without the current program, under Home's first card: no
/// program (free logging), the Amateur program, Home workout and creating a
/// program. Two and a half cards show, so the row reads as swipeable.
class HomeShortcutsCarousel extends StatelessWidget {
  const HomeShortcutsCarousel({super.key});

  /// Cards visible at once; the half card hints at more.
  static const double visibleCards = 2.5;

  static const double _height = 156;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final shortcuts = [
      (
        icon: Icons.edit_note_rounded,
        title: l10n.homeCardNoProgram,
        body: l10n.homeCardNoProgramBody,
        open: () => context.go('/workout'),
      ),
      (
        icon: Icons.emoji_people_rounded,
        title: l10n.homeCardAmateur,
        body: l10n.homeCardAmateurBody,
        open: () => unawaited(context.push('/program/amateur')),
      ),
      (
        icon: Icons.home_rounded,
        title: l10n.homeWorkoutTitle,
        body: l10n.homeCardHomeWorkoutBody,
        open: () => unawaited(context.push('/home-workout')),
      ),
      (
        icon: Icons.add_rounded,
        title: l10n.homeCardCreateProgram,
        body: l10n.homeCardCreateProgramBody,
        open: () => unawaited(context.push('/custom-program-edit')),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        // Gaps after the two full cards are part of the visible width.
        final width = (constraints.maxWidth - AppSpacing.md * 2) / visibleCards;
        return SizedBox(
          height: _height,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            // Lets the row scroll to the screen edge under Home's padding.
            clipBehavior: Clip.none,
            itemCount: shortcuts.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
            itemBuilder: (context, index) {
              final shortcut = shortcuts[index];
              return SizedBox(
                width: width,
                child: _ShortcutCard(
                  icon: shortcut.icon,
                  title: shortcut.title,
                  body: shortcut.body,
                  onTap: shortcut.open,
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _ShortcutCard extends StatelessWidget {
  const _ShortcutCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String body;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: scheme.primary, size: 22),
              ),
              const Spacer(),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                body,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
