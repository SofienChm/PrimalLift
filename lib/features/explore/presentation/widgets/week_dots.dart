import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/explore/domain/program.dart';

/// Seven small bars, Monday to Sunday: filled on training days.
class WeekDots extends StatelessWidget {
  const WeekDots({required this.schedule, super.key});

  final List<ProgramDayKind?> schedule;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ExcludeSemantics(
      child: Row(
        children: [
          for (final day in schedule)
            Container(
              width: 18,
              height: 6,
              margin: const EdgeInsets.only(right: AppSpacing.xs),
              decoration: BoxDecoration(
                color: day == null
                    ? scheme.surfaceContainerHighest
                    : scheme.primary,
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
              ),
            ),
        ],
      ),
    );
  }
}
