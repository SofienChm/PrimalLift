import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/exercise_repository.dart';

/// Reads the versioned exercise seed bundled with the app. Replaced or
/// complemented by Firestore content once the library sync exists.
class BundledExerciseRepository implements ExerciseRepository {
  BundledExerciseRepository(this._bundle, {this.assetPath = defaultAssetPath});

  static const String defaultAssetPath = 'assets/exercises/exercises_v2.json';

  final AssetBundle _bundle;
  final String assetPath;
  List<Exercise>? _cache;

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
}
