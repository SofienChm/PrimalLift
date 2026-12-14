import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/core/time/duration_format.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Bottom sheet to choose the default rest, from [min] to [max] by [step].
/// Returns the chosen duration in seconds, or null when dismissed.
Future<int?> showRestTimeSheet(
  BuildContext context, {
  required int seconds,
  required Duration min,
  required Duration max,
  required Duration step,
}) {
  return showModalBottomSheet<int>(
    context: context,
    showDragHandle: true,
    builder: (context) => _RestTimeSheet(
      initial: seconds,
      min: min.inSeconds,
      max: max.inSeconds,
      step: step.inSeconds,
    ),
  );
}

class _RestTimeSheet extends StatefulWidget {
  const _RestTimeSheet({
    required this.initial,
    required this.min,
    required this.max,
    required this.step,
  });

  final int initial;
  final int min;
  final int max;
  final int step;

  @override
  State<_RestTimeSheet> createState() => _RestTimeSheetState();
}

class _RestTimeSheetState extends State<_RestTimeSheet> {
  late int _seconds = widget.initial.clamp(widget.min, widget.max);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final label = formatMinSec(Duration(seconds: _seconds));
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          0,
          AppSpacing.xl,
          AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.restTitle,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              label,
              textAlign: TextAlign.center,
              style: theme.textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Slider(
              value: _seconds.toDouble(),
              min: widget.min.toDouble(),
              max: widget.max.toDouble(),
              divisions: (widget.max - widget.min) ~/ widget.step,
              label: label,
              semanticFormatterCallback: (_) => label,
              onChanged: (v) => setState(() => _seconds = v.round()),
            ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(_seconds),
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }
}
