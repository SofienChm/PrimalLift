import 'package:primallift/features/profile/domain/user_profile.dart';
import 'package:primallift/l10n/app_localizations.dart';

extension FitnessGoalLabel on FitnessGoal {
  String label(AppLocalizations l10n) => switch (this) {
    FitnessGoal.buildMuscle => l10n.goalBuildMuscle,
    FitnessGoal.loseFat => l10n.goalLoseFat,
    FitnessGoal.getStronger => l10n.goalGetStronger,
    FitnessGoal.stayActive => l10n.goalStayActive,
  };
}

extension GenderLabel on Gender {
  String label(AppLocalizations l10n) => switch (this) {
    Gender.male => l10n.genderMale,
    Gender.female => l10n.genderFemale,
    Gender.other => l10n.genderOther,
    Gender.preferNotToSay => l10n.genderPreferNotToSay,
  };
}
