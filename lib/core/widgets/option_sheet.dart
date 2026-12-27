import 'package:flutter/material.dart';
import 'package:primallift/core/theme/app_spacing.dart';

class SheetOption<T> {
  const SheetOption(this.value, this.label);

  final T value;
  final String label;
}

/// Bottom sheet with a single-choice list. Returns null when dismissed.
/// The value is wrapped so that a null option value can be told apart from
/// a dismissed sheet.
Future<({T value})?> showOptionSheet<T>(
  BuildContext context, {
  required String title,
  required List<SheetOption<T>> options,
  required T selected,
}) {
  return showModalBottomSheet<({T value})>(
    context: context,
    showDragHandle: true,
    builder: (context) {
      final theme = Theme.of(context);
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              // Scrolls when the options are taller than the sheet.
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      for (final option in options)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(option.label),
                          trailing: option.value == selected
                              ? Icon(
                                  Icons.check_rounded,
                                  color: theme.colorScheme.primary,
                                )
                              : null,
                          onTap: () =>
                              Navigator.of(context).pop((value: option.value)),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
