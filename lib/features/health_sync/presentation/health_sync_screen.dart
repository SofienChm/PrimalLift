import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/health_sync/domain/health_workout.dart';
import 'package:primallift/features/health_sync/presentation/health_sync_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// `/health`: save completed workouts to Apple Health or Health Connect,
/// and read today's calories from it.
class HealthSyncScreen extends ConsumerWidget {
  const HealthSyncScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final app = healthAppName(context);
    final availability = ref.watch(healthAvailabilityProvider);
    final enabled = ref.watch(healthSyncProvider);
    final calories = ref.watch(healthCaloriesProvider);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final heading = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
    );

    Future<void> toggle({required bool value}) async {
      final messenger = ScaffoldMessenger.of(context);
      final ok = await ref
          .read(healthSyncProvider.notifier)
          .setEnabled(enabled: value);
      if (!ok) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.healthDenied(app))),
        );
      }
    }

    Future<void> toggleCalories({required bool value}) async {
      final messenger = ScaffoldMessenger.of(context);
      final ok = await ref
          .read(healthCaloriesProvider.notifier)
          .setEnabled(enabled: value);
      if (!ok) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.healthCaloriesDenied(app))),
        );
      }
    }

    Future<void> install() async {
      await ref.read(healthGatewayProvider).openInstall();
      ref.invalidate(healthAvailabilityProvider);
    }

    Widget padded(Widget child) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: child,
    );

    return Scaffold(
      appBar: AppBar(title: Text(app)),
      body: switch (availability.value) {
        null => const Center(child: CircularProgressIndicator()),
        HealthAvailability.unsupported => padded(
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.lg),
            child: Text(l10n.healthUnsupported, style: muted),
          ),
        ),
        HealthAvailability.needsInstall => ListView(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
          children: [
            padded(Text(l10n.healthNeedsInstall, style: muted)),
            const SizedBox(height: AppSpacing.lg),
            padded(
              FilledButton(
                onPressed: install,
                child: Text(l10n.healthInstall),
              ),
            ),
          ],
        ),
        HealthAvailability.available => ListView(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          children: [
            padded(Text(l10n.healthWorkoutsTitle, style: heading)),
            const SizedBox(height: AppSpacing.sm),
            padded(Text(l10n.healthIntro(app), style: muted)),
            const SizedBox(height: AppSpacing.md),
            SwitchListTile(
              title: Text(l10n.healthSwitch),
              value: enabled,
              onChanged: (value) => toggle(value: value),
            ),
            const SizedBox(height: AppSpacing.md),
            padded(Text(l10n.healthTimesNote, style: muted)),
            const SizedBox(height: AppSpacing.xl),
            padded(Text(l10n.healthCaloriesTitle, style: heading)),
            const SizedBox(height: AppSpacing.sm),
            padded(Text(l10n.healthCaloriesNote(app), style: muted)),
            const SizedBox(height: AppSpacing.md),
            SwitchListTile(
              title: Text(l10n.healthCaloriesSwitch),
              value: calories,
              onChanged: (value) => toggleCalories(value: value),
            ),
          ],
        ),
      },
    );
  }
}
