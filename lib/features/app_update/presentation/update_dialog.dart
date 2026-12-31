import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/core/widgets/app_dialog.dart';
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
    return AppDialog(
      icon: Icons.system_update_rounded,
      title: l10n.updateTitle,
      body: l10n.updateVersion(update.version),
      content: notes.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.updateWhatsNew,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(notes, style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
      primary: AppDialogAction(
        label: l10n.updateNow,
        onPressed: () => Navigator.of(context).pop(true),
      ),
      secondary: AppDialogAction(
        label: l10n.updateLater,
        onPressed: () => Navigator.of(context).pop(false),
      ),
    );
  }
}
