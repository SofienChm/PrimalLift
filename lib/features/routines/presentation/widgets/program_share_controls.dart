import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/entitlements/entitlement_service.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/routines/domain/custom_program.dart';
import 'package:primallift/features/routines/domain/routine.dart';
import 'package:primallift/features/routines/domain/share_code.dart';
import 'package:primallift/features/routines/domain/shared_program.dart';
import 'package:primallift/features/routines/presentation/program_sharing_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Shares [program] with a code: guests are invited to create an account;
/// an unchanged program reopens the share sheet with the code it already
/// has; otherwise a dialog says what is shared before publishing.
/// [onBusy] is told when the upload starts and ends (not while a dialog is
/// open).
Future<void> shareProgramFlow(
  BuildContext context,
  WidgetRef ref,
  CustomProgram program,
  List<Routine> routines, {
  ValueChanged<bool>? onBusy,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final actions = ref.read(programSharingActionsProvider);
  final shareText = ref.read(shareTextProvider);
  final linkHost = ref.read(programLinkHostProvider);

  if (!ref.read(canShareProgramsProvider)) {
    await _inviteGuest(context, l10n);
    return;
  }
  String? sharerName;
  if (actions.needsNewCode(program, routines)) {
    final changed = ref.read(shareRecordsProvider)[program.id] != null;
    final confirmed = await showDialog<_Confirmed>(
      context: context,
      builder: (_) => _ShareDialog(
        changed: changed,
        suggestedName: ref.read(sharerNameSuggestionProvider) ?? '',
      ),
    );
    if (confirmed == null) return;
    sharerName = confirmed.sharerName;
  }
  final String code;
  onBusy?.call(true);
  try {
    code = await actions.share(program, routines, sharerName: sharerName);
  } on Exception {
    messenger.showSnackBar(SnackBar(content: Text(l10n.shareError)));
    return;
  } finally {
    onBusy?.call(false);
  }
  await shareText(
    linkHost == null
        ? l10n.shareMessage(program.name, code)
        : l10n.shareMessageWithLink(
            program.name,
            programLink(linkHost, code).toString(),
            code,
          ),
  );
}

Future<void> _inviteGuest(
  BuildContext context,
  AppLocalizations l10n,
) async {
  final create = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.shareGuestTitle),
      content: Text(l10n.shareGuestBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.shareGuestCreate),
        ),
      ],
    ),
  );
  if ((create ?? false) && context.mounted) {
    unawaited(context.push('/sign-up'));
  }
}

/// App bar button that shares [program] (see [shareProgramFlow]).
class ShareProgramButton extends ConsumerStatefulWidget {
  const ShareProgramButton({
    required this.program,
    required this.routines,
    super.key,
  });

  final CustomProgram program;

  /// The program's live routines, in order.
  final List<Routine> routines;

  @override
  ConsumerState<ShareProgramButton> createState() => _ShareProgramButtonState();
}

class _ShareProgramButtonState extends ConsumerState<ShareProgramButton> {
  bool _busy = false;

  Future<void> _share() => shareProgramFlow(
    context,
    ref,
    widget.program,
    widget.routines,
    onBusy: (busy) {
      if (mounted) setState(() => _busy = busy);
    },
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final allowed = ref
        .watch(entitlementServiceProvider)
        .canUse(GatedFeature.shareProgram);
    final shareable = SharedProgram.snapshot(
      code: '',
      program: widget.program,
      routines: widget.routines,
    ).isValid;
    if (!allowed) return const SizedBox.shrink();
    return IconButton(
      tooltip: l10n.shareProgram,
      icon: _busy
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.ios_share_rounded),
      onPressed: shareable && !_busy ? () => unawaited(_share()) : null,
    );
  }
}

class _Confirmed {
  const _Confirmed(this.sharerName);

  final String sharerName;
}

/// What is shared, and the name shown with it.
class _ShareDialog extends StatefulWidget {
  const _ShareDialog({required this.changed, required this.suggestedName});

  final bool changed;
  final String suggestedName;

  @override
  State<_ShareDialog> createState() => _ShareDialogState();
}

class _ShareDialogState extends State<_ShareDialog> {
  late final TextEditingController _name = TextEditingController(
    text: widget.suggestedName,
  );

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return AlertDialog(
      title: Text(l10n.shareDialogTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.shareDialogBody),
            if (widget.changed) ...[
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.shareDialogChanged,
                style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            TextField(
              controller: _name,
              maxLength: SharedProgram.maxSharerNameLength,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(labelText: l10n.shareNameLabel),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(_Confirmed(_name.text)),
          child: Text(l10n.shareProgram),
        ),
      ],
    );
  }
}

/// Shown on a program this device shared: the code, copy, send again and
/// stop sharing.
class ShareStatusCard extends ConsumerStatefulWidget {
  const ShareStatusCard({
    required this.program,
    required this.routines,
    super.key,
  });

  final CustomProgram program;

  /// The program's live routines, in order.
  final List<Routine> routines;

  @override
  ConsumerState<ShareStatusCard> createState() => _ShareStatusCardState();
}

class _ShareStatusCardState extends ConsumerState<ShareStatusCard> {
  bool _busy = false;

  Future<void> _copy(String code) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: code));
    messenger.showSnackBar(SnackBar(content: Text(l10n.shareCodeCopied)));
  }

  Future<void> _stop() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final actions = ref.read(programSharingActionsProvider);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.shareStopTitle),
        content: Text(l10n.shareStopBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.shareStop),
          ),
        ],
      ),
    );
    if (!(confirmed ?? false)) return;
    setState(() => _busy = true);
    try {
      await actions.stopSharing(widget.program.id);
    } on Exception {
      messenger.showSnackBar(SnackBar(content: Text(l10n.shareStopError)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final record = ref.watch(shareRecordsProvider)[widget.program.id];
    if (record == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.sm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.ios_share_rounded, color: theme.colorScheme.primary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    l10n.shareStatus(record.code),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l10n.shareCopyCode,
                  icon: const Icon(Icons.copy_rounded),
                  onPressed: () => unawaited(_copy(record.code)),
                ),
              ],
            ),
            Text(
              l10n.shareStatusHint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                TextButton(
                  // Through the full flow: a program changed since gets a
                  // new code instead of the old version.
                  onPressed: _busy
                      ? null
                      : () => unawaited(
                          shareProgramFlow(
                            context,
                            ref,
                            widget.program,
                            widget.routines,
                          ),
                        ),
                  child: Text(l10n.shareSendAgain),
                ),
                TextButton(
                  onPressed: _busy ? null : () => unawaited(_stop()),
                  child: Text(l10n.shareStop),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
