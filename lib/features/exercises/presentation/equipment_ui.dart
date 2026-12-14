import 'package:primallift/features/exercises/domain/equipment.dart';
import 'package:primallift/l10n/app_localizations.dart';

extension EquipmentUi on Equipment {
  String label(AppLocalizations l10n) => switch (this) {
    Equipment.dumbbells => l10n.equipmentDumbbells,
    Equipment.resistanceBands => l10n.equipmentResistanceBands,
    Equipment.kettlebell => l10n.equipmentKettlebell,
    Equipment.pullUpBar => l10n.equipmentPullUpBar,
    Equipment.bench => l10n.equipmentBench,
    Equipment.gym => l10n.equipmentGym,
  };
}
