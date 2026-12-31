import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/features/exercises/presentation/exercise_browse_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// The exercise search field; its text lives in [exerciseQueryProvider].
class ExerciseSearchField extends ConsumerStatefulWidget {
  const ExerciseSearchField({super.key});

  @override
  ConsumerState<ExerciseSearchField> createState() =>
      _ExerciseSearchFieldState();
}

class _ExerciseSearchFieldState extends ConsumerState<ExerciseSearchField> {
  late final TextEditingController _search = TextEditingController(
    text: ref.read(exerciseQueryProvider),
  );

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _clear() {
    _search.clear();
    ref.read(exerciseQueryProvider.notifier).query = '';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final query = ref.watch(exerciseQueryProvider);
    return TextField(
      controller: _search,
      onChanged: (value) =>
          ref.read(exerciseQueryProvider.notifier).query = value,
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
