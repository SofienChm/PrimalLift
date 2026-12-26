import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/exercise_guide.dart';
import 'package:primallift/features/exercises/domain/exercise_repository.dart';

/// Reads the versioned exercise seed bundled with the app. Replaced or
/// complemented by Firestore content once the library sync exists.
class BundledExerciseRepository implements ExerciseRepository {
  BundledExerciseRepository(
    this._bundle, {
    this.assetPath = defaultAssetPath,
    this.guidesPath = defaultGuidesPath,
  });

  static const String defaultAssetPath = 'assets/exercises/exercises_v2.json';

  /// Guides live apart from the seed: long texts, reviewed separately.
  static const String defaultGuidesPath =
      'assets/exercises/exercise_guides_v1.json';

  final AssetBundle _bundle;
  final String assetPath;
  final String guidesPath;
  List<Exercise>? _cache;
  Map<String, ExerciseGuide>? _guides;

  @override
  Future<List<Exercise>> getAll() async {
    final cached = _cache;
    if (cached != null) return cached;
    final raw = await _bundle.loadString(assetPath);
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final items = (json['exercises'] as List<dynamic>)
        .map((e) => Exercise.fromJson(e as Map<String, dynamic>))
        .toList(growable: false);
    return _cache = items;
  }

  @override
  Future<Map<String, ExerciseGuide>> getGuides() async {
    final cached = _guides;
    if (cached != null) return cached;
    final raw = await _bundle.loadString(guidesPath);
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final guides = (json['guides'] as Map<String, dynamic>).map(
      (id, g) =>
          MapEntry(id, ExerciseGuide.fromJson(g as Map<String, dynamic>)),
    );
    return _guides = guides;
  }
}
