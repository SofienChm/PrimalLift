import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/explore/presentation/widgets/explore_exercises_tab.dart';
import 'package:primallift/features/explore/presentation/widgets/explore_programs_tab.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Explore tab, in two tabs: the ready-made programs to follow, and every
/// exercise by muscle group (with search). The user's own routines and
/// programs are on the Library tab.
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: Semantics(
                  header: true,
                  child: Text(
                    l10n.navExplore,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              TabBar(
                tabs: [
                  Tab(text: l10n.exploreTabPrograms),
                  Tab(text: l10n.exploreTabExercises),
                ],
              ),
              const Expanded(
                child: TabBarView(
                  children: [ExploreProgramsTab(), ExploreExercisesTab()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
