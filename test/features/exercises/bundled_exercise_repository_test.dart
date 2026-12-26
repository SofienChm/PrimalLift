import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/exercises/data/bundled_exercise_repository.dart';
import 'package:primallift/features/exercises/domain/equipment.dart';
import 'package:primallift/features/exercises/domain/exercise_filter.dart';
import 'package:primallift/features/exercises/domain/exercise_guide.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';

class _CountingBundle extends CachingAssetBundle {
  _CountingBundle(this.content);

  final String content;
  int loads = 0;

  @override
  Future<ByteData> load(String key) async {
    loads++;
    return ByteData.sublistView(Uint8List.fromList(utf8.encode(content)));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('parses the seed and reads the asset only once', () async {
    final bundle = _CountingBundle(
      jsonEncode({
        'version': 1,
        'exercises': [
          {
            'id': 'a',
            'name': {'en': 'A'},
            'primaryMuscle': 'chest',
          },
        ],
      }),
    );
    final repo = BundledExerciseRepository(bundle, assetPath: 'x.json');

    final first = await repo.getAll();
    final second = await repo.getAll();

    expect(first.single.id, 'a');
    expect(first.single.primaryMuscle, MuscleGroup.chest);
    expect(identical(first, second), isTrue);
    expect(bundle.loads, 1);
  });

  test(
    'bundled seed is valid: unique ids, en + fr names, all muscles',
    () async {
      final exercises = await BundledExerciseRepository(rootBundle).getAll();

      final ids = exercises.map((e) => e.id).toList();
      expect(ids.toSet(), hasLength(ids.length));
      for (final e in exercises) {
        expect(e.name['en'], isNotEmpty, reason: e.id);
        expect(e.name['fr'], isNotEmpty, reason: e.id);
      }
      expect(
        exercises.map((e) => e.primaryMuscle).toSet(),
        MuscleGroup.values.toSet(),
      );
    },
  );

  test('every exercise picture is a bundled asset', () async {
    final exercises = await BundledExerciseRepository(rootBundle).getAll();
    final withImage = exercises.where((e) => e.image != null).toList();

    expect(withImage, hasLength(9));
    for (final e in withImage) {
      // Throws when the file is missing or its folder is not in pubspec.yaml.
      expect(await rootBundle.load(e.image!), isNotNull, reason: e.id);
    }
  });

  test('every seed entry states its equipment explicitly', () async {
    // A missing list would read as "bodyweight" and leak gym exercises into
    // Home workout.
    final raw =
        jsonDecode(
              await rootBundle.loadString(
                BundledExerciseRepository.defaultAssetPath,
              ),
            )
            as Map<String, dynamic>;
    for (final e in raw['exercises'] as List<dynamic>) {
      final entry = e as Map<String, dynamic>;
      expect(
        entry['equipment'],
        isA<List<dynamic>>(),
        reason: entry['id'] as String?,
      );
    }
  });

  test('home workout has exercises for each equipment choice', () async {
    final exercises = await BundledExerciseRepository(rootBundle).getAll();
    final bodyweight = filterByEquipment(exercises, {});

    expect(bodyweight.map((e) => e.id), containsAll(['push-up', 'burpee']));
    expect(bodyweight.map((e) => e.id), isNot(contains('bench-press')));
    for (final item in Equipment.homeOptions) {
      expect(
        filterByEquipment(exercises, {item}).length,
        greaterThan(bodyweight.length),
        reason: item.name,
      );
    }
  });

  test('every bundled picture exists', () async {
    final exercises = await BundledExerciseRepository(rootBundle).getAll();
    for (final e in exercises.where((e) => e.image != null)) {
      // Throws when the file is missing or its folder is not in pubspec.yaml.
      expect(await rootBundle.load(e.image!), isNotNull, reason: e.id);
    }
  });

  test('every bundled photo and video is named after an exercise', () async {
    final ids = (await BundledExerciseRepository(
      rootBundle,
    ).getAll()).map((e) => e.id).toSet();
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final media = manifest.listAssets().where(
      (a) =>
          a.startsWith('assets/exercises/images/') ||
          a.startsWith('assets/exercises/videos/'),
    );

    expect(media, isNotEmpty);
    final seen = <String>{};
    for (final asset in media) {
      final name = asset.split('/').last;
      // A wrong name or format is never shown: catch it here.
      expect(name, matches(RegExp(r'\.(webp|mp4)$')), reason: asset);
      final id = name.substring(0, name.lastIndexOf('.'));
      expect(ids, contains(id), reason: asset);
      // Subfolders are free: the same file twice would show one at random.
      expect(
        seen.add('${asset.startsWith('assets/exercises/images/')}$name'),
        isTrue,
        reason: 'duplicate $asset',
      );
    }
  });

  test('ids are safe as media file names', () async {
    final exercises = await BundledExerciseRepository(rootBundle).getAll();
    for (final e in exercises) {
      expect(e.id, matches(RegExp(r'^[a-z0-9]+(-[a-z0-9]+)*$')), reason: e.id);
    }
  });

  test('parses guides and reads them only once', () async {
    final bundle = _CountingBundle(
      jsonEncode({
        'version': 1,
        'guides': {
          'a': {
            'secondaryMuscles': ['triceps'],
            'steps': {
              'en': ['Lie down.'],
              'fr': ['Allongez-vous.'],
            },
            'tips': {
              'en': ['Go slow.'],
            },
          },
        },
      }),
    );
    final repo = BundledExerciseRepository(bundle, guidesPath: 'g.json');

    final guides = await repo.getGuides();
    await repo.getGuides();

    final guide = guides['a']!;
    expect(guide.secondaryMuscles, [MuscleGroup.triceps]);
    expect(guide.localizedSteps('fr'), ['Allongez-vous.']);
    expect(guide.localizedTips('fr'), ['Go slow.'], reason: 'English fallback');
    expect(bundle.loads, 1);
  });

  test('bundled guides: one per exercise, complete in en and fr', () async {
    final repo = BundledExerciseRepository(rootBundle);
    final exercises = await repo.getAll();
    final guides = await repo.getGuides();

    expect(guides.keys.toSet(), exercises.map((e) => e.id).toSet());
    for (final e in exercises) {
      final g = guides[e.id]!;
      expect(
        g.secondaryMuscles,
        isNot(contains(e.primaryMuscle)),
        reason: e.id,
      );
      for (final lang in ['en', 'fr']) {
        expect(g.steps[lang]!.length, inInclusiveRange(3, 5), reason: e.id);
        expect(g.tips[lang]!.length, inInclusiveRange(2, 3), reason: e.id);
      }
      expect(g.steps['fr']!.length, g.steps['en']!.length, reason: e.id);
      expect(g.tips['fr']!.length, g.tips['en']!.length, reason: e.id);
    }
  });
}
