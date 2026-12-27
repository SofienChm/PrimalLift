import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/features/goal_widget/data/home_widget_gateway.dart';
import 'package:primallift/features/goal_widget/domain/goal_widget_content.dart';
import 'package:primallift/features/home/presentation/home_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Override with a fake in tests.
final goalWidgetGatewayProvider = Provider<GoalWidgetGateway>(
  (ref) => HomeWidgetGateway(),
);

/// Keeps the home-screen widget showing the weekly goal and streak while
/// [child] is shown: on every change and language change. Lives in the app
/// layer because it joins Home's goal with the widget feature.
///
/// Listens through the [ProviderContainer]: Riverpod pauses a widget's
/// listeners while its route is covered (e.g. by the set logger).
class GoalWidgetHost extends StatefulWidget {
  const GoalWidgetHost({required this.child, super.key});

  final Widget child;

  @override
  State<GoalWidgetHost> createState() => _GoalWidgetHostState();
}

class _GoalWidgetHostState extends State<GoalWidgetHost> {
  late final ProviderContainer _container;
  late final ProviderSubscription<Object?> _goal;
  Future<void> _queue = Future.value();
  Map<String, String>? _last;

  @override
  void initState() {
    super.initState();
    _container = ProviderScope.containerOf(context, listen: false);
    _goal = _container.listen(goalProgressProvider, (_, _) => _publish());
  }

  @override
  void dispose() {
    _goal.close();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _publish();
  }

  void _publish() {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final content = goalWidgetContent(
      progress: _container.read(goalProgressProvider),
      today: _container.read(todayProvider),
      texts: (
        title: l10n.weeklyGoalTitle,
        progress: l10n.widgetProgress,
        streak: (weeks) => '🔥 ${l10n.homeStreak(weeks)}',
      ),
    );
    final data = content.toData();
    if (mapEquals(data, _last)) return;
    _last = data;
    final gateway = _container.read(goalWidgetGatewayProvider);
    _queue = _queue.then((_) async {
      try {
        await gateway.publish(content);
      } on Object catch (error) {
        // The widget is a convenience: never break the app for it.
        if (kDebugMode) debugPrint('Home widget not updated: $error');
      }
    });
    unawaited(_queue);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
