import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/theme/app_spacing.dart';
import 'package:primallift/features/settings/domain/app_language.dart';
import 'package:primallift/features/settings/presentation/app_language_label.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// First screen after install: the user picks the app language. The router
/// moves on once it is saved.
class LanguageScreen extends ConsumerStatefulWidget {
  const LanguageScreen({super.key});

  @override
  ConsumerState<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends ConsumerState<LanguageScreen> {
  late AppLanguage _selected = AppLanguage.matchDevice(
    WidgetsBinding.instance.platformDispatcher.locales.map(
      (locale) => locale.languageCode,
    ),
  );

  @override
  Widget build(BuildContext context) {
    // Shows the screen in the language being picked, so the choice previews
    // itself before it is saved.
    return Localizations.override(
      context: context,
      locale: Locale(_selected.code),
      child: Builder(builder: _buildContent),
    );
  }

  Widget _buildContent(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.xl),
                children: [
                  Text(
                    l10n.appName,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.languagePickerTitle,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    l10n.languagePickerBody,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  for (final language in AppLanguage.values)
                    _LanguageOption(
                      label: language.nativeName(l10n),
                      selected: language == _selected,
                      onTap: () => setState(() => _selected = language),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: FilledButton(
                onPressed: () =>
                    ref.read(settingsProvider.notifier).setLanguage(_selected),
                child: Text(l10n.languageContinue),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
          side: BorderSide(
            color: selected ? scheme.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Semantics(
          selected: selected,
          inMutuallyExclusiveGroup: true,
          child: ListTile(
            minTileHeight: AppSpacing.minTouchTarget + AppSpacing.sm,
            title: Text(label),
            trailing: selected
                ? Icon(Icons.check_circle_rounded, color: scheme.primary)
                : Icon(
                    Icons.radio_button_unchecked_rounded,
                    color: scheme.onSurfaceVariant,
                  ),
            onTap: onTap,
          ),
        ),
      ),
    );
  }
}
