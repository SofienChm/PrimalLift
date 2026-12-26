import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show FutureProviderFamily;
import 'package:primallift/data/media/media_providers.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';

/// Every file bundled in the app, read once.
final bundledAssetsProvider = FutureProvider<Set<String>>((ref) async {
  final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
  return manifest.listAssets().toSet();
});

/// Bundled exercise photos by exercise id.
final exercisePhotosProvider = FutureProvider<Map<String, String>>(
  (ref) async => indexExerciseMedia(
    await ref.watch(bundledAssetsProvider.future),
    folder: exercisePhotosFolder,
    extension: '.webp',
  ),
);

/// Bundled exercise videos by exercise id.
final exerciseBundledVideosProvider = FutureProvider<Map<String, String>>(
  (ref) async => indexExerciseMedia(
    await ref.watch(bundledAssetsProvider.future),
    folder: exerciseBundledVideosFolder,
    extension: '.mp4',
  ),
);

/// Video tutorial of an exercise (by id): the bundled one when the app ships
/// it, else the R2 copy once downloaded; null when there is none (or
/// offline before the first download).
final FutureProviderFamily<ExerciseVideo?, String> exerciseVideoProvider =
    FutureProvider.family<ExerciseVideo?, String>((ref, id) async {
      final bundled = (await ref.watch(
        exerciseBundledVideosProvider.future,
      ))[id];
      if (bundled != null) return (path: bundled, bundled: true);
      final file = await ref
          .watch(mediaCacheProvider)
          .get(mediaUri(exerciseVideoPath(id)));
      return file == null ? null : (path: file.path, bundled: false);
    });
