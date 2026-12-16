import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/media/media_cache.dart';

/// Server with one file per path; counts requests.
class _FakeServer {
  final files = <String, ({List<int> bytes, String etag})>{};
  final requests = <({String path, String? etag})>[];
  bool offline = false;
  int? forcedStatus;
  Completer<void>? gate;

  Future<MediaResponse> call(Uri uri, {String? etag}) async {
    requests.add((path: uri.path, etag: etag));
    await gate?.future;
    if (offline) throw const SocketException('offline');
    final status = forcedStatus;
    if (status != null) return MediaResponse(status);
    final file = files[uri.path];
    if (file == null) return const MediaResponse(404);
    if (etag == file.etag) return const MediaResponse(304);
    return MediaResponse(200, bytes: file.bytes, etag: file.etag);
  }
}

void main() {
  final uri = Uri.parse('https://media.test/exercises/videos/squat.mp4');
  late Directory dir;
  late _FakeServer server;
  late DateTime now;
  late MediaCache cache;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('media_cache_test');
    server = _FakeServer();
    now = DateTime.utc(2026, 12, 15, 9);
    cache = MediaCache(
      directory: () async => dir,
      fetch: server.call,
      clock: () => now,
    );
  });
  tearDown(() => dir.deleteSync(recursive: true));

  test('downloads once, then serves the local copy', () async {
    server.files[uri.path] = (bytes: [1, 2, 3], etag: '"v1"');

    final first = await cache.get(uri);
    final second = await cache.get(uri);

    expect(first!.readAsBytesSync(), [1, 2, 3]);
    expect(second!.path, first.path);
    expect(server.requests, hasLength(1));
  });

  test('after a day, asks if changed; unchanged keeps the copy', () async {
    server.files[uri.path] = (bytes: [1], etag: '"v1"');
    await cache.get(uri);

    now = now.add(const Duration(days: 1, minutes: 1));
    final file = await cache.get(uri);

    expect(server.requests.last.etag, '"v1"');
    expect(file!.readAsBytesSync(), [1]);
    // Checked again just now: no request for another day.
    await cache.get(uri);
    expect(server.requests, hasLength(2));
  });

  test('a replaced file is downloaded again', () async {
    server.files[uri.path] = (bytes: [1], etag: '"v1"');
    await cache.get(uri);
    server.files[uri.path] = (bytes: [9, 9], etag: '"v2"');

    now = now.add(const Duration(days: 2));
    final file = await cache.get(uri);

    expect(file!.readAsBytesSync(), [9, 9]);
  });

  test('a missing file is remembered for a day', () async {
    expect(await cache.get(uri), isNull);
    expect(await cache.get(uri), isNull);
    expect(server.requests, hasLength(1));

    server.files[uri.path] = (bytes: [1], etag: '"v1"');
    now = now.add(const Duration(days: 1, minutes: 1));
    expect(await cache.get(uri), isNotNull, reason: 'uploaded since');
  });

  test('a file removed from the server is removed from the device', () async {
    server.files[uri.path] = (bytes: [1], etag: '"v1"');
    final file = await cache.get(uri);
    server.files.remove(uri.path);

    now = now.add(const Duration(days: 2));

    expect(await cache.get(uri), isNull);
    expect(file!.existsSync(), isFalse);
  });

  test('offline: keeps the copy, or gives null without one', () async {
    server.offline = true;
    expect(await cache.get(uri), isNull);

    server
      ..offline = false
      ..files[uri.path] = (bytes: [1], etag: '"v1"');
    expect(await cache.get(uri), isNotNull, reason: 'offline is not cached');

    server.offline = true;
    now = now.add(const Duration(days: 2));
    expect((await cache.get(uri))!.readAsBytesSync(), [1]);
  });

  test('a server error keeps the copy', () async {
    server.files[uri.path] = (bytes: [1], etag: '"v1"');
    await cache.get(uri);
    server.forcedStatus = 500;

    now = now.add(const Duration(days: 2));

    expect((await cache.get(uri))!.readAsBytesSync(), [1]);
  });

  test('simultaneous requests download once', () async {
    server
      ..files[uri.path] = (bytes: [1], etag: '"v1"')
      ..gate = Completer<void>();

    final both = Future.wait([cache.get(uri), cache.get(uri)]);
    server.gate!.complete();
    final files = await both;

    expect(files.every((f) => f != null), isTrue);
    expect(server.requests, hasLength(1));
  });

  test('files are kept by path, whatever the host', () async {
    server.files[uri.path] = (bytes: [1], etag: '"v1"');
    await cache.get(uri);

    final moved = Uri.parse('https://cdn.other/exercises/videos/squat.mp4');
    expect(await cache.get(moved), isNotNull);
    expect(server.requests, hasLength(1));
  });
}
