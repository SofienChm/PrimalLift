import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/features/notifications/data/local_notification_reminder_scheduler.dart';
import 'package:primallift/features/notifications/data/local_reminder_repository.dart';
import 'package:primallift/features/notifications/domain/reminder_scheduler.dart';
import 'package:primallift/features/notifications/domain/reminder_settings.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

final reminderRepositoryProvider = Provider<ReminderRepository>(
  (ref) => LocalReminderRepository(ref.watch(sharedPreferencesProvider)),
);

/// Override with a fake in tests.
final reminderSchedulerProvider = Provider<ReminderScheduler>(
  (ref) => LocalNotificationReminderScheduler(),
);

class ReminderSettingsNotifier extends Notifier<ReminderSettings> {
  @override
  ReminderSettings build() => ref.watch(reminderRepositoryProvider).load();

  /// Turning reminders on asks for permission first. Returns false, and
  /// stays off, when the system refuses.
  Future<bool> setEnabled({required bool enabled}) async {
    if (enabled &&
        !await ref.read(reminderSchedulerProvider).requestPermission()) {
      return false;
    }
    await _update(state.copyWith(enabled: enabled));
    if (enabled) {
      unawaited(
        ref
            .read(analyticsProvider)
            .log(const AnalyticsEvent.remindersEnabled()),
      );
    }
    return true;
  }

  Future<void> toggleDay(int weekday) => _update(state.toggleDay(weekday));

  Future<void> setTime(TimeOfDay time) =>
      _update(state.copyWith(minuteOfDay: time.hour * 60 + time.minute));

  Future<void> _update(ReminderSettings next) async {
    state = next;
    await ref.read(reminderRepositoryProvider).save(next);
  }
}

final reminderSettingsProvider =
    NotifierProvider<ReminderSettingsNotifier, ReminderSettings>(
      ReminderSettingsNotifier.new,
    );

/// Weekday short names (Monday first) in [locale].
List<String> weekdayNames(String locale) => [
  // 2024-01-01 is a Monday.
  for (var i = 0; i < 7; i++)
    DateFormat.E(locale).format(DateTime(2024, 1, 1 + i)),
];

/// "Mon, Wed, Fri · 6:00 PM", or "Off".
String reminderSummary(BuildContext context, ReminderSettings settings) {
  final l10n = AppLocalizations.of(context);
  if (!settings.isActive) return l10n.remindersOff;
  final names = weekdayNames(Localizations.localeOf(context).toLanguageTag());
  final days = [
    for (var d = DateTime.monday; d <= DateTime.sunday; d++)
      if (settings.weekdays.contains(d)) names[d - 1],
  ].join(', ');
  return l10n.remindersSummary(days, formatReminderTime(context, settings));
}

String formatReminderTime(BuildContext context, ReminderSettings settings) =>
    MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay(hour: settings.hour, minute: settings.minute),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );
