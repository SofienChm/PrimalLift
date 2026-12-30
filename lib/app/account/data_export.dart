import 'dart:convert';

import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/features/explore/domain/active_program.dart';
import 'package:primallift/features/profile/domain/user_profile.dart';
import 'package:primallift/features/settings/domain/app_settings.dart';

/// Version of the export layout, raised when fields change meaning.
const exportFormatVersion = 1;

/// Everything a user created, as plain JSON (GDPR data portability).
/// Deleted sets, routines and programs are left out; the photo is on the
/// device, so only its presence is noted.
Map<String, Object?> buildDataExport({
  required DateTime exportedAt,
  required String userId,
  required String? email,
  required UserProfile profile,
  required AppSettings settings,
  required ActiveProgram? activeProgram,
  required List<WorkoutSet> sets,
  List<RoutineRow> routines = const [],
  List<CustomProgramRow> customPrograms = const [],
}) {
  final live = sets.where((s) => s.deletedAt == null).toList()
    ..sort(
      (a, b) => a.day != b.day
          ? a.day.compareTo(b.day)
          : a.exerciseId != b.exerciseId
          ? a.exerciseId.compareTo(b.exerciseId)
          : a.setIndex.compareTo(b.setIndex),
    );
  final liveRoutines = routines.where((r) => r.deletedAt == null).toList()
    ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  final livePrograms = customPrograms.where((p) => p.deletedAt == null).toList()
    ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  final profileJson = profile.toJson()..remove('photoFile');
  return {
    'app': 'PrimalLift',
    'formatVersion': exportFormatVersion,
    'exportedAt': exportedAt.toUtc().toIso8601String(),
    'account': {'userId': userId, 'email': email},
    'profile': {...profileJson, 'hasPhoto': profile.photoFile != null},
    'settings': settings.toJson(),
    'activeProgram': activeProgram?.toJson(),
    'units': {'weight': 'kg', 'length': 'cm'},
    'workoutSets': [
      for (final s in live)
        {
          'id': s.id,
          'day': s.day,
          'exerciseId': s.exerciseId,
          'setIndex': s.setIndex,
          'weightKg': s.weightKg,
          'reps': s.reps,
          'createdAt': s.createdAt.toUtc().toIso8601String(),
          'updatedAt': s.updatedAt.toUtc().toIso8601String(),
        },
    ],
    'routines': [
      for (final r in liveRoutines)
        {
          'id': r.id,
          'name': r.name,
          // Stored as JSON text; exported as real JSON.
          'exercises': jsonDecode(r.exercises),
          'createdAt': r.createdAt.toUtc().toIso8601String(),
          'updatedAt': r.updatedAt.toUtc().toIso8601String(),
        },
    ],
    'customPrograms': [
      for (final p in livePrograms)
        {
          'id': p.id,
          'name': p.name,
          'routineIds': jsonDecode(p.routineIds),
          'createdAt': p.createdAt.toUtc().toIso8601String(),
          'updatedAt': p.updatedAt.toUtc().toIso8601String(),
        },
    ],
  };
}
