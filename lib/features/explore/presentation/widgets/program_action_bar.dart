import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/explore/presentation/program_labels.dart';
import 'package:primallift/features/explore/presentation/program_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Bottom bar of the program page: start following the program, or stop
/// when it is the current one.
class ProgramActionBar extends ConsumerWidget {
  const ProgramActionBar({required this.program, super.key});

  final Program program;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final active = ref.watch(activeProgramProvider);
    final current = ref.watch(currentProgramProvider);
    final isCurrent = active?.programId == program.id;
    final notifier = ref.read(activeProgramProvider.notifier);

    Future<void> start() async {
      if (current != null) {
        final ok = await _confirm(
          context,
          title: l10n.programSwitchTitle,
          body: l10n.programSwitchBody(current.kind.title(l10n)),
          action: l10n.programSwitch,
        );
        if (!ok) return;
      }
      await notifier.start(program.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.programStarted)));
    }

    Future<void> stop() async {
      final ok = await _confirm(
        context,
        title: l10n.programStopTitle,
        body: l10n.programStopBody,
        action: l10n.programStop,
      );
      if (ok) await notifier.stop();
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(
          top: BorderSide(color: theme.colorScheme.surfaceContainerHighest),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.md,
          ),
          child: isCurrent
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          size: 18,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Flexible(
                          child: Text(
                            '${l10n.programActive} · ${l10n.programSince(
                              DateFormat.MMMd(
                                Localizations.localeOf(context).toLanguageTag(),
                              ).format(active!.startedOn),
                            )}',
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    OutlinedButton(
                      onPressed: stop,
                      child: Text(l10n.programStop),
                    ),
                  ],
                )
              : FilledButton.icon(
                  onPressed: start,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(l10n.programStart),
                ),
        ),
      ),
    );
  }
}

Future<bool> _confirm(
  BuildContext context, {
  required String title,
  required String body,
  required String action,
}) async {
  final l10n = AppLocalizations.of(context);
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(action),
        ),
      ],
    ),
  );
  return result ?? false;
}
