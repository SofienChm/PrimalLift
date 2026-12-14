import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/time/clock_provider.dart';

/// Day selected in the week calendar, at local midnight. Starts on today.
class SelectedDayNotifier extends Notifier<DateTime> {
  @override
  DateTime build() => _dateOnly(ref.watch(clockProvider)());

  void select(DateTime day) => state = _dateOnly(day);

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
}

final selectedDayProvider = NotifierProvider<SelectedDayNotifier, DateTime>(
  SelectedDayNotifier.new,
);
