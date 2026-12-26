import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/auth/domain/auth_failure.dart';
import 'package:primallift/features/profile/presentation/account_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Asks to confirm the deletion (with the password for an account user)
/// and runs it. Returns true once everything is deleted.
Future<bool> showDeleteAccountDialog(
  BuildContext context, {
  required bool isGuest,
}) async {
  final deleted = await showDialog<bool>(
    context: context,
    builder: (_) => _DeleteAccountDialog(isGuest: isGuest),
  );
  return deleted ?? false;
}

class _DeleteAccountDialog extends ConsumerStatefulWidget {
  const _DeleteAccountDialog({required this.isGuest});

  final bool isGuest;

  @override
  ConsumerState<_DeleteAccountDialog> createState() =>
      _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends ConsumerState<_DeleteAccountDialog> {
  final _password = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  bool get _canDelete =>
      !_busy && (widget.isGuest || _password.text.isNotEmpty);

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(accountActionsProvider)
          .deleteAccount(password: widget.isGuest ? null : _password.text);
      if (mounted) Navigator.of(context).pop(true);
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = _message(l10n, e);
      });
    }
  }

  static String _message(AppLocalizations l10n, Object error) {
    final code = error is AuthFailure ? error.code : AuthFailureCode.unknown;
    return switch (code) {
      AuthFailureCode.wrongCredentials => l10n.errorWrongCredentials,
      AuthFailureCode.network => l10n.errorNetwork,
      AuthFailureCode.tooManyRequests => l10n.errorTooManyRequests,
      AuthFailureCode.requiresRecentLogin => l10n.errorRecentLogin,
      _ => l10n.errorUnknown,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return AlertDialog(
      title: Text(l10n.deleteAccountTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.isGuest
                  ? l10n.deleteAccountGuestBody
                  : l10n.deleteAccountBody,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.deleteAccountExportHint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (!widget.isGuest) ...[
              const SizedBox(height: AppSpacing.lg),
              TextField(
                controller: _password,
                enabled: !_busy,
                obscureText: true,
                autofillHints: const [AutofillHints.password],
                decoration: InputDecoration(
                  labelText: l10n.deleteAccountPassword,
                ),
                onChanged: (_) => setState(() {}),
                onSubmitted: (_) => _canDelete ? _delete() : null,
              ),
            ],
            if (_error != null) ...[
              const SizedBox(height: AppSpacing.md),
              Text(
                _error!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: _canDelete ? _delete : null,
          style: TextButton.styleFrom(
            foregroundColor: theme.colorScheme.error,
          ),
          child: _busy
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.deleteAccountConfirm),
        ),
      ],
    );
  }
}
