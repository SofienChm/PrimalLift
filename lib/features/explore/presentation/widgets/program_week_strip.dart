import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/explore/presentation/program_labels.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Monday to Sunday, each with the session trained or a rest marker.
class ProgramWeekStrip extends StatelessWidget {
  const ProgramWeekStrip({required this.schedule, super.key});

  final List<ProgramDayKind?> schedule;

  // Any Monday: only used to get localized weekday names.
  static final DateTime _aMonday = DateTime(2024);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();

    return Row(
      children: [
        for (var i = 0; i < schedule.length; i++)
          Expanded(
            child: _Cell(
              weekday: DateFormat.E(
                locale,
              ).format(_aMonday.add(Duration(days: i))),
              day: schedule[i],
              l10n: l10n,
              scheme: scheme,
              textTheme: theme.textTheme,
            ),
          ),
      ],
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({
    required this.weekday,
    required this.day,
    required this.l10n,
    required this.scheme,
    required this.textTheme,
  });

  final String weekday;
  final ProgramDayKind? day;
  final AppLocalizations l10n;
  final ColorScheme scheme;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    final day = this.day;
    final training = day != null;
    final label = day?.title(l10n) ?? l10n.programRestDay;

    return Semantics(
      label: '$weekday: $label',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs / 2),
        child: Column(
          children: [
            Text(
              weekday,
              style: textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Container(
              height: 56,
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                color: training ? scheme.primary : scheme.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
              ),
              child: training
                  ? FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        day.shortTitle(l10n),
                        style: textTheme.labelMedium?.copyWith(
                          color: scheme.onPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    )
                  : Icon(
                      Icons.bedtime_outlined,
                      size: 18,
                      color: scheme.onSurfaceVariant,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
