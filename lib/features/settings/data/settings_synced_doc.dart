import 'package:primallift/data/sync/synced_doc.dart';
import 'package:primallift/features/settings/data/local_settings_repository.dart';
import 'package:primallift/features/settings/domain/app_settings.dart';
import 'package:primallift/features/settings/domain/settings_repository.dart';

/// Syncs the preferences that belong to the person. Consent stays per
/// device (it is given on each device), and so do the one-time prompts.
class SettingsSyncedDoc implements SyncedDoc {
  SettingsSyncedDoc(this._repo);

  final SettingsRepository _repo;

  static const _fields = [
    'weightUnit',
    'themeMode',
    'languageCode',
    'restSeconds',
    'homeEquipment',
    'weeklyGoal',
  ];

  @override
  String get kind => LocalSettingsRepository.kind;

  @override
  bool get perUser => false;

  @override
  Map<String, Object?>? read(String uid) {
    final json = _repo.load().toJson();
    return {for (final field in _fields) field: json[field]};
  }

  @override
  Future<void> write(String uid, Map<String, Object?>? data) {
    if (data == null) return Future.value();
    final AppSettings remote;
    try {
      remote = AppSettings.fromJson(data);
    } on Object {
      // Unreadable (e.g. written by a newer app version): keep ours.
      return Future.value();
    }
    return _repo.save(
      _repo.load().copyWith(
        weightUnit: remote.weightUnit,
        themeMode: remote.themeMode,
        languageCode: remote.languageCode,
        restSeconds: remote.restSeconds,
        homeEquipment: remote.homeEquipment,
        weeklyGoal: remote.weeklyGoal,
      ),
    );
  }
}
