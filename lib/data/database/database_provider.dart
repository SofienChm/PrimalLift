import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/data/database/app_database.dart';

/// App-wide database. Override with an in-memory database in tests.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
