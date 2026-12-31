// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'PrimalLift';

  @override
  String get welcomeTitle => 'Train stronger.\nTrack smarter.';

  @override
  String get welcomeSubtitle =>
      'Log your workouts, follow your progress and hit new records.';

  @override
  String get getStarted => 'Get started';

  @override
  String get continueAsGuest => 'Continue as guest';

  @override
  String get signIn => 'Sign in';

  @override
  String get createAccount => 'Create account';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get passwordResetSent => 'Password reset email sent.';

  @override
  String get haveAccountSignIn => 'Already have an account? Sign in';

  @override
  String get noAccountSignUp => 'No account yet? Create one';

  @override
  String get navHome => 'Home';

  @override
  String get navExplore => 'Explore';

  @override
  String get navWorkout => 'Workout';

  @override
  String get navLibrary => 'Library';

  @override
  String get navYou => 'You';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get signOut => 'Sign out';

  @override
  String get save => 'Save';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get profileSaved => 'Profile saved.';

  @override
  String get guestLabel => 'Guest';

  @override
  String get athleteFallback => 'Athlete';

  @override
  String get guestCardTitle => 'Back up your progress';

  @override
  String get fieldName => 'Name';

  @override
  String get fieldGender => 'Gender';

  @override
  String get fieldBirthDate => 'Date of birth';

  @override
  String get fieldHeight => 'Height';

  @override
  String get fieldWeight => 'Weight';

  @override
  String get fieldAge => 'Age';

  @override
  String get fieldGoal => 'Your goal';

  @override
  String get errorHeight => 'Enter a height between 50 and 260 cm.';

  @override
  String get errorWeight => 'Enter a valid weight.';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get genderOther => 'Other';

  @override
  String get genderPreferNotToSay => 'Prefer not to say';

  @override
  String get goalBuildMuscle => 'Build muscle';

  @override
  String get goalLoseFat => 'Lose fat';

  @override
  String get goalGetStronger => 'Get stronger';

  @override
  String get goalStayActive => 'Stay active';

  @override
  String get sectionPreferences => 'Preferences';

  @override
  String get sectionPrivacy => 'Privacy';

  @override
  String get sectionAccount => 'Account';

  @override
  String get unitsTitle => 'Weight unit';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSystem => 'System default';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get appearanceTitle => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';

  @override
  String get analyticsTitle => 'Usage analytics';

  @override
  String get analyticsSubtitle =>
      'Share anonymous usage data to help us improve.';

  @override
  String get crashTitle => 'Crash reports';

  @override
  String get crashSubtitle =>
      'Send anonymous crash reports so we can fix bugs.';

  @override
  String get guestSession => 'Guest session';

  @override
  String get guestBanner =>
      'Your data is saved on this device only. Create an account to back it up and sync it.';

  @override
  String get errorInvalidEmail => 'Enter a valid email address.';

  @override
  String get errorWrongCredentials => 'Wrong email or password.';

  @override
  String get errorEmailInUse =>
      'This email is already used by another account.';

  @override
  String get errorWeakPassword => 'Password must be at least 6 characters.';

  @override
  String get errorNetwork =>
      'No connection. Check your internet and try again.';

  @override
  String get errorTooManyRequests => 'Too many attempts. Try again later.';

  @override
  String get errorUnknown => 'Something went wrong. Please try again.';

  @override
  String get muscleChest => 'Chest';

  @override
  String get muscleBack => 'Back';

  @override
  String get muscleShoulders => 'Shoulders';

  @override
  String get muscleBiceps => 'Biceps';

  @override
  String get muscleTriceps => 'Triceps';

  @override
  String get muscleAbs => 'Abs';

  @override
  String get muscleQuadriceps => 'Quadriceps';

  @override
  String get muscleHamstrings => 'Hamstrings';

  @override
  String get muscleGlutes => 'Glutes';

  @override
  String get muscleCalves => 'Calves';

  @override
  String get muscleForearms => 'Forearms';

  @override
  String get muscleNeck => 'Neck';

  @override
  String get muscleCardio => 'Cardio';

  @override
  String get exercisesEmpty => 'No exercises for this muscle yet.';

  @override
  String get exercisesLoadError =>
      'Couldn\'t load exercises. Please try again.';

  @override
  String get logTitle => 'Log sets';

  @override
  String get logSet => 'Set';

  @override
  String get logReps => 'Reps';

  @override
  String get logAddSet => 'Add set';

  @override
  String logRemoveSet(int index) {
    return 'Remove set $index';
  }

  @override
  String get logSave => 'Save';

  @override
  String get logSaved => 'Workout saved';

  @override
  String get logSaveError => 'Couldn\'t save. Please try again.';

  @override
  String logLastTime(String date) {
    return 'Last time · $date';
  }

  @override
  String get logFirstTime =>
      'First time on this exercise. Enter the weight and reps of each set.';

  @override
  String get logBodyweightHint => 'Leave the weight empty for bodyweight.';

  @override
  String logSetSummary(String weight, String unit, int reps) {
    return '$weight $unit × $reps';
  }

  @override
  String get logFutureDay => 'You can\'t log a workout on a future day.';

  @override
  String get logDiscardTitle => 'Discard changes?';

  @override
  String get logDiscardBody => 'Your sets on this screen are not saved yet.';

  @override
  String get logDiscard => 'Discard';

  @override
  String get logKeepEditing => 'Keep editing';

  @override
  String get dayLogToday => 'Today\'s workout';

  @override
  String dayLogTitle(String date) {
    return 'Workout · $date';
  }

  @override
  String get dayLogEmpty =>
      'Nothing logged on this day. Pick an exercise below to start.';

  @override
  String dayLogSummary(int count, String best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sets',
      one: '1 set',
    );
    return '$_temp0 · best $best';
  }

  @override
  String get pickDate => 'Pick a date';

  @override
  String get exploreSubtitle => 'Pick a plan and follow it week after week.';

  @override
  String get programFullBody => 'Full Body';

  @override
  String get programUpperLower => 'Upper / Lower';

  @override
  String get programPushPullLegs => 'Push Pull Legs';

  @override
  String get programFullBodyTagline => 'Your whole body, three times a week';

  @override
  String get programUpperLowerTagline =>
      'Upper and lower body on separate days';

  @override
  String get programPushPullLegsTagline =>
      'Push, pull and legs, each twice a week';

  @override
  String get programFullBodyDescription =>
      'Every session works your legs, chest, back and shoulders. Two sessions, A and B, alternate with a rest day in between. A simple way to start if you are new to the gym.';

  @override
  String get programUpperLowerDescription =>
      'Two upper body and two lower body sessions a week. Each muscle group is trained twice a week, with shorter sessions than full body.';

  @override
  String get programPushPullLegsDescription =>
      'Push days train chest, shoulders and triceps. Pull days train back and biceps. Leg days train the lower body. Six sessions a week, for when training is already a habit.';

  @override
  String get dayFullBodyA => 'Full Body A';

  @override
  String get dayFullBodyB => 'Full Body B';

  @override
  String get dayUpper => 'Upper body';

  @override
  String get dayLower => 'Lower body';

  @override
  String get dayPush => 'Push';

  @override
  String get dayPull => 'Pull';

  @override
  String get dayLegs => 'Legs';

  @override
  String get dayShortFullBodyA => 'A';

  @override
  String get dayShortFullBodyB => 'B';

  @override
  String get dayShortUpper => 'Up';

  @override
  String get dayShortLower => 'Low';

  @override
  String get dayShortPush => 'Push';

  @override
  String get dayShortPull => 'Pull';

  @override
  String get dayShortLegs => 'Legs';

  @override
  String get levelBeginner => 'Beginner';

  @override
  String get levelIntermediate => 'Intermediate';

  @override
  String programDaysPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days / week',
      one: '1 day / week',
    );
    return '$_temp0';
  }

  @override
  String programExerciseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercises',
      one: '1 exercise',
    );
    return '$_temp0';
  }

  @override
  String get programWeekTitle => 'Your week';

  @override
  String get programSessionsTitle => 'Sessions';

  @override
  String get programRestDay => 'Rest';

  @override
  String programTargetReps(int sets, int min, int max) {
    return '$sets × $min–$max reps';
  }

  @override
  String programTargetRepsFixed(int sets, int reps) {
    return '$sets × $reps reps';
  }

  @override
  String programTargetSeconds(int sets, int seconds) {
    return '$sets × $seconds s';
  }

  @override
  String get programTapToLog => 'Tap an exercise to log today\'s sets.';

  @override
  String get programNotFound => 'This program doesn\'t exist.';

  @override
  String programOpen(String name) {
    return 'Open $name';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get programStart => 'Start this program';

  @override
  String get programStop => 'Stop this program';

  @override
  String get programActive => 'Current program';

  @override
  String get programStarted => 'Program started. Today\'s session is on Home.';

  @override
  String programSince(String date) {
    return 'Since $date';
  }

  @override
  String get programSwitchTitle => 'Switch program?';

  @override
  String programSwitchBody(String name) {
    return 'You\'re following $name. Starting this one replaces it. Your logged workouts are kept.';
  }

  @override
  String get programSwitch => 'Switch';

  @override
  String get programStopTitle => 'Stop this program?';

  @override
  String get programStopBody =>
      'Home won\'t show a planned session anymore. Your logged workouts are kept.';

  @override
  String homeGreeting(String name) {
    return 'Hi, $name';
  }

  @override
  String get homeToday => 'Today';

  @override
  String homeSessionProgress(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get homeSessionComplete => 'Session complete. Nice work!';

  @override
  String get homeRestDay => 'Rest day';

  @override
  String get homeRestBody => 'No session planned today.';

  @override
  String homeNextSession(String session, String day) {
    return 'Next: $session · $day';
  }

  @override
  String get homeNoProgramTitle => 'Follow a program';

  @override
  String get homeNoProgramBody =>
      'Pick a plan and each day\'s session will show up here.';

  @override
  String get homeBrowsePrograms => 'Browse programs';

  @override
  String get homeWeekTitle => 'This week';

  @override
  String get homeStatWorkouts => 'Workouts';

  @override
  String get homeStatSets => 'Sets';

  @override
  String get homeStatVolume => 'Volume';

  @override
  String homeDayDone(String day) {
    return '$day: done';
  }

  @override
  String homeDayPlanned(String day) {
    return '$day: planned';
  }

  @override
  String homeDayEmpty(String day) {
    return '$day: nothing';
  }

  @override
  String logSetDone(int index) {
    return 'Set $index done';
  }

  @override
  String get restTitle => 'Rest timer';

  @override
  String get restLabel => 'Rest';

  @override
  String get restOver => 'Rest over';

  @override
  String get restSkip => 'Skip';

  @override
  String get restClose => 'Close';

  @override
  String get restLess => 'Remove 15 seconds';

  @override
  String get restMore => 'Add 15 seconds';

  @override
  String restNotifBody(String exercise) {
    return 'Time for your next set of $exercise.';
  }

  @override
  String get restAlertsTitle => 'Get notified when your rest is over?';

  @override
  String get restAlertsBody =>
      'If you leave the app during a rest, PrimalLift can send you a notification when it\'s time for your next set. You can change this later in your phone settings.';

  @override
  String get restAlertsAllow => 'Allow';

  @override
  String get restAlertsNotNow => 'Not now';

  @override
  String get restSettingSubtitle => 'Default rest between sets';

  @override
  String get prBadge => 'PR';

  @override
  String get prLabel => 'Personal record';

  @override
  String get logSavedPr => 'Saved. New personal record! 🏆';

  @override
  String get summaryTitle => 'Workout summary';

  @override
  String get summaryButton => 'Summary';

  @override
  String get summaryExercises => 'Exercises';

  @override
  String get summarySets => 'Sets';

  @override
  String get summaryReps => 'Reps';

  @override
  String get summaryVolume => 'Volume';

  @override
  String get summaryRecords => 'Personal records';

  @override
  String get summaryExercisesTitle => 'Exercises';

  @override
  String get summaryPrWeight => 'Heaviest weight';

  @override
  String get summaryPrReps => 'Most reps';

  @override
  String summaryPrWas(String set) {
    return 'Before: $set';
  }

  @override
  String get summaryTrendFirst => 'First time';

  @override
  String get summaryTrendSame => 'Same as last time';

  @override
  String summaryTrendUp(int percent) {
    return '+$percent% vs last time';
  }

  @override
  String summaryTrendDown(int percent) {
    return '−$percent% vs last time';
  }

  @override
  String get summaryTrendUpNoPercent => 'Up vs last time';

  @override
  String summaryLineVolume(int count, String volume, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sets',
      one: '1 set',
    );
    return '$_temp0 · $volume $unit';
  }

  @override
  String summaryLineReps(int count, int reps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sets',
      one: '1 set',
    );
    return '$_temp0 · $reps reps';
  }

  @override
  String get summaryEmpty => 'Nothing logged on this day.';

  @override
  String get summaryDone => 'Done';

  @override
  String get progressTitle => 'Progress';

  @override
  String get progressMetricBestWeight => 'Best weight';

  @override
  String get progressMetricVolume => 'Volume';

  @override
  String get progressMetricBestReps => 'Most reps';

  @override
  String get progressMetricTotalReps => 'Total reps';

  @override
  String get progressRange1m => '1 month';

  @override
  String get progressRange3m => '3 months';

  @override
  String get progressRangeAll => 'All';

  @override
  String get progressEmpty =>
      'Log this exercise on at least two days to see your progress.';

  @override
  String get progressRangeEmpty =>
      'Not enough sessions in this period. Try a longer one.';

  @override
  String progressChange(String change, String date) {
    return '$change since $date';
  }

  @override
  String progressRepsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reps',
      one: '1 rep',
    );
    return '$_temp0';
  }

  @override
  String progressChartLabel(String metric, String first, String last) {
    return '$metric chart, from $first to $last';
  }

  @override
  String overloadAddWeight(int reps, String weight) {
    return 'You hit $reps reps on every set last time. Try $weight today.';
  }

  @override
  String overloadMoreReps(String weight) {
    return 'Aim for one more rep per set at $weight.';
  }

  @override
  String get overloadMoreRepsBodyweight =>
      'Aim for one more rep per set than last time.';

  @override
  String get homeWorkoutTitle => 'Home workout';

  @override
  String get equipmentPickerTitle => 'What do you have at home?';

  @override
  String get equipmentPickerBody =>
      'Pick everything you own. We\'ll show the exercises you can do with it.';

  @override
  String get equipmentNone => 'No equipment';

  @override
  String get equipmentDumbbells => 'Dumbbells';

  @override
  String get equipmentResistanceBands => 'Resistance bands';

  @override
  String get equipmentKettlebell => 'Kettlebell';

  @override
  String get equipmentPullUpBar => 'Pull-up bar';

  @override
  String get equipmentBench => 'Bench or chair';

  @override
  String get equipmentGym => 'Gym machines';

  @override
  String get equipmentSave => 'Show my exercises';

  @override
  String get equipmentEditTitle => 'Your equipment';

  @override
  String get equipmentChange => 'Change';

  @override
  String get homeWorkoutEmpty =>
      'No exercises for this muscle with your equipment.';

  @override
  String get exerciseVideoPlay => 'Play the video tutorial';

  @override
  String get exerciseVideoPause => 'Pause the video';

  @override
  String get exerciseVideoError => 'Couldn\'t play the video.';

  @override
  String get profilePhotoChange => 'Change profile photo';

  @override
  String get profilePhotoTake => 'Take photo';

  @override
  String get profilePhotoGallery => 'Choose from gallery';

  @override
  String get profilePhotoRemove => 'Remove photo';

  @override
  String get profilePhotoError =>
      'Couldn\'t get the photo. Check that PrimalLift may use the camera and photos in your phone settings.';

  @override
  String get exportDataTitle => 'Export my data';

  @override
  String get exportDataSubtitle => 'Get a copy of everything you logged';

  @override
  String get exportDataError => 'Couldn\'t export your data. Please try again.';

  @override
  String get privacyPolicyTitle => 'Privacy policy';

  @override
  String get termsTitle => 'Terms of use';

  @override
  String get linkOpenError => 'Couldn\'t open the page.';

  @override
  String get deleteAccountTitle => 'Delete account';

  @override
  String get deleteAccountBody =>
      'This permanently deletes your account and everything in it: workouts, profile and settings, on this phone and in the cloud. It can\'t be undone.';

  @override
  String get deleteAccountGuestBody =>
      'This permanently deletes everything you logged on this phone: workouts, profile and settings. It can\'t be undone.';

  @override
  String get deleteAccountExportHint =>
      'Want a copy first? Use Export my data.';

  @override
  String get deleteAccountPassword => 'Your password';

  @override
  String get deleteAccountConfirm => 'Delete';

  @override
  String get errorRecentLogin => 'Please enter your password again.';

  @override
  String get librarySearchHint => 'Search exercises';

  @override
  String get librarySearchClear => 'Clear search';

  @override
  String get librarySearchEmpty => 'No exercise matches your search.';

  @override
  String get exerciseMuscles => 'Muscles worked';

  @override
  String get exerciseEquipment => 'Equipment';

  @override
  String get exerciseBodyweight => 'Bodyweight';

  @override
  String get exerciseSteps => 'How to do it';

  @override
  String get exerciseTips => 'Tips';

  @override
  String get exerciseNoGuide =>
      'Instructions for this exercise are coming soon.';

  @override
  String get exerciseLogThis => 'Log this exercise';

  @override
  String get routinesTitle => 'My routines';

  @override
  String get routinesNew => 'New';

  @override
  String get routinesEmptyTitle => 'Build your own workout';

  @override
  String get routinesEmptyBody =>
      'Pick your exercises, set the sets and reps, and use it whenever you train.';

  @override
  String get routinesCreate => 'Create a routine';

  @override
  String get routineNotFound => 'This routine doesn\'t exist anymore.';

  @override
  String get routineTapToLog => 'Tap an exercise to log today\'s sets.';

  @override
  String get routineEdit => 'Edit';

  @override
  String get routineMore => 'More options';

  @override
  String get routineDelete => 'Delete routine';

  @override
  String get routineDeleteTitle => 'Delete this routine?';

  @override
  String get routineDeleteBody =>
      'Only the routine is deleted, and it leaves your programs. Your logged workouts are kept.';

  @override
  String get routineDeleteConfirm => 'Delete';

  @override
  String get routineNewTitle => 'New routine';

  @override
  String get routineEditTitle => 'Edit routine';

  @override
  String get routineNameLabel => 'Routine name';

  @override
  String get routineNameHint => 'e.g. Chest and back';

  @override
  String get routineExercisesTitle => 'Exercises';

  @override
  String get routineAddExercises => 'Add exercises';

  @override
  String get routineNoExercises =>
      'No exercises yet. Add some to build your routine.';

  @override
  String get routineEditHint =>
      'Tap an exercise to change its target. Drag the handle to reorder.';

  @override
  String get routineSave => 'Save';

  @override
  String get routineSaved => 'Routine saved.';

  @override
  String get routineSaveError => 'Couldn\'t save the routine. Try again.';

  @override
  String routineRemoveExercise(String name) {
    return 'Remove $name';
  }

  @override
  String routineReorder(String name) {
    return 'Drag to reorder $name';
  }

  @override
  String routineFull(int count) {
    return 'A routine holds up to $count exercises.';
  }

  @override
  String get routineDiscardBody =>
      'Your changes to this routine are not saved yet.';

  @override
  String get routineSaveAsRoutine => 'Save as my routine';

  @override
  String get pickerSearchHint => 'Search exercises';

  @override
  String pickerAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count exercises',
      one: 'Add 1 exercise',
      zero: 'Add',
    );
    return '$_temp0';
  }

  @override
  String get pickerAlreadyAdded => 'Already in the routine';

  @override
  String get targetSets => 'Sets';

  @override
  String get targetReps => 'Reps';

  @override
  String get targetSeconds => 'Seconds';

  @override
  String get targetMinReps => 'Min reps';

  @override
  String get targetMaxReps => 'Max reps';

  @override
  String get targetHold => 'Hold (seconds)';

  @override
  String get targetDone => 'Done';

  @override
  String targetDecrease(String label) {
    return 'Decrease $label';
  }

  @override
  String targetIncrease(String label) {
    return 'Increase $label';
  }

  @override
  String homeGoalRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more days to reach your goal',
      one: '1 more day to reach your goal',
    );
    return '$_temp0';
  }

  @override
  String get homeGoalMet => 'Weekly goal reached!';

  @override
  String homeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-week streak',
      one: '1-week streak',
    );
    return '$_temp0';
  }

  @override
  String get sectionTraining => 'Training';

  @override
  String get weeklyGoalTitle => 'Weekly goal';

  @override
  String weeklyGoalValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days a week',
      one: '1 day a week',
    );
    return '$_temp0';
  }

  @override
  String get remindersTitle => 'Workout reminders';

  @override
  String get remindersOff => 'Off';

  @override
  String remindersSummary(String days, String time) {
    return '$days · $time';
  }

  @override
  String get remindersIntro =>
      'Get a notification on the days you plan to train. Reminders stay on this phone.';

  @override
  String get remindersSwitch => 'Remind me to train';

  @override
  String get remindersDays => 'Days';

  @override
  String get remindersTime => 'Time';

  @override
  String get remindersNoDays => 'Pick at least one day.';

  @override
  String get remindersPermissionDenied =>
      'Notifications are blocked for PrimalLift. Allow them in your phone settings to get reminders.';

  @override
  String get reminderNotificationTitle => 'Time to train';

  @override
  String get reminderNotificationBody => 'Your workout is waiting for you.';

  @override
  String get badgesTitle => 'Badges';

  @override
  String badgesSummary(int earned, int total) {
    return '$earned of $total earned';
  }

  @override
  String get badgesIntro =>
      'Earn a badge each time you reach a number of training days. A training day is any day with at least one logged set.';

  @override
  String badgeWorkoutTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count workouts',
      one: 'First workout',
    );
    return '$_temp0';
  }

  @override
  String badgeEarnedOn(String date) {
    return 'Earned on $date';
  }

  @override
  String badgeProgress(int done, int total) {
    return '$done / $total training days';
  }

  @override
  String get healthAppleHealth => 'Apple Health';

  @override
  String get healthHealthConnect => 'Health Connect';

  @override
  String healthIntro(String app) {
    return 'Save each day you train as a strength workout in $app.';
  }

  @override
  String get healthSwitch => 'Save my workouts';

  @override
  String get healthTimesNote =>
      'PrimalLift does not time your sessions: a workout runs from your first to your last saved exercise of the day. Only today\'s training is saved, not past days.';

  @override
  String get healthOn => 'On';

  @override
  String get healthOff => 'Off';

  @override
  String healthDenied(String app) {
    return '$app did not allow PrimalLift to save workouts. You can change this in $app.';
  }

  @override
  String get healthNeedsInstall =>
      'Install or update Health Connect to save your workouts.';

  @override
  String get healthInstall => 'Get Health Connect';

  @override
  String get healthUnsupported => 'Not available on this phone.';

  @override
  String get healthWorkoutTitle => 'PrimalLift workout';

  @override
  String widgetProgress(int days, int goal) {
    return '$days / $goal days this week';
  }

  @override
  String caloriesValue(String kcal) {
    return '≈ $kcal kcal';
  }

  @override
  String get homeCaloriesTitle => 'Calories today';

  @override
  String get homeCaloriesEmpty => 'Log a workout to see the calories you burn.';

  @override
  String get homeCaloriesFromWatch => 'From your watch';

  @override
  String get homeCaloriesFromPhone => 'Phone activity + workout estimate';

  @override
  String get homeCaloriesEstimate => 'Workout estimate';

  @override
  String get homeCaloriesNeedWeight =>
      'Add your weight to estimate the calories of your workouts.';

  @override
  String get homeCaloriesAddWeight => 'Add my weight';

  @override
  String homeCaloriesConnect(String app) {
    return 'Count your whole day with $app.';
  }

  @override
  String get homeCaloriesConnectAction => 'Connect';

  @override
  String get healthWorkoutsTitle => 'Workouts';

  @override
  String get healthCaloriesTitle => 'Calories';

  @override
  String get healthCaloriesSwitch => 'Show my calories on Home';

  @override
  String healthCaloriesNote(String app) {
    return 'PrimalLift reads today\'s active calories and steps from $app. If a watch recorded them, its count is used. Otherwise your phone\'s activity is added to an estimate of your workout. Nothing is stored or sent.';
  }

  @override
  String healthCaloriesDenied(String app) {
    return '$app did not allow PrimalLift to read your calories. You can change this in $app.';
  }

  @override
  String get summaryCalories => 'Calories (estimate)';

  @override
  String get updateTitle => 'A new version is available';

  @override
  String updateVersion(String version) {
    return 'Version $version is ready to install.';
  }

  @override
  String get updateWhatsNew => 'What\'s new';

  @override
  String get updateLater => 'Later';

  @override
  String get updateNow => 'Update';

  @override
  String get libraryMineSubtitle => 'Programs and routines you built.';

  @override
  String get customProgramsTitle => 'My programs';

  @override
  String get customProgramsEmptyTitle => 'Group your routines into a program';

  @override
  String get customProgramsEmptyBody =>
      'Put several routines together, like Day A, Day B and Day C, to keep them as one plan.';

  @override
  String get customProgramsCreate => 'Create a program';

  @override
  String customProgramRoutineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count routines',
      one: '1 routine',
    );
    return '$_temp0';
  }

  @override
  String get customProgramNotFound => 'This program doesn\'t exist anymore.';

  @override
  String get customProgramTapRoutine => 'Tap a routine to see its exercises.';

  @override
  String get customProgramNoRoutinesLeft =>
      'This program has no routines anymore. Edit it to add some.';

  @override
  String get customProgramDelete => 'Delete program';

  @override
  String get customProgramDeleteTitle => 'Delete this program?';

  @override
  String get customProgramDeleteBody =>
      'Only the program is deleted. Its routines and your logged workouts are kept.';

  @override
  String get customProgramNewTitle => 'New program';

  @override
  String get customProgramEditTitle => 'Edit program';

  @override
  String get customProgramNameLabel => 'Program name';

  @override
  String get customProgramNameHint => 'e.g. 3-day split';

  @override
  String get customProgramRoutinesTitle => 'Routines';

  @override
  String get customProgramNoRoutines =>
      'No routines yet. Add the routines that make up this program.';

  @override
  String get customProgramEditHint => 'Drag the handle to change the order.';

  @override
  String get customProgramAddRoutines => 'Add routines';

  @override
  String customProgramFull(int count) {
    return 'A program holds up to $count routines.';
  }

  @override
  String get customProgramSaved => 'Program saved.';

  @override
  String get customProgramSaveError => 'Couldn\'t save the program. Try again.';

  @override
  String get customProgramDiscardBody =>
      'Your changes to this program are not saved yet.';

  @override
  String get routinePickerNone =>
      'You have no routines yet. Create one first, then add it here.';

  @override
  String get routinePickerAllAdded =>
      'All your routines are already in this program.';

  @override
  String routinePickerAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count routines',
      one: 'Add 1 routine',
      zero: 'Add',
    );
    return '$_temp0';
  }

  @override
  String get shareProgram => 'Share';

  @override
  String get shareGuestTitle => 'Create an account to share';

  @override
  String get shareGuestBody =>
      'Sharing puts a copy of your program online, so it needs an account. It\'s free, and your data is kept.';

  @override
  String get shareGuestCreate => 'Create an account';

  @override
  String get shareDialogTitle => 'Share this program';

  @override
  String get shareDialogBody =>
      'Anyone with the code can see this program: its name, routines, exercises and targets. Your workouts and profile are never shared.';

  @override
  String get shareDialogChanged =>
      'You changed this program since you shared it. Sharing makes a new code, and the old code stops working.';

  @override
  String get shareNameLabel => 'Name shown with the program (optional)';

  @override
  String shareMessage(String name, String code) {
    return 'Here is my workout program \"$name\" on PrimalLift.\nIn the app, open Library, tap \"Add from code\" and enter: $code';
  }

  @override
  String shareMessageWithLink(String name, String link, String code) {
    return 'Here is my workout program \"$name\" on PrimalLift.\nOpen it: $link\nOr in the app, open Library, tap \"Add from code\" and enter: $code';
  }

  @override
  String get shareError =>
      'Couldn\'t share. Check your connection and try again.';

  @override
  String shareStatus(String code) {
    return 'Shared · code $code';
  }

  @override
  String get shareStatusHint =>
      'People enter this code in Library > Add from code.';

  @override
  String get shareCopyCode => 'Copy code';

  @override
  String get shareCodeCopied => 'Code copied.';

  @override
  String get shareSendAgain => 'Send again';

  @override
  String get shareStop => 'Stop sharing';

  @override
  String get shareStopTitle => 'Stop sharing this program?';

  @override
  String get shareStopBody =>
      'The code stops working. People who already added the program keep their copy.';

  @override
  String get shareStopError =>
      'Couldn\'t stop sharing. Check your connection and try again.';

  @override
  String get addFromCode => 'Add from code';

  @override
  String get addFromCodeTitle => 'Add a shared program';

  @override
  String get addFromCodeBody => 'Enter the 6-character code you received.';

  @override
  String get addFromCodeLabel => 'Code';

  @override
  String get addFromCodeInvalid => 'A code has 6 letters and digits.';

  @override
  String get addFromCodeOpen => 'Open';

  @override
  String get sharedTitle => 'Shared program';

  @override
  String sharedBy(String name) {
    return 'Shared by $name';
  }

  @override
  String get sharedIntro =>
      'Adding it copies these routines into your library. You can change them as you like.';

  @override
  String get sharedNotFound =>
      'No program found for this code. Check it with the person who sent it.';

  @override
  String get sharedLoadError =>
      'Couldn\'t load the program. Check your connection.';

  @override
  String get sharedRetry => 'Try again';

  @override
  String get sharedAdd => 'Add to my library';

  @override
  String get sharedAdded => 'Added to your library.';

  @override
  String get sharedAddError => 'Couldn\'t add the program. Try again.';

  @override
  String get programAmateur => 'Amateur';

  @override
  String get programAmateurTagline => 'Your very first program';

  @override
  String get programAmateurDescription =>
      'Made for your first weeks in the gym: three short full-body sessions a week, mostly on machines that guide the movement. Two sessions, A and B, alternate with a rest day in between.';

  @override
  String get dayAmateurA => 'Day A';

  @override
  String get dayAmateurB => 'Day B';

  @override
  String get dayShortAmateurA => 'A';

  @override
  String get dayShortAmateurB => 'B';

  @override
  String get homeCardNoProgram => 'No program';

  @override
  String get homeCardNoProgramBody => 'Log any exercise, freely';

  @override
  String get homeCardAmateur => 'Amateur';

  @override
  String get homeCardAmateurBody => 'Your very first program';

  @override
  String get homeCardHomeWorkoutBody => 'Train with what you have';

  @override
  String get homeCardCreateProgram => 'Create program';

  @override
  String get homeCardCreateProgramBody => 'Build your own plan';

  @override
  String get exploreTabPrograms => 'Programs';

  @override
  String get exploreTabExercises => 'Exercises';

  @override
  String get exploreMuscleGroups => 'Muscle groups';

  @override
  String get exploreAllExercises => 'All exercises';

  @override
  String get exerciseTabAbout => 'About';

  @override
  String get exerciseTabHistory => 'History';

  @override
  String get historyEmpty =>
      'No sets logged for this exercise yet. Log it and every session shows up here.';

  @override
  String get historySetHeader => 'Set';

  @override
  String get historyWeightRepsHeader => 'Weight × reps';
}
