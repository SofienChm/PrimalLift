import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_grid.dart';
import 'package:primallift/features/exercises/presentation/widgets/muscle_filter_carousel.dart';
import 'package:primallift/features/workouts/domain/week.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';
import 'package:primallift/features/workouts/presentation/widgets/day_log_section.dart';
import 'package:primallift/features/workouts/presentation/widgets/week_calendar.dart';
import 'package:primallift/features/workouts/presentation/workout_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Workout tab: week calendar, what was logged on the selected day, muscle
/// filters and the exercise grid. Tapping an exercise opens the set logger
/// for the selected day.
class WorkoutScreen extends ConsumerWidget {
  const WorkoutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final selectedDay = ref.watch(selectedDayProvider);
    final now = ref.watch(clockProvider)();
    final today = DateTime(now.year, now.month, now.day);
    final muscle = ref.watch(muscleFilterProvider);
    // MaterialLocalizations counts from Sunday = 0; DateTime uses Sunday = 7.
    final firstDayIndex = MaterialLocalizations.of(
      context,
    ).firstDayOfWeekIndex;
    final days = weekDaysOf(
      selectedDay,
      firstWeekday: firstDayIndex == 0 ? DateTime.sunday : firstDayIndex,
    );
    // The floating nav bar sits over the bottom; let the grid scroll under it.
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    void openLog(String exerciseId) {
      if (selectedDay.isAfter(today)) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.logFutureDay)));
        return;
      }
      unawaited(
        context.push('/exercise-log/$exerciseId?day=${dayKey(selectedDay)}'),
      );
    }

    Future<void> pickDate() async {
      final picked = await showDatePicker(
        context: context,
        initialDate: selectedDay.isAfter(today) ? today : selectedDay,
        firstDate: DateTime(today.year - 10),
        lastDate: today,
        helpText: l10n.pickDate,
      );
      if (picked != null) ref.read(selectedDayProvider.notifier).select(picked);
    }

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.sm,
                  AppSpacing.sm,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.navWorkout,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            DateFormat.yMMMM(locale).format(selectedDay),
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.pickDate,
                      onPressed: pickDate,
                      icon: const Icon(Icons.calendar_month_outlined),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                child: WeekCalendar(
                  days: days,
                  selected: selectedDay,
                  today: today,
                  onSelected: ref.read(selectedDayProvider.notifier).select,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  0,
                ),
                child: DayLogSection(
                  day: selectedDay,
                  today: today,
                  onOpen: openLog,
                  onSummary: () => unawaited(
                    context.push('/day-summary?day=${dayKey(selectedDay)}'),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(
                  top: AppSpacing.lg,
                  bottom: AppSpacing.md,
                ),
                child: MuscleFilterCarousel(
                  selected: muscle,
                  onSelected: ref.read(muscleFilterProvider.notifier).toggle,
                ),
              ),
            ),
            SliverExerciseGrid(
              exercises: ref.watch(filteredExercisesProvider),
              onTap: (exercise) => openLog(exercise.id),
              padding: EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.lg + bottomInset,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
