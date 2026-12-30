import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_grid.dart';
import 'package:primallift/features/exercises/presentation/widgets/muscle_filter_carousel.dart';
import 'package:primallift/features/library/presentation/library_providers.dart';
import 'package:primallift/features/routines/presentation/widgets/custom_programs_section.dart';
import 'package:primallift/features/routines/presentation/widgets/routines_section.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Library tab, in two halves: what the user built (custom programs and
/// routines) and every exercise, searchable and filtered by muscle.
class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tab = ref.watch(libraryTabProvider);
    // The floating nav bar sits over the bottom; let the list scroll under it.
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: GestureDetector(
          // Tapping outside the search field closes the keyboard.
          onTap: () => FocusScope.of(context).unfocus(),
          behavior: HitTestBehavior.translucent,
          child: CustomScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.lg,
                    AppSpacing.lg,
                    AppSpacing.md,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.navLibrary,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        tab == LibraryTab.mine
                            ? l10n.libraryMineSubtitle
                            : l10n.librarySubtitle,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      SegmentedButton<LibraryTab>(
                        showSelectedIcon: false,
                        segments: [
                          ButtonSegment(
                            value: LibraryTab.mine,
                            label: Text(l10n.libraryTabMine),
                          ),
                          ButtonSegment(
                            value: LibraryTab.exercises,
                            label: Text(l10n.libraryTabExercises),
                          ),
                        ],
                        selected: {tab},
                        onSelectionChanged: (selection) =>
                            ref.read(libraryTabProvider.notifier).tab =
                                selection.single,
                      ),
                    ],
                  ),
                ),
              ),
              if (tab == LibraryTab.mine)
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.sm,
                    AppSpacing.lg,
                    AppSpacing.xxl + bottomInset,
                  ),
                  sliver: const SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CustomProgramsSection(),
                        SizedBox(height: AppSpacing.xxl),
                        RoutinesSection(),
                      ],
                    ),
                  ),
                )
              else
                ..._exerciseSlivers(context, ref, l10n, bottomInset),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _exerciseSlivers(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    double bottomInset,
  ) {
    final query = ref.watch(libraryQueryProvider);
    return [
      const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.md,
          ),
          child: _SearchField(),
        ),
      ),
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: MuscleFilterCarousel(
            selected: ref.watch(libraryMuscleProvider),
            onSelected: ref.read(libraryMuscleProvider.notifier).toggle,
          ),
        ),
      ),
      SliverExerciseGrid(
        exercises: ref.watch(libraryExercisesProvider),
        emptyText: query.trim().isEmpty ? null : l10n.librarySearchEmpty,
        onTap: (exercise) =>
            unawaited(context.push('/exercise/${exercise.id}')),
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.lg + bottomInset,
        ),
      ),
    ];
  }
}

/// The exercise search field; its text lives in [libraryQueryProvider] so it
/// survives switching tabs.
class _SearchField extends ConsumerStatefulWidget {
  const _SearchField();

  @override
  ConsumerState<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends ConsumerState<_SearchField> {
  late final TextEditingController _search = TextEditingController(
    text: ref.read(libraryQueryProvider),
  );

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _clear() {
    _search.clear();
    ref.read(libraryQueryProvider.notifier).query = '';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final query = ref.watch(libraryQueryProvider);
    return TextField(
      controller: _search,
      onChanged: (value) =>
          ref.read(libraryQueryProvider.notifier).query = value,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: l10n.librarySearchHint,
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: query.isEmpty
            ? null
            : IconButton(
                tooltip: l10n.librarySearchClear,
                icon: const Icon(Icons.close_rounded),
                onPressed: _clear,
              ),
      ),
    );
  }
}
