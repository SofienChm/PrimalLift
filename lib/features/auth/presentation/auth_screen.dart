import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/auth/domain/auth_failure.dart';
import 'package:primallift/features/auth/presentation/auth_controller.dart';
import 'package:primallift/l10n/app_localizations.dart';

enum AuthMode { signUp, signIn }

/// Email sign-up / sign-in. When the user is a guest, sign-up upgrades the
/// guest account and keeps their data.
class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({required this.mode, super.key});

  final AuthMode mode;

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;

  bool get _isSignUp => widget.mode == AuthMode.signUp;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final controller = ref.read(authControllerProvider.notifier);
    final email = _email.text.trim();
    if (_isSignUp) {
      await controller.signUp(email, _password.text);
    } else {
      await controller.signIn(email, _password.text);
    }
  }

  Future<void> _forgotPassword() async {
    final l10n = AppLocalizations.of(context);
    final email = _email.text.trim();
    if (!email.contains('@')) {
      _showMessage(l10n.errorInvalidEmail);
      return;
    }
    await ref.read(authControllerProvider.notifier).sendPasswordReset(email);
    if (!mounted) return;
    if (!ref.read(authControllerProvider).hasError) {
      _showMessage(l10n.passwordResetSent);
    }
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(authControllerProvider);

    ref.listen(authControllerProvider, (_, next) {
      if (next.hasError) _showMessage(_errorText(l10n, next.error));
    });

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  _isSignUp ? l10n.createAccount : l10n.signIn,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                TextFormField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  decoration: InputDecoration(labelText: l10n.email),
                  validator: (v) => (v == null || !v.contains('@'))
                      ? l10n.errorInvalidEmail
                      : null,
                ),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _password,
                  obscureText: _obscure,
                  autofillHints: [
                    if (_isSignUp)
                      AutofillHints.newPassword
                    else
                      AutofillHints.password,
                  ],
                  decoration: InputDecoration(
                    labelText: l10n.password,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscure ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                  ),
                  validator: (v) => (v == null || v.length < 6)
                      ? l10n.errorWeakPassword
                      : null,
                ),
                if (!_isSignUp)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: state.isLoading ? null : _forgotPassword,
                      child: Text(l10n.forgotPassword),
                    ),
                  ),
                const SizedBox(height: AppSpacing.xl),
                FilledButton(
                  onPressed: state.isLoading ? null : _submit,
                  child: state.isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(_isSignUp ? l10n.createAccount : l10n.signIn),
                ),
                const SizedBox(height: AppSpacing.md),
                TextButton(
                  onPressed: () => context.pushReplacement(
                    _isSignUp ? '/sign-in' : '/sign-up',
                  ),
                  child: Text(
                    _isSignUp ? l10n.haveAccountSignIn : l10n.noAccountSignUp,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String _errorText(AppLocalizations l10n, Object? error) {
  final code = error is AuthFailure ? error.code : AuthFailureCode.unknown;
  return switch (code) {
    AuthFailureCode.invalidEmail => l10n.errorInvalidEmail,
    AuthFailureCode.wrongCredentials => l10n.errorWrongCredentials,
    AuthFailureCode.emailInUse => l10n.errorEmailInUse,
    AuthFailureCode.weakPassword => l10n.errorWeakPassword,
    AuthFailureCode.network => l10n.errorNetwork,
    AuthFailureCode.tooManyRequests => l10n.errorTooManyRequests,
    AuthFailureCode.requiresRecentLogin ||
    AuthFailureCode.cancelled ||
    AuthFailureCode.unknown => l10n.errorUnknown,
  };
}
