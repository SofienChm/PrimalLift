import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/settings/domain/app_settings.dart';
import 'package:primallift/features/settings/domain/settings_repository.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/domain/rest_alarm.dart';
import 'package:primallift/features/workouts/presentation/rest_timer_controller.dart';

import 'fake_rest_alarm.dart';

class _Settings implements SettingsRepository {
  _Settings(this.settings);

  AppSettings settings;

  @override
  AppSettings load() => settings;

  @override
  Future<void> save(AppSettings s) async => settings = s;
}

const RestAlarmText _text = (
  title: 'Rest over',
  body: 'Next set',
  channelName: 'Rest timer',
);

final _t0 = DateTime.utc(2026, 12, 9, 10);

void main() {
  late DateTime now;
  late FakeRestAlarm alarm;
  late ProviderContainer container;

  void setUpContainer({int restSeconds = 60, bool failing = false}) {
    now = _t0;
    alarm = FakeRestAlarm(fail: failing);
    container = ProviderContainer(
      overrides: [
        clockProvider.overrideWithValue(() => now),
        restAlarmProvider.overrideWithValue(alarm),
        settingsRepositoryProvider.overrideWithValue(
          _Settings(AppSettings(restSeconds: restSeconds)),
        ),
      ],
    );
    addTearDown(container.dispose);
    // Keeps the auto-disposed timer alive, like the logger screen does.
    container.listen(restTimerProvider, (_, _) {});
  }

  RestTimerController notifier() => container.read(restTimerProvider.notifier);

  test('idle until started; starts with the default rest from settings', () {
    setUpContainer(restSeconds: 75);
    expect(container.read(restTimerProvider), isNull);

    notifier().start();

    final timer = container.read(restTimerProvider)!;
    expect(timer.endsAt, _t0.add(const Duration(seconds: 75)));
  });

  test('starting again restarts the countdown', () {
    setUpContainer();
    notifier().start();
    now = _t0.add(const Duration(seconds: 40));
    notifier().start();

    expect(
      container.read(restTimerProvider)!.endsAt,
      now.add(const Duration(seconds: 60)),
    );
  });

  test('adjust and skip', () {
    setUpContainer();
    notifier()
      ..start()
      ..adjust(const Duration(seconds: 15));
    expect(
      container.read(restTimerProvider)!.endsAt,
      _t0.add(const Duration(seconds: 75)),
    );

    notifier().skip();
    expect(container.read(restTimerProvider), isNull);
    expect(alarm.cancels, 1);
  });

  test(
    'background schedules the alert at the end; foreground cancels',
    () async {
      setUpContainer();
      notifier().start();

      await notifier().onBackground(_text);
      expect(alarm.scheduledAt, _t0.add(const Duration(seconds: 60)));
      expect(alarm.scheduledText, _text);

      await notifier().onForeground();
      expect(alarm.scheduledAt, isNull);
    },
  );

  test('no alert when idle or when the rest is already over', () async {
    setUpContainer();
    await notifier().onBackground(_text);
    expect(alarm.scheduledAt, isNull);

    notifier().start();
    now = _t0.add(const Duration(seconds: 61));
    await notifier().onBackground(_text);
    expect(alarm.scheduledAt, isNull);
  });

  test('leaving the logger cancels the alert', () {
    setUpContainer();
    notifier().start();
    container.dispose();
    expect(alarm.cancels, 1);
  });

  test('alert failures never break the timer', () async {
    setUpContainer(failing: true);
    notifier().start();

    await notifier().onBackground(_text);
    await notifier().onForeground();
    notifier().skip();

    expect(container.read(restTimerProvider), isNull);
  });
}
