import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/notifications/domain/reminder_settings.dart';
import 'package:primallift/features/notifications/presentation/reminder_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Keeps the workout reminders scheduled while [child] is shown: when the
/// settings or the language change, and every time the app comes back, so
/// the next [reminderHorizonDays] days are always covered. Placed around
/// the main shell, where localized texts are available.
class ReminderHost extends ConsumerStatefulWidget {
  const ReminderHost({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<ReminderHost> createState() => _ReminderHostState();
}

class _ReminderHostState extends ConsumerState<ReminderHost> {
  late final AppLifecycleListener _lifecycle;

  /// Calls run one after another, so an older plan never lands last.
  Future<void> _queue = Future.value();

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _reschedule);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // First build, and every language change.
    _reschedule();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _reschedule() {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final settings = ref.read(reminderSettingsProvider);
    final times = upcomingReminders(settings, ref.read(clockProvider)());
    final scheduler = ref.read(reminderSchedulerProvider);
    final text = (
      title: l10n.reminderNotificationTitle,
      body: l10n.reminderNotificationBody,
      channelName: l10n.remindersTitle,
    );
    _queue = _queue.then((_) async {
      try {
        await scheduler.replaceAll(times, text);
      } on Object catch (error) {
        // Reminders are a convenience: never break the app for them.
        if (kDebugMode) debugPrint('Reminders not scheduled: $error');
      }
    });
    unawaited(_queue);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(reminderSettingsProvider, (_, _) => _reschedule());
    return widget.child;
  }
}
