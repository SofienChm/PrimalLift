import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/constants/legal_links.dart';
import 'package:primallift/features/auth/presentation/auth_controller.dart';
import 'package:primallift/features/profile/presentation/account_providers.dart';
import 'package:primallift/features/profile/presentation/widgets/delete_account_dialog.dart';
import 'package:primallift/features/profile/presentation/widgets/settings_card.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens [uri] in the browser; returns false when it could not.
typedef LinkOpener = Future<bool> Function(Uri uri);

/// Override in tests to record links instead of leaving the app.
final linkOpenerProvider = Provider<LinkOpener>(
  (ref) =>
      (uri) => launchUrl(uri, mode: LaunchMode.externalApplication),
);

/// You > Privacy: telemetry consents, data export and legal pages.
class PrivacyCard extends ConsumerWidget {
  const PrivacyCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    return SettingsCard(
      title: l10n.sectionPrivacy,
      children: [
        SettingsTile(
          icon: Icons.insights_rounded,
          title: l10n.analyticsTitle,
          subtitle: l10n.analyticsSubtitle,
          trailing: Switch(
            value: settings.analyticsConsent,
            onChanged: (v) => notifier.setAnalyticsConsent(enabled: v),
          ),
        ),
        SettingsTile(
          icon: Icons.bug_report_rounded,
          title: l10n.crashTitle,
          subtitle: l10n.crashSubtitle,
          trailing: Switch(
            value: settings.crashReportsConsent,
            onChanged: (v) => notifier.setCrashReportsConsent(enabled: v),
          ),
        ),
        SettingsTile(
          icon: Icons.download_rounded,
          title: l10n.exportDataTitle,
          subtitle: l10n.exportDataSubtitle,
          onTap: () => _export(context, ref),
        ),
        SettingsTile(
          icon: Icons.privacy_tip_outlined,
          title: l10n.privacyPolicyTitle,
          onTap: () => _open(context, ref, LegalLinks.privacyPolicy),
        ),
        SettingsTile(
          icon: Icons.description_outlined,
          title: l10n.termsTitle,
          onTap: () => _open(context, ref, LegalLinks.terms),
        ),
      ],
    );
  }

  static Future<void> _export(BuildContext context, WidgetRef ref) async {
    final message = AppLocalizations.of(context).exportDataError;
    try {
      await ref.read(accountActionsProvider).exportData();
    } on Object {
      if (context.mounted) _snack(context, message);
    }
  }

  static Future<void> _open(
    BuildContext context,
    WidgetRef ref,
    Uri uri,
  ) async {
    final message = AppLocalizations.of(context).linkOpenError;
    bool opened;
    try {
      opened = await ref.read(linkOpenerProvider)(uri);
    } on Object {
      opened = false;
    }
    if (!opened && context.mounted) _snack(context, message);
  }
}

/// You > Account: sign out and delete account.
class AccountCard extends ConsumerWidget {
  const AccountCard({required this.isGuest, super.key});

  final bool isGuest;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return SettingsCard(
      title: l10n.sectionAccount,
      children: [
        SettingsTile(
          icon: Icons.logout_rounded,
          title: l10n.signOut,
          destructive: true,
          onTap: () => ref.read(authControllerProvider.notifier).signOut(),
        ),
        SettingsTile(
          icon: Icons.delete_forever_rounded,
          title: l10n.deleteAccountTitle,
          destructive: true,
          onTap: () => showDeleteAccountDialog(context, isGuest: isGuest),
        ),
      ],
    );
  }
}

void _snack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
