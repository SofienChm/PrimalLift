import 'package:primallift/features/routines/domain/custom_program.dart';

/// A custom program being created or edited. Immutable: every edit returns a
/// new draft, so the editor screen only holds the latest one.
class CustomProgramDraft {
  const CustomProgramDraft({
    this.id,
    this.name = '',
    this.routineIds = const [],
  });

  /// Starts editing [program], keeping only the routines in [liveIds] (a
  /// routine deleted since is dropped from the program on the next save).
  CustomProgramDraft.of(CustomProgram program, Set<String> liveIds)
    : id = program.id,
      name = program.name,
      routineIds = [
        for (final id in program.routineIds)
          if (liveIds.contains(id)) id,
      ];

  /// Id of the program edited; null for a new one.
  final String? id;
  final String name;
  final List<String> routineIds;

  /// Longest name kept, in UTF-16 units (the cloud rules check it too).
  static const maxNameLength = 40;

  /// Most routines in one program (the cloud rules check it too).
  static const maxRoutines = 10;

  bool get isNew => id == null;

  /// The name as saved: trimmed.
  String get cleanName => name.trim();

  bool get canSave => cleanName.isNotEmpty && routineIds.isNotEmpty;

  bool get isFull => routineIds.length >= maxRoutines;

  CustomProgramDraft rename(String value) => _copy(
    name: value.length > maxNameLength
        ? value.substring(0, maxNameLength)
        : value,
  );

  /// Appends [ids], skipping ones already in the program and any beyond
  /// [maxRoutines].
  CustomProgramDraft addAll(Iterable<String> ids) {
    final next = [...routineIds];
    final present = routineIds.toSet();
    for (final id in ids) {
      if (next.length >= maxRoutines) break;
      if (present.add(id)) next.add(id);
    }
    return _copy(routineIds: next);
  }

  CustomProgramDraft removeAt(int index) =>
      _copy(routineIds: [...routineIds]..removeAt(index));

  /// Moves a routine, with `ReorderableListView`'s indexes: [newIndex] is
  /// counted before the item is taken out of the list.
  CustomProgramDraft reorder(int oldIndex, int newIndex) {
    final to = newIndex > oldIndex ? newIndex - 1 : newIndex;
    final next = [...routineIds];
    next.insert(to, next.removeAt(oldIndex));
    return _copy(routineIds: next);
  }

  CustomProgramDraft _copy({String? name, List<String>? routineIds}) =>
      CustomProgramDraft(
        id: id,
        name: name ?? this.name,
        routineIds: routineIds ?? this.routineIds,
      );
}
