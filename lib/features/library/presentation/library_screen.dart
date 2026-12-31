import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/routines/presentation/widgets/custom_programs_section.dart';
import 'package:primallift/features/routines/presentation/widgets/routines_section.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Library tab: what the user built, their custom programs then their
/// routines. Browsing exercises is in Explore > Exercises.
class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    // The floating nav bar sits over the bottom; let the list scroll under it.
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.xxl + bottomInset,
          ),
          children: [
            Text(
              l10n.navLibrary,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              l10n.libraryMineSubtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            const CustomProgramsSection(),
            const SizedBox(height: AppSpacing.xxl),
            const RoutinesSection(),
          ],
        ),
      ),
    );
  }
}
