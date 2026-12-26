import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/media/media_cache.dart';
import 'package:primallift/data/media/media_providers.dart';
import 'package:primallift/features/exercises/presentation/exercise_media_providers.dart';

void main() {
  late Directory dir;
  late List<String> fetched;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('video_provider_test');
    fetched = [];
  });
  tearDown(() => dir.deleteSync(recursive: true));

  ProviderContainer container({
    required Set<String> bundled,
    Set<String> onR2 = const {},
  }) {
    final c = ProviderContainer(
      overrides: [
        bundledAssetsProvider.overrideWith((ref) async => bundled),
        mediaCacheProvider.overrideWithValue(
          MediaCache(
            directory: () async => dir,
            fetch: (uri, {etag}) async {
              fetched.add(uri.path);
              return onR2.contains(uri.path)
                  ? const MediaResponse(200, bytes: [1], etag: '"v1"')
                  : const MediaResponse(404);
            },
          ),
        ),
      ],
    );
    addTearDown(c.dispose);
    return c;
  }

  test('a video bundled in the app is used, without downloading', () async {
    const asset = 'assets/exercises/videos/quadriceps/squat.mp4';
    final c = container(
      bundled: {asset},
      onR2: {'/exercises/videos/squat.mp4'},
    );

    final video = await c.read(exerciseVideoProvider('squat').future);

    expect(video, (path: asset, bundled: true));
    expect(fetched, isEmpty);
  });

  test('otherwise the R2 copy is downloaded', () async {
    final c = container(bundled: {}, onR2: {'/exercises/videos/squat.mp4'});

    final video = await c.read(exerciseVideoProvider('squat').future);

    expect(video!.bundled, isFalse);
    expect(File(video.path).existsSync(), isTrue);
  });

  test('no video anywhere: null', () async {
    final c = container(bundled: {});

    expect(await c.read(exerciseVideoProvider('squat').future), isNull);
  });
}
