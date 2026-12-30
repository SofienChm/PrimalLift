import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/routines/domain/shared_program.dart';
import 'package:primallift/features/routines/presentation/program_sharing_providers.dart';
import 'package:primallift/features/routines/presentation/widgets/routine_exercise_tile.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Preview of the program shared under [code], read from the cloud, with
/// "Add to my library" to copy it into the user's own routines.
class SharedProgramScreen extends ConsumerWidget {
  const SharedProgramScreen({required this.code, super.key});

  final String code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final shared = ref.watch(sharedProgramProvider(code));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.sharedTitle)),
      body: switch (shared) {
        AsyncData(value: final SharedProgram program)
            when program.routines.isNotEmpty =>
          _Preview(program: program),
        AsyncData() => _Message(text: l10n.sharedNotFound),
        AsyncError() => _Message(
          text: l10n.sharedLoadError,
          onRetry: () => ref.invalidate(sharedProgramProvider(code)),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.text, this.onRetry});

  final String text;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text, textAlign: TextAlign.center),
            if (onRetry != null) ...[
              const SizedBox(height: AppSpacing.lg),
              OutlinedButton(onPressed: onRetry, child: Text(l10n.sharedRetry)),
            ],
          ],
        ),
      ),
    );
  }
}

class _Preview extends ConsumerStatefulWidget {
  const _Preview({required this.program});

  final SharedProgram program;

  @override
  ConsumerState<_Preview> createState() => _PreviewState();
}

class _PreviewState extends ConsumerState<_Preview> {
  bool _adding = false;

  Future<void> _add() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    setState(() => _adding = true);
    try {
      final id = await ref
          .read(programSharingActionsProvider)
          .addToLibrary(widget.program);
      messenger.showSnackBar(SnackBar(content: Text(l10n.sharedAdded)));
      unawaited(router.pushReplacement('/custom-program/$id'));
    } on Exception {
      messenger.showSnackBar(SnackBar(content: Text(l10n.sharedAddError)));
      if (mounted) setState(() => _adding = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final program = widget.program;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(bottom: AppSpacing.lg),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.sm,
                  AppSpacing.lg,
                  AppSpacing.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      program.name,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (program.sharerName case final name?) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(l10n.sharedBy(name), style: muted),
                    ],
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.customProgramRoutineCount(program.routines.length),
                      style: muted,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(l10n.sharedIntro, style: muted),
                  ],
                ),
              ),
              for (final (index, routine) in program.routines.indexed) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.lg,
                    AppSpacing.lg,
                    AppSpacing.xs,
                  ),
                  child: Semantics(
                    header: true,
                    child: Text(
                      '${index + 1}. ${routine.name}',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                for (final item in routine.exercises)
                  RoutineExerciseTile(
                    item: item,
                    onTap: () => unawaited(
                      context.push('/exercise/${item.exerciseId}?from=log'),
                    ),
                  ),
              ],
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _adding ? null : () => unawaited(_add()),
                icon: const Icon(Icons.library_add_rounded),
                label: Text(l10n.sharedAdd),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
