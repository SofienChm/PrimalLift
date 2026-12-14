import 'package:primallift/features/explore/domain/program.dart';

// ignore: one_member_abstracts, repository interfaces stay swappable per CLAUDE.md.
abstract interface class ProgramRepository {
  /// All programs, available offline, in display order.
  List<Program> getAll();
}
