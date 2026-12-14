/// A set as typed on the logging screen, before validation.
class SetEntry {
  const SetEntry({required this.weight, required this.reps});

  /// Parses user input; accepts `,` or `.` as the decimal separator.
  SetEntry.parse({required String weight, required String reps})
    : weight = double.tryParse(weight.trim().replaceAll(',', '.')),
      reps = int.tryParse(reps.trim());

  /// Weight in the user's display unit; null when empty (= bodyweight).
  final double? weight;

  /// Null when empty or not a whole number.
  final int? reps;

  /// A set is saved only when it has at least one repetition.
  bool get isValid => reps != null && reps! > 0 && (weight ?? 0) >= 0;
}
