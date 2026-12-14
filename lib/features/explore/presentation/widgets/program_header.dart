import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/explore/presentation/program_labels.dart';
import 'package:primallift/features/explore/presentation/widgets/program_card.dart';
import 'package:primallift/features/explore/presentation/widgets/program_glow.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Collapsing app bar of the program page: a large header that shrinks to a
/// plain title when scrolled.
class ProgramHeader extends StatelessWidget {
  const ProgramHeader({required this.program, super.key});

  final Program program;

  static const double expandedHeight = 240;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final title = program.kind.title(l10n);
    final topPadding = MediaQuery.paddingOf(context).top;

    return SliverAppBar(
      pinned: true,
      expandedHeight: expandedHeight,
      backgroundColor: theme.scaffoldBackgroundColor,
      surfaceTintColor: Colors.transparent,
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          final collapsed = kToolbarHeight + topPadding;
          // 1 when fully expanded, 0 when collapsed.
          final t =
              ((constraints.maxHeight - collapsed) /
                      (expandedHeight - collapsed))
                  .clamp(0.0, 1.0);
          return Stack(
            fit: StackFit.expand,
            children: [
              ProgramGlow(strength: 0.4 * t),
              Positioned(
                right: -AppSpacing.xl,
                top: topPadding,
                child: Opacity(
                  opacity: t,
                  child: Icon(
                    program.kind.icon,
                    size: 180,
                    color: scheme.primary.withValues(alpha: 0.14),
                  ),
                ),
              ),
              Positioned(
                left: AppSpacing.lg,
                right: AppSpacing.lg,
                bottom: AppSpacing.lg,
                child: Opacity(
                  opacity: t,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ProgramPill(
                        label: program.level.label(l10n),
                        icon: Icons.signal_cellular_alt_rounded,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Semantics(
                        header: true,
                        child: Text(
                          title,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        program.kind.tagline(l10n),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 56,
                right: AppSpacing.lg,
                top: topPadding,
                height: kToolbarHeight,
                child: IgnorePointer(
                  child: Opacity(
                    opacity: 1 - t,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: ExcludeSemantics(
                        child: Text(
                          title,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
