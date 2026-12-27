import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/widgets/option_sheet.dart';
import 'package:primallift/features/achievements/presentation/badge_providers.dart';
import 'package:primallift/features/health_sync/domain/health_workout.dart';
import 'package:primallift/features/health_sync/presentation/health_sync_providers.dart';
import 'package:primallift/features/notifications/presentation/reminder_providers.dart';
import 'package:primallift/features/profile/presentation/widgets/settings_card.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/domain/weekly_goal.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// You tab: weekly goal, reminders, badges and the health app.
class TrainingCard extends ConsumerWidget {
  const TrainingCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final goal = ref.watch(settingsProvider.select((s) => s.weeklyGoal));
    final reminders = ref.watch(reminderSettingsProvider);
    final badges = ref.watch(workoutBadgesProvider);
    final health = ref.watch(healthAvailabilityProvider).value;
    final showHealth =
        health != null && health != HealthAvailability.unsupported;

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
        SettingsTile(
          icon: Icons.military_tech_rounded,
          title: l10n.badgesTitle,
          subtitle: l10n.badgesSummary(
            badges.where((b) => b.earned).length,
            badges.length,
          ),
          onTap: () => unawaited(context.push('/badges')),
        ),
        if (showHealth)
          SettingsTile(
            icon: Icons.favorite_rounded,
            title: healthAppName(context),
            subtitle: ref.watch(healthSyncProvider)
                ? l10n.healthOn
                : l10n.healthOff,
            onTap: () => unawaited(context.push('/health')),
          ),
      ],
    );
  }
}
