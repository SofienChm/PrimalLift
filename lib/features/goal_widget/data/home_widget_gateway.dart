import 'dart:io';

import 'package:home_widget/home_widget.dart';
import 'package:primallift/features/goal_widget/domain/goal_widget_content.dart';

/// [GoalWidgetGateway] over `home_widget`. Names must match the native
/// widgets: Android `GoalWidgetProvider`, iOS kind `PrimalLiftGoalWidget`
/// in the App Group below.
class HomeWidgetGateway implements GoalWidgetGateway {
  static const appGroupId = 'group.com.primallift.app';
  static const _android = 'com.primallift.app.GoalWidgetProvider';
  static const _iOS = 'PrimalLiftGoalWidget';

  Future<void>? _ready;

  bool get _supported => Platform.isAndroid || Platform.isIOS;

  Future<void> _setUp() async {
    if (Platform.isIOS) await HomeWidget.setAppGroupId(appGroupId);
  }

  @override
  Future<void> publish(GoalWidgetContent content) => _write(content.toData());

  @override
  Future<void> clear() =>
      _write({for (final key in GoalWidgetContent.keys) key: null});

  Future<void> _write(Map<String, String?> data) async {
    if (!_supported) return;
    await (_ready ??= _setUp());
    for (final entry in data.entries) {
      await HomeWidget.saveWidgetData<String>(entry.key, entry.value);
    }
    await HomeWidget.updateWidget(
      qualifiedAndroidName: _android,
      iOSName: _iOS,
    );
  }
}
