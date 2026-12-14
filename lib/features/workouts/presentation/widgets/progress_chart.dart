import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:primallift/features/workouts/domain/exercise_progress.dart';

/// Line chart of [points], x spaced by real time between sessions.
/// [format] turns a plotted value into display text (unit included).
class ProgressChart extends StatelessWidget {
  const ProgressChart({
    required this.points,
    required this.format,
    required this.semanticLabel,
    super.key,
  });

  /// At least two points, oldest first, values already in display units.
  final List<ProgressPoint> points;
  final String Function(double value) format;

  /// Spoken summary: screen readers cannot read the drawing.
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.MMMd(locale);
    final first = points.first.day;
    double x(DateTime day) => day.difference(first).inHours / 24;

    final values = points.map((p) => p.value);
    final minValue = values.reduce((a, b) => a < b ? a : b);
    final maxValue = values.reduce((a, b) => a > b ? a : b);
    // Some headroom, and a visible band when every value is the same.
    final pad = maxValue == minValue
        ? (maxValue == 0 ? 1.0 : maxValue * 0.1)
        : (maxValue - minValue) * 0.15;
    final minY = (minValue - pad) < 0 ? 0.0 : minValue - pad;
    final labelStyle = theme.textTheme.labelSmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );

    Widget bottomTitle(double value, TitleMeta meta) {
      // Only the first and last dates: enough context, never crowded.
      if (value != meta.min && value != meta.max) return const SizedBox();
      final day = first.add(Duration(hours: (value * 24).round()));
      return SideTitleWidget(
        meta: meta,
        child: Text(dateFormat.format(day), style: labelStyle),
      );
    }

    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: AspectRatio(
        aspectRatio: 1.5,
        child: LineChart(
          LineChartData(
            minY: minY,
            maxY: maxValue + pad,
            gridData: FlGridData(
              drawVerticalLine: false,
              getDrawingHorizontalLine: (_) => FlLine(
                color: scheme.outlineVariant.withValues(alpha: 0.4),
                strokeWidth: 1,
              ),
            ),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              topTitles: const AxisTitles(),
              rightTitles: const AxisTitles(),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 48,
                  getTitlesWidget: (value, meta) => SideTitleWidget(
                    meta: meta,
                    child: Text(
                      NumberFormat.compact(locale: locale).format(value),
                      style: labelStyle,
                    ),
                  ),
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 28,
                  getTitlesWidget: bottomTitle,
                ),
              ),
            ),
            lineTouchData: LineTouchData(
              touchTooltipData: LineTouchTooltipData(
                getTooltipColor: (_) => scheme.surfaceContainerHighest,
                fitInsideHorizontally: true,
                getTooltipItems: (spots) => [
                  for (final spot in spots)
                    LineTooltipItem(
                      '${dateFormat.format(points[spot.spotIndex].day)}\n'
                      '${format(spot.y)}',
                      theme.textTheme.labelMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                ],
              ),
            ),
            lineBarsData: [
              LineChartBarData(
                spots: [for (final p in points) FlSpot(x(p.day), p.value)],
                color: scheme.primary,
                barWidth: 3,
                isStrokeCapRound: true,
                preventCurveOverShooting: true,
                isCurved: true,
                belowBarData: BarAreaData(
                  show: true,
                  color: scheme.primary.withValues(alpha: 0.12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
