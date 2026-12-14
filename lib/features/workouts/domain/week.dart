/// The 7 days of the week containing [date], at midnight.
///
/// [firstWeekday] uses [DateTime] numbering (1 = Monday, 7 = Sunday), so the
/// week can follow the user's locale.
List<DateTime> weekDaysOf(DateTime date, {int firstWeekday = DateTime.monday}) {
  final day = DateTime(date.year, date.month, date.day);
  final offset = (day.weekday - firstWeekday) % 7;
  // Build each day from calendar fields, not by adding Durations, so DST
  // changes never shift a day.
  return List.generate(
    7,
    (i) => DateTime(day.year, day.month, day.day - offset + i),
    growable: false,
  );
}

/// Whether [a] and [b] fall on the same calendar day.
bool isSameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
