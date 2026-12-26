import 'dart:convert';
import 'dart:io';

import 'package:primallift/app/account/local_data_wiper.dart';
import 'package:primallift/data/sync/sync_scheduler.dart';
import 'package:primallift/features/auth/domain/auth_repository.dart';
import 'package:primallift/features/profile/domain/account_actions.dart';

/// Reads the signed-in user's data for an export.
typedef ExportSource = Future<Map<String, Object?>> Function();

/// Writes [contents] to a file named [fileName] and returns its path.
typedef ExportWriter =
    Future<String> Function(String fileName, String contents);

/// Opens the system share sheet for the file at [path].
typedef FileSharer = Future<void> Function(String path);

class AppAccountActions implements AccountActions {
  AppAccountActions({
    required AuthRepository auth,
    required SyncScheduler scheduler,
    required LocalDataWiper wiper,
    required ExportSource exportSource,
    required ExportWriter writer,
    required FileSharer share,
    required DateTime Function() clock,
    Future<void> Function()? afterWipe,
  }) : _auth = auth,
       _scheduler = scheduler,
       _wiper = wiper,
       _exportSource = exportSource,
       _writer = writer,
       _share = share,
       _clock = clock,
       _afterWipe = afterWipe;

  final AuthRepository _auth;
  final SyncScheduler _scheduler;
  final LocalDataWiper _wiper;
  final ExportSource _exportSource;
  final ExportWriter _writer;
  final FileSharer _share;
  final DateTime Function() _clock;
  final Future<void> Function()? _afterWipe;

  @override
  Future<void> deleteAccount({String? password}) async {
    if (password != null) await _auth.reauthenticateWithPassword(password);
    // A sync finishing after the server deleted the data would upload it
    // again, so wait for any running sync and block new ones.
    await _scheduler.hold();
    try {
      await _auth.deleteAccount();
    } on Object {
      _scheduler.release();
      rethrow;
    }
    // The deleted user must never be synced again, even if the sign-out
    // reaches the scheduler only after the release below.
    _scheduler.setUser(null);
    try {
      await _wiper.wipe();
      await _afterWipe?.call();
    } finally {
      _scheduler.release();
    }
  }

  @override
  Future<void> exportData() async {
    final data = await _exportSource();
    final now = _clock();
    final date = '${now.year}-${_two(now.month)}-${_two(now.day)}';
    final path = await _writer(
      'primallift-export-$date.json',
      const JsonEncoder.withIndent('  ').convert(data),
    );
    await _share(path);
  }

  static String _two(int n) => n.toString().padLeft(2, '0');
}

/// Default [ExportWriter]: a file in [directory] (the app's temp folder).
Future<String> writeExportFile(
  Directory directory,
  String fileName,
  String contents,
) async {
  final file = File('${directory.path}/$fileName');
  await file.writeAsString(contents, flush: true);
  return file.path;
}
