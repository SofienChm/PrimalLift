import 'package:primallift/features/notifications/domain/reminder_scheduler.dart';

/// Records what would be scheduled.
class FakeReminderScheduler implements ReminderScheduler {
  FakeReminderScheduler({this.grant = true});

  /// Answer to the permission request.
  bool grant;
  int permissionRequests = 0;
  int cancelCalls = 0;

  /// Arguments of each [replaceAll] call.
  final calls = <({List<DateTime> times, ReminderText text})>[];

  List<DateTime> get scheduled => calls.isEmpty ? const [] : calls.last.times;

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    return grant;
  }

  @override
  Future<void> replaceAll(List<DateTime> times, ReminderText text) async =>
      calls.add((times: times, text: text));

  @override
  Future<void> cancelAll() async {
    cancelCalls++;
    calls.add((times: const [], text: (title: '', body: '', channelName: '')));
  }
}
