import 'package:primallift/data/sync/doc_sync_marks.dart';
import 'package:primallift/data/sync/synced_doc.dart';

/// Two-way sync of a user's small documents (profile, settings, active
/// program). Downloads first, then uploads; last write wins on `updatedAt`.
class DocSync {
  DocSync({
    required List<SyncedDoc> docs,
    required DocSyncMarks marks,
    required DocRemote remote,
    DateTime Function()? clock,
  }) : _docs = {for (final doc in docs) doc.kind: doc},
       _marks = marks,
       _remote = remote,
       _clock = clock ?? DateTime.now;

  final Map<String, SyncedDoc> _docs;
  final DocSyncMarks _marks;
  final DocRemote _remote;
  final DateTime Function() _clock;

  static final _never = DateTime.utc(1970);

  /// Syncs every document of [uid]; returns the kinds replaced locally by a
  /// cloud version, so the app can reload them.
  Future<Set<String>> sync(String uid) async {
    final changed = await pull(uid);
    await push(uid);
    return changed;
  }

  /// The sync state of [doc] for [uid]. A value never synced with this
  /// account is offered for upload, but any cloud copy beats it.
  DocMark _state(SyncedDoc doc, String uid) {
    final mark = _marks.read(doc.kind, uid: doc.perUser ? uid : null);
    if (mark != null && mark.owner == uid) return mark;
    return DocMark(
      owner: uid,
      updatedAt: _never,
      pending: doc.read(uid) != null,
    );
  }

  Future<Set<String>> pull(String uid) async {
    final page = await _remote.pull(uid, cursor: _marks.cursor(uid));
    final changed = <String>{};
    for (final remote in page.docs) {
      // A newer app version may sync kinds this one does not know.
      final doc = _docs[remote.kind];
      if (doc == null) continue;
      if (!remote.updatedAt.isAfter(_state(doc, uid).updatedAt)) continue;
      await doc.write(uid, remote.data);
      // Written after the value: its save marked it as a local edit.
      await _marks.write(
        doc.kind,
        DocMark(owner: uid, updatedAt: remote.updatedAt, pending: false),
        uid: doc.perUser ? uid : null,
      );
      changed.add(doc.kind);
    }
    final cursor = page.cursor;
    if (cursor != null) await _marks.setCursor(uid, cursor);
    return changed;
  }

  Future<void> push(String uid) async {
    for (final doc in _docs.values) {
      final scope = doc.perUser ? uid : null;
      final before = _marks.read(doc.kind, uid: scope);
      final state = _state(doc, uid);
      if (!state.pending) continue;
      final updatedAt = state.updatedAt == _never
          ? _clock().toUtc()
          : state.updatedAt;
      await _remote.push(
        uid,
        RemoteDoc(kind: doc.kind, data: doc.read(uid), updatedAt: updatedAt),
      );
      // Edited again during the upload: stays pending for the next push.
      final after = _marks.read(doc.kind, uid: scope);
      if (after?.updatedAt != before?.updatedAt) continue;
      await _marks.write(
        doc.kind,
        DocMark(owner: uid, updatedAt: updatedAt, pending: false),
        uid: scope,
      );
    }
  }
}
