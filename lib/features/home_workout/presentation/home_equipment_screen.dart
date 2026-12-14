import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/features/home_workout/presentation/home_workout_providers.dart';
import 'package:primallift/features/home_workout/presentation/widgets/equipment_picker.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Changes the equipment saved for Home workout, then goes back.
class HomeEquipmentScreen extends ConsumerWidget {
  const HomeEquipmentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.equipmentEditTitle)),
      body: EquipmentPicker(
        initial: ref.watch(homeEquipmentProvider),
        onSave: (choice) async {
          await ref.read(settingsProvider.notifier).setHomeEquipment(choice);
          if (context.mounted) context.pop();
        },
      ),
    );
  }
}
