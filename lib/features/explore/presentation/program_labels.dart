import 'package:flutter/material.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/routines/presentation/target_label.dart';
import 'package:primallift/l10n/app_localizations.dart';

extension ProgramKindUi on ProgramKind {
  String title(AppLocalizations l10n) => switch (this) {
    ProgramKind.amateur => l10n.programAmateur,
    ProgramKind.fullBody => l10n.programFullBody,
    ProgramKind.upperLower => l10n.programUpperLower,
    ProgramKind.pushPullLegs => l10n.programPushPullLegs,
  };

  String tagline(AppLocalizations l10n) => switch (this) {
    ProgramKind.amateur => l10n.programAmateurTagline,
    ProgramKind.fullBody => l10n.programFullBodyTagline,
    ProgramKind.upperLower => l10n.programUpperLowerTagline,
    ProgramKind.pushPullLegs => l10n.programPushPullLegsTagline,
  };

  String description(AppLocalizations l10n) => switch (this) {
    ProgramKind.amateur => l10n.programAmateurDescription,
    ProgramKind.fullBody => l10n.programFullBodyDescription,
    ProgramKind.upperLower => l10n.programUpperLowerDescription,
    ProgramKind.pushPullLegs => l10n.programPushPullLegsDescription,
  };

  IconData get icon => switch (this) {
    ProgramKind.amateur => Icons.emoji_people_rounded,
    ProgramKind.fullBody => Icons.accessibility_new_rounded,
    ProgramKind.upperLower => Icons.swap_vert_rounded,
    ProgramKind.pushPullLegs => Icons.autorenew_rounded,
  };
}

extension ProgramDayKindUi on ProgramDayKind {
  String title(AppLocalizations l10n) => switch (this) {
    ProgramDayKind.amateurA => l10n.dayAmateurA,
    ProgramDayKind.amateurB => l10n.dayAmateurB,
    ProgramDayKind.fullBodyA => l10n.dayFullBodyA,
    ProgramDayKind.fullBodyB => l10n.dayFullBodyB,
    ProgramDayKind.upper => l10n.dayUpper,
    ProgramDayKind.lower => l10n.dayLower,
    ProgramDayKind.push => l10n.dayPush,
    ProgramDayKind.pull => l10n.dayPull,
    ProgramDayKind.legs => l10n.dayLegs,
  };

  /// A few letters that fit in a weekday cell.
  String shortTitle(AppLocalizations l10n) => switch (this) {
    ProgramDayKind.amateurA => l10n.dayShortAmateurA,
    ProgramDayKind.amateurB => l10n.dayShortAmateurB,
    ProgramDayKind.fullBodyA => l10n.dayShortFullBodyA,
    ProgramDayKind.fullBodyB => l10n.dayShortFullBodyB,
    ProgramDayKind.upper => l10n.dayShortUpper,
    ProgramDayKind.lower => l10n.dayShortLower,
    ProgramDayKind.push => l10n.dayShortPush,
    ProgramDayKind.pull => l10n.dayShortPull,
    ProgramDayKind.legs => l10n.dayShortLegs,
  };
}

extension ProgramLevelUi on ProgramLevel {
  String label(AppLocalizations l10n) => switch (this) {
    ProgramLevel.beginner => l10n.levelBeginner,
    ProgramLevel.intermediate => l10n.levelIntermediate,
  };
}

extension ProgramExerciseUi on ProgramExercise {
  /// Target such as "3 × 8–12 reps" or "3 × 30 s".
  /// Same wording as the user's routines.
  String target(AppLocalizations l10n) => targetLabel(l10n);
}
