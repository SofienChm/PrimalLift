import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:primallift/data/media/media_cache.dart';

/// Public address of the exercise media bucket (Cloudflare R2), the same for
/// every flavor: it only holds exercise videos, never user data (photos are
/// bundled in the app).
/// r2.dev is rate-limited by Cloudflare: switch to the custom domain before
/// release (files already downloaded on phones stay valid).
const mediaBaseUrl = 'https://pub-05e702187af740299c6a723f3d5e03f8.r2.dev';

/// Address of a file of the media bucket, e.g. `exercises/images/x.webp`.
Uri mediaUri(String path) => Uri.parse('$mediaBaseUrl/$path');

/// Downloaded media, kept in the app's cache folder (the system may clear
/// it when storage runs low; files are then downloaded again).
final mediaCacheProvider = Provider<MediaCache>((ref) {
  final fetcher = HttpMediaFetcher();
  return MediaCache(
    directory: () async {
      final base = await getApplicationCacheDirectory();
      return Directory('${base.path}/media').create(recursive: true);
    },
    fetch: fetcher.call,
  );
});
