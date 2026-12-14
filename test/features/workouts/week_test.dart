import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/workouts/domain/week.dart';

void main() {
  group('weekDaysOf', () {
    test('Monday-first week around a Wednesday', () {
      final days = weekDaysOf(DateTime(2026, 12, 9, 15, 30));

      expect(days, hasLength(7));
      expect(days.first, DateTime(2026, 12, 7));
      expect(days.last, DateTime(2026, 12, 13));
      expect(days.every((d) => d.hour == 0 && d.minute == 0), isTrue);
    });

    test('Sunday-first week starts on the previous Sunday', () {
      final days = weekDaysOf(
        DateTime(2026, 12, 9),
        firstWeekday: DateTime.sunday,
      );

      expect(days.first, DateTime(2026, 12, 6));
      expect(days.last, DateTime(2026, 12, 12));
    });

    test('date on the first weekday starts the week', () {
      expect(weekDaysOf(DateTime(2026, 12, 7)).first, DateTime(2026, 12, 7));
    });

    test('spans month and year boundaries', () {
      final days = weekDaysOf(DateTime(2027, 1, 2));

      expect(days.first, DateTime(2026, 12, 28));
      expect(days.last, DateTime(2027, 1, 3));
    });

    test('consecutive days across a DST change', () {
      final days = weekDaysOf(DateTime(2026, 3, 29));

      for (var i = 1; i < days.length; i++) {
        expect(days[i].day, isNot(days[i - 1].day));
        expect(days[i].hour, 0);
      }
    });
  });

  test('isSameDay ignores time of day', () {
    expect(
      isSameDay(DateTime(2026, 12, 9, 1), DateTime(2026, 12, 9, 23)),
      isTrue,
    );
    expect(isSameDay(DateTime(2026, 12, 9), DateTime(2026, 12, 10)), isFalse);
  });
}
