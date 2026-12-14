import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/workouts/domain/week.dart';

/// One-week strip of days. The selected day is filled with the accent color;
/// today is outlined when it is not selected.
class WeekCalendar extends StatelessWidget {
  const WeekCalendar({
    required this.days,
    required this.selected,
    required this.today,
    required this.onSelected,
    super.key,
  });

  final List<DateTime> days;
  final DateTime selected;
  final DateTime today;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();

    return Row(
      children: [
        for (final day in days)
          Expanded(
            child: _DayCell(
              weekday: DateFormat.E(locale).format(day),
              dayNumber: DateFormat.d(locale).format(day),
              semanticLabel: DateFormat.MMMMEEEEd(locale).format(day),
              isSelected: isSameDay(day, selected),
              isToday: isSameDay(day, today),
              onTap: () => onSelected(day),
            ),
          ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.weekday,
    required this.dayNumber,
    required this.semanticLabel,
    required this.isSelected,
    required this.isToday,
    required this.onTap,
  });

  static const double _circleSize = 40;

  final String weekday;
  final String dayNumber;
  final String semanticLabel;
  final bool isSelected;
  final bool isToday;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final numberColor = isSelected
        ? scheme.onPrimary
        : (isToday ? scheme.primary : scheme.onSurface);

    return Semantics(
      button: true,
      selected: isSelected,
      label: semanticLabel,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        child: ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
            child: Column(
              children: [
                Text(
                  weekday,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: _circleSize,
                  height: _circleSize,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected ? scheme.primary : Colors.transparent,
                    border: Border.all(
                      color: isToday && !isSelected
                          ? scheme.primary
                          : Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    dayNumber,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: numberColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
