import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/widgets/option_sheet.dart';
import 'package:primallift/features/notifications/presentation/reminder_providers.dart';
import 'package:primallift/features/profile/presentation/widgets/settings_card.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/domain/weekly_goal.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// You tab: weekly goal and workout reminders.
class TrainingCard extends ConsumerWidget {
  const TrainingCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final goal = ref.watch(settingsProvider.select((s) => s.weeklyGoal));
    final reminders = ref.watch(reminderSettingsProvider);

    Future<void> pickGoal() async {
      final picked = await showOptionSheet<int>(
        context,
        title: l10n.weeklyGoalTitle,
        selected: goal,
        options: [
          for (var d = WeeklyGoal.min; d <= WeeklyGoal.max; d++)
            SheetOption(d, l10n.weeklyGoalValue(d)),
        ],
      );
      if (picked != null) {
        await ref.read(settingsProvider.notifier).setWeeklyGoal(picked.value);
      }
    }

    return SettingsCard(
      title: l10n.sectionTraining,
      children: [
        SettingsTile(
          icon: Icons.flag_rounded,
          title: l10n.weeklyGoalTitle,
          subtitle: l10n.weeklyGoalValue(goal),
          onTap: () => unawaited(pickGoal()),
        ),
        SettingsTile(
          icon: Icons.notifications_active_rounded,
          title: l10n.remindersTitle,
          subtitle: reminderSummary(context, reminders),
          onTap: () => unawaited(context.push('/reminders')),
        ),
      ],
    );
  }
}
