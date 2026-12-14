/// Equipment an exercise needs. An exercise with no equipment is done with
/// bodyweight only.
///
/// Declaration order is the display order of the home equipment picker.
enum Equipment {
  dumbbells,
  resistanceBands,
  kettlebell,
  pullUpBar,

  /// A weight bench, or a sturdy chair at home.
  bench,

  /// Machines, cables, barbells and cardio machines: never offered at home.
  gym;

  /// Equipment a user can own at home, offered in the picker.
  static List<Equipment> get homeOptions =>
      values.where((e) => e != gym).toList(growable: false);
}
