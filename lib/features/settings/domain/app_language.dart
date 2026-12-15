/// Languages the app is translated into. The user picks one on first launch.
enum AppLanguage {
  english('en'),
  french('fr'),
  italian('it');

  const AppLanguage(this.code);

  /// ISO 639-1 code, as stored in `AppSettings.languageCode`.
  final String code;

  /// The language saved as [code], or null when it is not one of ours.
  static AppLanguage? fromCode(String? code) {
    for (final language in values) {
      if (language.code == code) return language;
    }
    return null;
  }

  /// First of the device's preferred languages that the app supports,
  /// English otherwise. Used to preselect a choice on first launch.
  static AppLanguage matchDevice(Iterable<String> deviceLanguageCodes) {
    for (final code in deviceLanguageCodes) {
      final match = fromCode(code);
      if (match != null) return match;
    }
    return english;
  }
}
