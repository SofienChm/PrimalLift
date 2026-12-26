import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_grid.dart';
import 'package:primallift/features/exercises/presentation/widgets/muscle_filter_carousel.dart';
import 'package:primallift/features/library/presentation/library_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Library tab: every exercise, searchable and filtered by muscle. Tapping
/// one opens its page (how to do it, video, log, progress).
class LibraryScreen extends ConsumerStatefulWidget {
  const LibraryScreen({super.key});

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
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
    final theme = Theme.of(context);
    final query = ref.watch(libraryQueryProvider);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: GestureDetector(
          // Tapping outside the field closes the keyboard.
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.navLibrary,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        l10n.librarySubtitle,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      TextField(
                        controller: _search,
                        onChanged: (value) =>
                            ref.read(libraryQueryProvider.notifier).query =
                                value,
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
                      ),
                    ],
                  ),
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
                emptyText: query.trim().isEmpty
                    ? null
                    : l10n.librarySearchEmpty,
                onTap: (exercise) =>
                    unawaited(context.push('/exercise/${exercise.id}')),
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  0,
                  AppSpacing.lg,
                  AppSpacing.lg + bottomInset,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
