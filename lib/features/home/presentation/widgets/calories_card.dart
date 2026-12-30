import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/health_sync/domain/day_calories.dart';
import 'package:primallift/features/health_sync/domain/health_workout.dart';
import 'package:primallift/features/health_sync/presentation/health_sync_providers.dart';
import 'package:primallift/features/home/presentation/home_providers.dart';
import 'package:primallift/features/workouts/presentation/calorie_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Today's active calories and where they come from, with a hint to add the
/// body weight or to connect the health app when that would help.
class CaloriesCard extends ConsumerStatefulWidget {
  const CaloriesCard({super.key});

  @override
  ConsumerState<CaloriesCard> createState() => _CaloriesCardState();
}

class _CaloriesCardState extends ConsumerState<CaloriesCard> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // The watch or phone keeps counting while the app is away.
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.invalidate(healthTodayActivityProvider),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final calories = ref.watch(todayCaloriesProvider);
    final hasWeight = ref.watch(bodyWeightKgProvider) != null;
    final readsHealth = ref.watch(healthCaloriesProvider);
    final canConnect = switch (ref.watch(healthAvailabilityProvider).value) {
      HealthAvailability.available || HealthAvailability.needsInstall => true,
      _ => false,
    };
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );

    final source = switch (calories?.source) {
      CaloriesSource.watch => l10n.homeCaloriesFromWatch,
      CaloriesSource.phoneAndEstimate => l10n.homeCaloriesFromPhone,
      CaloriesSource.estimate => l10n.homeCaloriesEstimate,
      null => l10n.homeCaloriesEmpty,
    };
    // One hint at most: the weight first, it makes every estimate possible.
    final hint = calories?.source == CaloriesSource.watch
        ? null
        : !hasWeight
        ? (
            l10n.homeCaloriesNeedWeight,
            l10n.homeCaloriesAddWeight,
            '/profile/edit',
          )
        : canConnect && !readsHealth
        ? (
            l10n.homeCaloriesConnect(healthAppName(context)),
            l10n.homeCaloriesConnectAction,
            '/health',
          )
        : null;

    return Card(
      margin: EdgeInsets.zero,
      semanticContainer: false,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: AppSpacing.minTouchTarget,
                  height: AppSpacing.minTouchTarget,
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.local_fire_department_rounded,
                    color: scheme.primary,
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.homeCaloriesTitle,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (calories != null)
                        Text(
                          l10n.caloriesValue(
                            NumberFormat.decimalPattern(
                              locale,
                            ).format(calories.kcal),
                          ),
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      Text(source, style: muted),
                    ],
                  ),
                ),
              ],
            ),
            if (hint case (final text, final action, final route)) ...[
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(child: Text(text, style: muted)),
                  const SizedBox(width: AppSpacing.sm),
                  TextButton(
                    onPressed: () => unawaited(context.push(route)),
                    child: Text(action),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
