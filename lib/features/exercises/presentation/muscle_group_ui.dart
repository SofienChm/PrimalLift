import 'package:primallift/features/exercises/domain/muscle_group.dart';
import 'package:primallift/l10n/app_localizations.dart';

const _iconDir = 'assets/filter-exercice';

extension MuscleGroupUi on MuscleGroup {
  /// SVG icon showing the muscle highlighted on a body.
  String get iconAsset => switch (this) {
    MuscleGroup.chest => '$_iconDir/ic_chip_chest_b.svg',
    MuscleGroup.back => '$_iconDir/ic_chip_back_b.svg',
    MuscleGroup.shoulders => '$_iconDir/ic_chip_shoulders_b.svg',
    MuscleGroup.biceps => '$_iconDir/chip_biceps_b.svg',
    MuscleGroup.triceps => '$_iconDir/chip_triceps_b.svg',
    MuscleGroup.abs => '$_iconDir/chip_abs_b.svg',
    MuscleGroup.quadriceps => '$_iconDir/chip_quadriceps_b.svg',
    MuscleGroup.hamstrings => '$_iconDir/chip_hamstrings_b.svg',
    MuscleGroup.glutes => '$_iconDir/ic_chip_hips_b.svg',
    MuscleGroup.calves => '$_iconDir/ic_chip_calves_b.svg',
    MuscleGroup.forearms => '$_iconDir/ic_chip_forearms_b.svg',
    MuscleGroup.neck => '$_iconDir/ic_chip_neck_b.svg',
    MuscleGroup.cardio => '$_iconDir/chip_cardio.svg',
  };

  String label(AppLocalizations l10n) => switch (this) {
    MuscleGroup.chest => l10n.muscleChest,
    MuscleGroup.back => l10n.muscleBack,
    MuscleGroup.shoulders => l10n.muscleShoulders,
    MuscleGroup.biceps => l10n.muscleBiceps,
    MuscleGroup.triceps => l10n.muscleTriceps,
    MuscleGroup.abs => l10n.muscleAbs,
    MuscleGroup.quadriceps => l10n.muscleQuadriceps,
    MuscleGroup.hamstrings => l10n.muscleHamstrings,
    MuscleGroup.glutes => l10n.muscleGlutes,
    MuscleGroup.calves => l10n.muscleCalves,
    MuscleGroup.forearms => l10n.muscleForearms,
    MuscleGroup.neck => l10n.muscleNeck,
    MuscleGroup.cardio => l10n.muscleCardio,
  };
}
