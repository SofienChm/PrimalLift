import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/settings/domain/app_language.dart';

void main() {
  test('fromCode finds our languages only', () {
    expect(AppLanguage.fromCode('it'), AppLanguage.italian);
    expect(AppLanguage.fromCode('fr'), AppLanguage.french);
    expect(AppLanguage.fromCode('de'), isNull);
    expect(AppLanguage.fromCode(null), isNull);
  });

  test('matchDevice picks the first supported device language', () {
    expect(AppLanguage.matchDevice(['de', 'it', 'fr']), AppLanguage.italian);
    expect(AppLanguage.matchDevice(['fr']), AppLanguage.french);
  });

  test('matchDevice falls back to English', () {
    expect(AppLanguage.matchDevice(['de', 'es']), AppLanguage.english);
    expect(AppLanguage.matchDevice(const []), AppLanguage.english);
  });
}
