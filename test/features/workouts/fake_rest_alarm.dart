import 'package:primallift/features/workouts/domain/rest_alarm.dart';

class FakeRestAlarm implements RestAlarm {
  FakeRestAlarm({this.fail = false});

  /// Makes every call throw, like a missing plugin or a refused permission.
  final bool fail;

  int permissionRequests = 0;
  int cancels = 0;
  DateTime? scheduledAt;
  RestAlarmText? scheduledText;

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    if (fail) throw StateError('no plugin');
    return true;
  }

  @override
  Future<void> schedule(DateTime at, RestAlarmText text) async {
    if (fail) throw StateError('no plugin');
    scheduledAt = at;
    scheduledText = text;
  }

  @override
  Future<void> cancel() async {
    cancels++;
    if (fail) throw StateError('no plugin');
    scheduledAt = null;
  }
}
