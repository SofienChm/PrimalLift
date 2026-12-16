import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

/// Result of one download attempt.
class MediaResponse {
  const MediaResponse(this.status, {this.bytes, this.etag});

  final int status;

  /// Body when [status] is 200.
  final List<int>? bytes;

  /// Version tag of the file on the server, used to ask "has it changed?".
  final String? etag;
}

/// Downloads [uri]; with [etag], the server answers 304 when unchanged.
typedef MediaFetch = Future<MediaResponse> Function(Uri uri, {String? etag});

/// Keeps downloaded media (exercise pictures and videos) on the device, so
/// each file is downloaded once and still shows offline.
///
/// A cached file is used as is for [maxAge]; after that the server is asked
/// whether it changed (a replaced file is downloaded again). A file the
/// server does not have is remembered as missing for [maxAge] too, so a
/// grid of exercises without media does not ask again on every scroll.
class MediaCache {
  MediaCache({
    required Future<Directory> Function() directory,
    required MediaFetch fetch,
    DateTime Function()? clock,
    this.maxAge = const Duration(days: 1),
  }) : _directory = directory,
       _fetch = fetch,
       _clock = clock ?? DateTime.now;

  final Future<Directory> Function() _directory;
  final MediaFetch _fetch;
  final DateTime Function() _clock;
  final Duration maxAge;

  final _inFlight = <String, Future<File?>>{};

  /// The local copy of [uri], or null when the server does not have it (or
  /// it was never downloaded and the device is offline).
  Future<File?> get(Uri uri) {
    // Keyed by path only: moving to another host (custom domain) keeps the
    // files already downloaded.
    final name = uri.pathSegments.join('__');
    // Block body on purpose: returning the removed future from the callback
    // would make whenComplete wait on itself.
    return _inFlight[name] ??= _get(uri, name).whenComplete(() {
      unawaited(_inFlight.remove(name));
    });
  }

  Future<File?> _get(Uri uri, String name) async {
    final dir = await _directory();
    final file = File('${dir.path}/$name');
    final metaFile = File('${dir.path}/$name.meta');
    final meta = await _readMeta(metaFile);
    // Sync checks: a stat call is cheaper than an async round trip.
    final cached = file.existsSync() ? file : null;
    final now = _clock().toUtc();

    if (meta != null && now.difference(meta.checkedAt) < maxAge) {
      if (meta.missing) return null;
      if (cached != null) return cached;
    }

    final MediaResponse response;
    try {
      response = await _fetch(
        uri,
        etag: cached == null ? null : meta?.etag,
      );
    } on Object {
      // Offline or timed out: whatever we have is better than nothing.
      return cached;
    }

    switch (response.status) {
      case 200:
        // Written next to the target first, so a crash never leaves half a
        // file under the real name.
        final partial = File('${file.path}.part');
        await partial.writeAsBytes(response.bytes ?? const [], flush: true);
        await partial.rename(file.path);
        await _writeMeta(metaFile, _Meta(now, etag: response.etag));
        return file;
      case 304 when cached != null:
        await _writeMeta(metaFile, _Meta(now, etag: meta?.etag));
        return cached;
      case 403 || 404:
        if (cached != null) await cached.delete();
        await _writeMeta(metaFile, _Meta(now, missing: true));
        return null;
      default:
        // Server trouble: keep the copy, ask again next time.
        return cached;
    }
  }

  Future<_Meta?> _readMeta(File file) async {
    try {
      if (!file.existsSync()) return null;
      final json =
          jsonDecode(await file.readAsString()) as Map<String, dynamic>;
      return _Meta(
        DateTime.parse(json['checkedAt'] as String),
        etag: json['etag'] as String?,
        missing: json['missing'] as bool? ?? false,
      );
    } on Object {
      // Unreadable: treated as never checked.
      return null;
    }
  }

  Future<void> _writeMeta(File file, _Meta meta) => file.writeAsString(
    jsonEncode({
      'checkedAt': meta.checkedAt.toIso8601String(),
      'etag': meta.etag,
      'missing': meta.missing,
    }),
  );
}

class _Meta {
  const _Meta(this.checkedAt, {this.etag, this.missing = false});

  final DateTime checkedAt;
  final String? etag;
  final bool missing;
}

/// [MediaFetch] over HTTPS. Refuses bodies over [maxBytes]: exercise media
/// is small, anything bigger is a mistake on the server.
class HttpMediaFetcher {
  HttpMediaFetcher({this.maxBytes = 20 * 1024 * 1024})
    : _client = HttpClient()..connectionTimeout = const Duration(seconds: 15);

  final HttpClient _client;
  final int maxBytes;

  Future<MediaResponse> call(Uri uri, {String? etag}) async {
    final request = await _client.getUrl(uri);
    if (etag != null) request.headers.set(HttpHeaders.ifNoneMatchHeader, etag);
    final response = await request.close().timeout(
      const Duration(seconds: 30),
    );
    if (response.statusCode != HttpStatus.ok) {
      await response.drain<void>();
      return MediaResponse(response.statusCode);
    }
    if (response.contentLength > maxBytes) {
      await response.drain<void>();
      throw const HttpException('Media file too large');
    }
    final bytes = BytesBuilder(copy: false);
    await for (final chunk in response.timeout(const Duration(seconds: 30))) {
      bytes.add(chunk);
      if (bytes.length > maxBytes) {
        throw const HttpException('Media file too large');
      }
    }
    return MediaResponse(
      response.statusCode,
      bytes: bytes.takeBytes(),
      etag: response.headers.value(HttpHeaders.etagHeader),
    );
  }
}
