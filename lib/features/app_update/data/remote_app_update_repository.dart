import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:primallift/features/app_update/domain/app_update.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Remote Config parameter names, set in each Firebase project's console.
abstract final class UpdateConfigKeys {
  static const latestVersion = 'latest_version';
  static const notesEn = 'update_notes_en';
  static const notesFr = 'update_notes_fr';
}

/// Reads the announced release from Remote Config, the running version from
/// the platform, and keeps the last shown version in SharedPreferences (per
/// device, not synced).
class RemoteAppUpdateRepository implements AppUpdateRepository {
  RemoteAppUpdateRepository(
    this._prefs, {
    Future<Map<String, String>> Function()? readRemote,
    Future<String> Function()? readInstalled,
  }) : _readRemote = readRemote ?? _fetchRemoteConfig,
       _readInstalled = readInstalled ?? _platformVersion;

  static const _shownKey = 'update_popup_shown_version';

  final SharedPreferences _prefs;
  final Future<Map<String, String>> Function() _readRemote;
  final Future<String> Function() _readInstalled;

  @override
  Future<String> installedVersion() => _readInstalled();

  @override
  Future<AvailableUpdate?> latestRelease() async {
    final Map<String, String> values;
    try {
      values = await _readRemote();
    } on Object catch (error) {
      // Offline or Remote Config down: simply no popup this time.
      if (kDebugMode) debugPrint('Update check failed: $error');
      return null;
    }
    final version = values[UpdateConfigKeys.latestVersion]?.trim() ?? '';
    if (version.isEmpty) return null;
    return AvailableUpdate(
      version: version,
      notes: {
        'en': values[UpdateConfigKeys.notesEn] ?? '',
        'fr': values[UpdateConfigKeys.notesFr] ?? '',
      },
    );
  }

  @override
  String? shownVersion() => _prefs.getString(_shownKey);

  @override
  Future<void> markShown(String version) =>
      _prefs.setString(_shownKey, version);

  static Future<String> _platformVersion() async =>
      (await PackageInfo.fromPlatform()).version;

  static Future<Map<String, String>> _fetchRemoteConfig() async {
    final config = FirebaseRemoteConfig.instance;
    await config.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        // Debug builds fetch every time so the popup can be tested.
        minimumFetchInterval: kDebugMode
            ? Duration.zero
            : const Duration(hours: 1),
      ),
    );
    await config.setDefaults(const {
      UpdateConfigKeys.latestVersion: '',
      UpdateConfigKeys.notesEn: '',
      UpdateConfigKeys.notesFr: '',
    });
    await config.fetchAndActivate();
    return {
      for (final key in const [
        UpdateConfigKeys.latestVersion,
        UpdateConfigKeys.notesEn,
        UpdateConfigKeys.notesFr,
      ])
        key: config.getString(key),
    };
  }
}
