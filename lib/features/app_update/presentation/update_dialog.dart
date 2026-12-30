import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/app_update/domain/app_update.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// "A new version is available": version, "What's new" text and two
/// actions. Pops with true when the user chose to update.
class UpdateDialog extends StatelessWidget {
  const UpdateDialog({required this.update, super.key});

  final AvailableUpdate update;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final notes = update.notesFor(Localizations.localeOf(context).languageCode);
    return AlertDialog(
      title: Text(l10n.updateTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.updateVersion(update.version)),
            if (notes.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              Text(l10n.updateWhatsNew, style: theme.textTheme.titleSmall),
              const SizedBox(height: AppSpacing.xs),
              Text(notes, style: theme.textTheme.bodyMedium),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.updateLater),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.updateNow),
        ),
      ],
    );
  }
}
