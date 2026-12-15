import 'package:primallift/features/settings/domain/app_language.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Name of each language written in that language, as language pickers
/// usually show them (same text in every ARB file).
extension AppLanguageLabel on AppLanguage {
  String nativeName(AppLocalizations l10n) => switch (this) {
    AppLanguage.english => l10n.languageEnglish,
    AppLanguage.french => l10n.languageFrench,
    AppLanguage.italian => l10n.languageItalian,
  };
}
