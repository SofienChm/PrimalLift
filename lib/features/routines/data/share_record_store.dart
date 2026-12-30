import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// A custom program this device shared: its code, and the content it had
/// (`SharedProgram.fingerprint`) to tell whether it changed since.
class ShareRecord {
  const ShareRecord({required this.code, required this.fingerprint});

  final String code;
  final String fingerprint;
}

/// The codes this device shared, per custom program id. Kept on the device
/// only: on another phone the program shows as not shared, and sharing it
/// again makes a new code.
class ShareRecordStore {
  ShareRecordStore(this._prefs);

  final SharedPreferences _prefs;

  static const key = 'shared_program_codes';

  Map<String, ShareRecord> readAll() {
    final raw = _prefs.getString(key);
    if (raw == null) return {};
    try {
      final data = jsonDecode(raw);
      if (data is! Map) return {};
      return {
        for (final MapEntry(:key, :value) in data.entries)
          if (key is String &&
              value is Map &&
              value['code'] is String &&
              value['fingerprint'] is String)
            key: ShareRecord(
              code: value['code'] as String,
              fingerprint: value['fingerprint'] as String,
            ),
      };
    } on FormatException {
      return {};
    }
  }

  ShareRecord? read(String programId) => readAll()[programId];

  Future<void> write(String programId, ShareRecord? record) {
    final all = readAll();
    if (record == null) {
      all.remove(programId);
    } else {
      all[programId] = record;
    }
    return _prefs.setString(
      key,
      jsonEncode({
        for (final MapEntry(:key, :value) in all.entries)
          key: {'code': value.code, 'fingerprint': value.fingerprint},
      }),
    );
  }
}
