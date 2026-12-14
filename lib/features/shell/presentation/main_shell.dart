import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/features/shell/presentation/widgets/glass_nav_bar.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Shell with a floating glass bottom bar. Each tab keeps its own state.
class MainShell extends StatelessWidget {
  const MainShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final media = MediaQuery.of(context);
    // Tell tab screens how much space the floating bar covers, so SafeArea
    // keeps their content clear of it while it still scrolls behind the glass.
    final barInset =
        GlassNavBar.height + GlassNavBar.margin + media.padding.bottom;

    return Scaffold(
      body: Stack(
        children: [
          MediaQuery(
            data: media.copyWith(
              padding: media.padding.copyWith(bottom: barInset),
            ),
            child: navigationShell,
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: GlassNavBar(
                currentIndex: navigationShell.currentIndex,
                // Tapping the active tab returns to its first screen.
                onSelected: (index) => navigationShell.goBranch(
                  index,
                  initialLocation: index == navigationShell.currentIndex,
                ),
                items: [
                  GlassNavItem(
                    label: l10n.navHome,
                    icon: Icons.home_outlined,
                    selectedIcon: Icons.home_rounded,
                  ),
                  GlassNavItem(
                    label: l10n.navExplore,
                    icon: Icons.search_rounded,
                    selectedIcon: Icons.search_rounded,
                  ),
                  GlassNavItem(
                    label: l10n.navWorkout,
                    icon: Icons.add_rounded,
                    selectedIcon: Icons.add_rounded,
                    isAction: true,
                  ),
                  GlassNavItem(
                    label: l10n.navLibrary,
                    icon: Icons.bar_chart_outlined,
                    selectedIcon: Icons.bar_chart_rounded,
                  ),
                  GlassNavItem(
                    label: l10n.navYou,
                    icon: Icons.person_outline_rounded,
                    selectedIcon: Icons.person_rounded,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
