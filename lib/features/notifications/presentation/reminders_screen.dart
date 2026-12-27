import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/notifications/presentation/reminder_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Turns workout reminders on or off, and picks their days and time.
class RemindersScreen extends ConsumerWidget {
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(reminderSettingsProvider);
    final notifier = ref.read(reminderSettingsProvider.notifier);
    final names = weekdayNames(Localizations.localeOf(context).toLanguageTag());
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    Future<void> toggle({required bool enabled}) async {
      final messenger = ScaffoldMessenger.of(context);
      if (!await notifier.setEnabled(enabled: enabled)) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.remindersPermissionDenied)),
        );
      }
    }

    Future<void> pickTime() async {
      final picked = await showTimePicker(
        context: context,
        initialTime: TimeOfDay(hour: settings.hour, minute: settings.minute),
      );
      if (picked != null) await notifier.setTime(picked);
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.remindersTitle)),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Text(l10n.remindersIntro, style: muted),
          ),
          const SizedBox(height: AppSpacing.md),
          SwitchListTile(
            title: Text(l10n.remindersSwitch),
            value: settings.enabled,
            onChanged: (value) => toggle(enabled: value),
          ),
          if (settings.enabled) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: Text(
                l10n.remindersDays,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (var d = DateTime.monday; d <= DateTime.sunday; d++)
                    FilterChip(
                      label: Text(names[d - 1]),
                      selected: settings.weekdays.contains(d),
                      onSelected: (_) => notifier.toggleDay(d),
                    ),
                ],
              ),
            ),
            if (settings.weekdays.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.sm,
                  AppSpacing.lg,
                  0,
                ),
                child: Text(
                  l10n.remindersNoDays,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ),
            const SizedBox(height: AppSpacing.md),
            ListTile(
              leading: const Icon(Icons.schedule_rounded),
              title: Text(l10n.remindersTime),
              trailing: Text(
                formatReminderTime(context, settings),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              onTap: pickTime,
            ),
          ],
        ],
      ),
    );
  }
}
