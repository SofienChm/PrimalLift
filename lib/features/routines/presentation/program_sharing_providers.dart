import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show FutureProviderFamily;
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/features/routines/data/share_record_store.dart';
import 'package:primallift/features/routines/domain/custom_program.dart';
import 'package:primallift/features/routines/domain/routine.dart';
import 'package:primallift/features/routines/domain/share_code.dart';
import 'package:primallift/features/routines/domain/shared_program.dart';
import 'package:primallift/features/routines/presentation/custom_program_providers.dart';
import 'package:primallift/features/routines/presentation/routine_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:share_plus/share_plus.dart';

/// Published share codes. Overridden in `feature_links.dart` with the
/// Firestore implementation (it shares the app's Firestore settings), and
/// with a fake in tests.
final sharedProgramRepositoryProvider = Provider<SharedProgramRepository>(
  (_) => throw UnimplementedError('Overridden in feature_links.dart'),
);

/// Whether the user has an account (guests cannot share, only import).
/// Overridden in `feature_links.dart` from the auth state.
final canShareProgramsProvider = Provider<bool>((_) => false);

/// Name offered as "shown with the program", from the profile. Overridden
/// in `feature_links.dart`.
final sharerNameSuggestionProvider = Provider<String?>((_) => null);

/// Host of program links (`https://<host>/p/<code>`): the flavor's Firebase
/// Hosting site, overridden in `bootstrap`. Null (tests) sends the code
/// without a link.
final programLinkHostProvider = Provider<String?>((_) => null);

/// Opens the system share sheet with the given text. Override in tests.
final shareTextProvider = Provider<Future<void> Function(String text)>(
  (_) =>
      (text) async => SharePlus.instance.share(ShareParams(text: text)),
);

final shareRecordStoreProvider = Provider<ShareRecordStore>(
  (ref) => ShareRecordStore(ref.watch(sharedPreferencesProvider)),
);

/// Codes this device shared, per custom program id.
class ShareRecordsNotifier extends Notifier<Map<String, ShareRecord>> {
  @override
  Map<String, ShareRecord> build() =>
      ref.watch(shareRecordStoreProvider).readAll();

  Future<void> put(String programId, ShareRecord? record) async {
    await ref.read(shareRecordStoreProvider).write(programId, record);
    final next = {...state};
    if (record == null) {
      next.remove(programId);
    } else {
      next[programId] = record;
    }
    state = next;
  }
}

final shareRecordsProvider =
    NotifierProvider<ShareRecordsNotifier, Map<String, ShareRecord>>(
      ShareRecordsNotifier.new,
    );

/// The program shared under a code, read from the cloud each time the
/// preview opens; null when the code is unknown.
final FutureProviderFamily<SharedProgram?, String> sharedProgramProvider =
    FutureProvider.autoDispose.family<SharedProgram?, String>(
      (ref, code) => ref.watch(sharedProgramRepositoryProvider).fetch(code),
    );

final programSharingActionsProvider = Provider<ProgramSharingActions>(
  ProgramSharingActions.new,
);

/// Shares custom programs and adds shared ones to the user's library.
class ProgramSharingActions {
  ProgramSharingActions(this._ref, {Random? random})
    : _random = random ?? Random.secure();

  final Ref _ref;
  final Random _random;

  /// Codes drawn before giving up when each one is taken (in practice the
  /// first one is free: there are about a billion codes).
  static const maxAttempts = 5;

  SharedProgramRepository get _repository =>
      _ref.read(sharedProgramRepositoryProvider);

  /// Whether sharing [program] now would make a new code: never shared from
  /// this device, or changed since.
  bool needsNewCode(CustomProgram program, List<Routine> routines) {
    final record = _ref.read(shareRecordsProvider)[program.id];
    if (record == null) return true;
    return record.fingerprint !=
        SharedProgram.snapshot(
          code: record.code,
          program: program,
          routines: routines,
        ).fingerprint;
  }

  /// Publishes [program] and returns its code. An unchanged program keeps
  /// the code it was shared with; a changed one gets a new code and the old
  /// one stops working.
  Future<String> share(
    CustomProgram program,
    List<Routine> routines, {
    String? sharerName,
  }) async {
    final uid = _ref.read(currentUserIdProvider);
    if (uid == null) throw StateError('No signed-in user');
    final previous = _ref.read(shareRecordsProvider)[program.id];
    if (previous != null && !needsNewCode(program, routines)) {
      return previous.code;
    }

    for (var attempt = 1; ; attempt++) {
      final shared = SharedProgram.snapshot(
        code: generateShareCode(_random),
        program: program,
        routines: routines,
        sharerName: sharerName,
      );
      if (!shared.isValid) throw StateError('Program cannot be shared');
      try {
        await _repository.publish(uid, shared);
      } on ShareCodeTakenException {
        if (attempt >= maxAttempts) rethrow;
        continue;
      }
      await _ref
          .read(shareRecordsProvider.notifier)
          .put(
            program.id,
            ShareRecord(code: shared.code, fingerprint: shared.fingerprint),
          );
      if (previous != null) {
        // Best effort: an old code left behind only shows an old version.
        unawaited(_repository.delete(previous.code).catchError((Object _) {}));
      }
      unawaited(
        _ref
            .read(analyticsProvider)
            .log(AnalyticsEvent.programShared(shared.routines.length)),
      );
      return shared.code;
    }
  }

  /// Stops sharing [programId]: its code stops working.
  Future<void> stopSharing(String programId) async {
    final record = _ref.read(shareRecordsProvider)[programId];
    if (record == null) return;
    await _repository.delete(record.code);
    await _ref.read(shareRecordsProvider.notifier).put(programId, null);
  }

  /// Copies [shared] into the user's library as new routines and a new
  /// program, and returns the program's id.
  Future<String> addToLibrary(SharedProgram shared) async {
    final routines = _ref.read(routineActionsProvider);
    final ids = <String>[];
    for (final draft in shared.routineDrafts()) {
      if (draft.canSave) ids.add(await routines.save(draft));
    }
    final id = await _ref
        .read(customProgramActionsProvider)
        .save(shared.programDraft(ids));
    unawaited(
      _ref
          .read(analyticsProvider)
          .log(AnalyticsEvent.programImported(ids.length)),
    );
    return id;
  }
}
