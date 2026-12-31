import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/widgets/app_dialog.dart';
import 'package:primallift/features/routines/domain/share_code.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// "Add from code": asks for a share code and opens its preview.
class AddFromCodeButton extends StatelessWidget {
  const AddFromCodeButton({super.key});

  Future<void> _open(BuildContext context) async {
    final code = await showAppDialog<String>(
      context,
      builder: (_) => const _CodeDialog(),
    );
    if (code != null && context.mounted) {
      unawaited(context.push('/library/shared-program/$code'));
    }
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () => unawaited(_open(context)),
      icon: const Icon(Icons.download_rounded),
      label: Text(AppLocalizations.of(context).addFromCode),
    );
  }
}

class _CodeDialog extends StatefulWidget {
  const _CodeDialog();

  @override
  State<_CodeDialog> createState() => _CodeDialogState();
}

class _CodeDialogState extends State<_CodeDialog> {
  final _code = TextEditingController();
  bool _showError = false;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  void _submit() {
    final code = normalizeShareCode(_code.text);
    if (code == null) {
      setState(() => _showError = true);
      return;
    }
    Navigator.of(context).pop(code);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppDialog(
      icon: Icons.qr_code_rounded,
      title: l10n.addFromCodeTitle,
      body: l10n.addFromCodeBody,
      content: TextField(
        controller: _code,
        autofocus: true,
        // Room for a pasted code with spaces or a dash.
        maxLength: shareCodeLength + 4,
        textCapitalization: TextCapitalization.characters,
        autocorrect: false,
        enableSuggestions: false,
        textInputAction: TextInputAction.go,
        onChanged: (_) {
          if (_showError) setState(() => _showError = false);
        },
        onSubmitted: (_) => _submit(),
        decoration: InputDecoration(
          labelText: l10n.addFromCodeLabel,
          counterText: '',
          errorText: _showError ? l10n.addFromCodeInvalid : null,
        ),
      ),
      primary: AppDialogAction(label: l10n.addFromCodeOpen, onPressed: _submit),
      secondary: AppDialogAction(
        label: l10n.cancel,
        onPressed: () => Navigator.of(context).pop(),
      ),
    );
  }
}
