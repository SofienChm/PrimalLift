import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/l10n/app_localizations.dart';

extension TargetLabel on ProgramExercise {
  /// Target such as "3 × 8–12 reps" or "3 × 30 s".
  String targetLabel(AppLocalizations l10n) => switch (unit) {
    TargetUnit.seconds => l10n.programTargetSeconds(sets, max),
    TargetUnit.reps when min == max => l10n.programTargetRepsFixed(sets, max),
    TargetUnit.reps => l10n.programTargetReps(sets, min, max),
  };
}
