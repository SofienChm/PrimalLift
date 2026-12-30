/// A store release announced remotely (Firebase Remote Config), with the
/// "What's new" text per language.
class AvailableUpdate {
  const AvailableUpdate({required this.version, this.notes = const {}});

  /// Version name as in `pubspec.yaml`, without the build number: `1.4.0`.
  final String version;

  /// "What's new" text by language code (`en`, `fr`). May be empty.
  final Map<String, String> notes;

  /// Notes in [languageCode], else English, else none.
  String notesFor(String languageCode) {
    final text = notes[languageCode] ?? notes['en'] ?? '';
    return text.trim();
  }
}

/// Where the app learns about updates and remembers what it already showed.
abstract interface class AppUpdateRepository {
  /// Version name of the running app, such as `1.3.0`.
  Future<String> installedVersion();

  /// The latest release, or null when nothing is announced or the remote
  /// cannot be reached (offline must never bother the user).
  Future<AvailableUpdate?> latestRelease();

  /// Last version the popup was shown for, on this device.
  String? shownVersion();

  Future<void> markShown(String version);
}

/// Parses `1.4.0` (or `1.4.0+12`, the build number is ignored) into its
/// numbers. Returns null for anything else, so a typo in the remote value
/// shows nothing instead of a wrong popup.
List<int>? parseVersion(String raw) {
  final name = raw.trim().split('+').first;
  if (name.isEmpty) return null;
  final parts = <int>[];
  for (final part in name.split('.')) {
    final value = int.tryParse(part);
    if (value == null || value < 0) return null;
    parts.add(value);
  }
  return parts;
}

/// Negative when [a] is older than [b], zero when equal, positive when
/// newer. Missing parts count as 0 (`1.2` == `1.2.0`). Null if either does
/// not parse.
int? compareVersions(String a, String b) {
  final left = parseVersion(a);
  final right = parseVersion(b);
  if (left == null || right == null) return null;
  final length = left.length > right.length ? left.length : right.length;
  for (var i = 0; i < length; i++) {
    final x = i < left.length ? left[i] : 0;
    final y = i < right.length ? right[i] : 0;
    if (x != y) return x - y;
  }
  return 0;
}

/// The update to announce, or null: only a release newer than [installed]
/// that was not already shown on this device ([shown]).
AvailableUpdate? updateToShow({
  required String installed,
  required AvailableUpdate? latest,
  required String? shown,
}) {
  if (latest == null) return null;
  final newer = compareVersions(latest.version, installed);
  if (newer == null || newer <= 0) return null;
  if (shown != null && compareVersions(shown, latest.version) == 0) {
    return null;
  }
  return latest;
}
