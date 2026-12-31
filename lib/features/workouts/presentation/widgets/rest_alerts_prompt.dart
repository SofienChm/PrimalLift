import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/widgets/app_dialog.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/rest_timer_controller.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// The first time a rest starts, explains rest-over notifications and only
/// then shows the system permission prompt. Never asks twice.
Future<void> askRestAlertsOnce(BuildContext context, WidgetRef ref) async {
  if (ref.read(settingsProvider).restAlertsAsked) return;
  await ref.read(settingsProvider.notifier).markRestAlertsAsked();
  if (!context.mounted) return;

  final l10n = AppLocalizations.of(context);
  final allow = await showConfirmDialog(
    context,
    title: l10n.restAlertsTitle,
    body: l10n.restAlertsBody,
    confirmLabel: l10n.restAlertsAllow,
    cancelLabel: l10n.restAlertsNotNow,
    icon: Icons.notifications_active_outlined,
  );
  if (allow) {
    try {
      await ref.read(restAlarmProvider).requestPermission();
    } on Object {
      // Refused or unavailable: the in-app timer still works.
    }
  }
}
