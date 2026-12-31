import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'PrimalLift'**
  String get appName;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Train stronger.\nTrack smarter.'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log your workouts, follow your progress and hit new records.'**
  String get welcomeSubtitle;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @continueAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as guest'**
  String get continueAsGuest;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @passwordResetSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset email sent.'**
  String get passwordResetSent;

  /// No description provided for @haveAccountSignIn.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get haveAccountSignIn;

  /// No description provided for @noAccountSignUp.
  ///
  /// In en, this message translates to:
  /// **'No account yet? Create one'**
  String get noAccountSignUp;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get navExplore;

  /// No description provided for @navWorkout.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get navWorkout;

  /// No description provided for @navLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get navLibrary;

  /// No description provided for @navYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get navYou;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved.'**
  String get profileSaved;

  /// No description provided for @guestLabel.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guestLabel;

  /// No description provided for @athleteFallback.
  ///
  /// In en, this message translates to:
  /// **'Athlete'**
  String get athleteFallback;

  /// No description provided for @guestCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Back up your progress'**
  String get guestCardTitle;

  /// No description provided for @fieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get fieldName;

  /// No description provided for @fieldGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get fieldGender;

  /// No description provided for @fieldBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get fieldBirthDate;

  /// No description provided for @fieldHeight.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get fieldHeight;

  /// No description provided for @fieldWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get fieldWeight;

  /// No description provided for @fieldAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get fieldAge;

  /// No description provided for @fieldGoal.
  ///
  /// In en, this message translates to:
  /// **'Your goal'**
  String get fieldGoal;

  /// No description provided for @errorHeight.
  ///
  /// In en, this message translates to:
  /// **'Enter a height between 50 and 260 cm.'**
  String get errorHeight;

  /// No description provided for @errorWeight.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid weight.'**
  String get errorWeight;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @genderOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get genderOther;

  /// No description provided for @genderPreferNotToSay.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get genderPreferNotToSay;

  /// No description provided for @goalBuildMuscle.
  ///
  /// In en, this message translates to:
  /// **'Build muscle'**
  String get goalBuildMuscle;

  /// No description provided for @goalLoseFat.
  ///
  /// In en, this message translates to:
  /// **'Lose fat'**
  String get goalLoseFat;

  /// No description provided for @goalGetStronger.
  ///
  /// In en, this message translates to:
  /// **'Get stronger'**
  String get goalGetStronger;

  /// No description provided for @goalStayActive.
  ///
  /// In en, this message translates to:
  /// **'Stay active'**
  String get goalStayActive;

  /// No description provided for @sectionPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get sectionPreferences;

  /// No description provided for @sectionPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get sectionPrivacy;

  /// No description provided for @sectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get sectionAccount;

  /// No description provided for @unitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight unit'**
  String get unitsTitle;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystem;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @appearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceTitle;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @analyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Usage analytics'**
  String get analyticsTitle;

  /// No description provided for @analyticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Share anonymous usage data to help us improve.'**
  String get analyticsSubtitle;

  /// No description provided for @crashTitle.
  ///
  /// In en, this message translates to:
  /// **'Crash reports'**
  String get crashTitle;

  /// No description provided for @crashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send anonymous crash reports so we can fix bugs.'**
  String get crashSubtitle;

  /// No description provided for @guestSession.
  ///
  /// In en, this message translates to:
  /// **'Guest session'**
  String get guestSession;

  /// No description provided for @guestBanner.
  ///
  /// In en, this message translates to:
  /// **'Your data is saved on this device only. Create an account to back it up and sync it.'**
  String get guestBanner;

  /// No description provided for @errorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get errorInvalidEmail;

  /// No description provided for @errorWrongCredentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong email or password.'**
  String get errorWrongCredentials;

  /// No description provided for @errorEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'This email is already used by another account.'**
  String get errorEmailInUse;

  /// No description provided for @errorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get errorWeakPassword;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your internet and try again.'**
  String get errorNetwork;

  /// No description provided for @errorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again later.'**
  String get errorTooManyRequests;

  /// No description provided for @errorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorUnknown;

  /// No description provided for @muscleChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get muscleChest;

  /// No description provided for @muscleBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get muscleBack;

  /// No description provided for @muscleShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders'**
  String get muscleShoulders;

  /// No description provided for @muscleBiceps.
  ///
  /// In en, this message translates to:
  /// **'Biceps'**
  String get muscleBiceps;

  /// No description provided for @muscleTriceps.
  ///
  /// In en, this message translates to:
  /// **'Triceps'**
  String get muscleTriceps;

  /// No description provided for @muscleAbs.
  ///
  /// In en, this message translates to:
  /// **'Abs'**
  String get muscleAbs;

  /// No description provided for @muscleQuadriceps.
  ///
  /// In en, this message translates to:
  /// **'Quadriceps'**
  String get muscleQuadriceps;

  /// No description provided for @muscleHamstrings.
  ///
  /// In en, this message translates to:
  /// **'Hamstrings'**
  String get muscleHamstrings;

  /// No description provided for @muscleGlutes.
  ///
  /// In en, this message translates to:
  /// **'Glutes'**
  String get muscleGlutes;

  /// No description provided for @muscleCalves.
  ///
  /// In en, this message translates to:
  /// **'Calves'**
  String get muscleCalves;

  /// No description provided for @muscleForearms.
  ///
  /// In en, this message translates to:
  /// **'Forearms'**
  String get muscleForearms;

  /// No description provided for @muscleNeck.
  ///
  /// In en, this message translates to:
  /// **'Neck'**
  String get muscleNeck;

  /// No description provided for @muscleCardio.
  ///
  /// In en, this message translates to:
  /// **'Cardio'**
  String get muscleCardio;

  /// No description provided for @exercisesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No exercises for this muscle yet.'**
  String get exercisesEmpty;

  /// No description provided for @exercisesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load exercises. Please try again.'**
  String get exercisesLoadError;

  /// No description provided for @logTitle.
  ///
  /// In en, this message translates to:
  /// **'Log sets'**
  String get logTitle;

  /// No description provided for @logSet.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get logSet;

  /// No description provided for @logReps.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get logReps;

  /// No description provided for @logAddSet.
  ///
  /// In en, this message translates to:
  /// **'Add set'**
  String get logAddSet;

  /// No description provided for @logRemoveSet.
  ///
  /// In en, this message translates to:
  /// **'Remove set {index}'**
  String logRemoveSet(int index);

  /// No description provided for @logSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get logSave;

  /// No description provided for @logSaved.
  ///
  /// In en, this message translates to:
  /// **'Workout saved'**
  String get logSaved;

  /// No description provided for @logSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Please try again.'**
  String get logSaveError;

  /// No description provided for @logLastTime.
  ///
  /// In en, this message translates to:
  /// **'Last time · {date}'**
  String logLastTime(String date);

  /// No description provided for @logFirstTime.
  ///
  /// In en, this message translates to:
  /// **'First time on this exercise. Enter the weight and reps of each set.'**
  String get logFirstTime;

  /// No description provided for @logBodyweightHint.
  ///
  /// In en, this message translates to:
  /// **'Leave the weight empty for bodyweight.'**
  String get logBodyweightHint;

  /// No description provided for @logSetSummary.
  ///
  /// In en, this message translates to:
  /// **'{weight} {unit} × {reps}'**
  String logSetSummary(String weight, String unit, int reps);

  /// No description provided for @logFutureDay.
  ///
  /// In en, this message translates to:
  /// **'You can\'t log a workout on a future day.'**
  String get logFutureDay;

  /// No description provided for @logDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get logDiscardTitle;

  /// No description provided for @logDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Your sets on this screen are not saved yet.'**
  String get logDiscardBody;

  /// No description provided for @logDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get logDiscard;

  /// No description provided for @logKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get logKeepEditing;

  /// No description provided for @dayLogToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s workout'**
  String get dayLogToday;

  /// No description provided for @dayLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout · {date}'**
  String dayLogTitle(String date);

  /// No description provided for @dayLogEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged on this day. Pick an exercise below to start.'**
  String get dayLogEmpty;

  /// No description provided for @dayLogSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 set} other{{count} sets}} · best {best}'**
  String dayLogSummary(int count, String best);

  /// No description provided for @pickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get pickDate;

  /// No description provided for @exploreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a plan and follow it week after week.'**
  String get exploreSubtitle;

  /// No description provided for @programFullBody.
  ///
  /// In en, this message translates to:
  /// **'Full Body'**
  String get programFullBody;

  /// No description provided for @programUpperLower.
  ///
  /// In en, this message translates to:
  /// **'Upper / Lower'**
  String get programUpperLower;

  /// No description provided for @programPushPullLegs.
  ///
  /// In en, this message translates to:
  /// **'Push Pull Legs'**
  String get programPushPullLegs;

  /// No description provided for @programFullBodyTagline.
  ///
  /// In en, this message translates to:
  /// **'Your whole body, three times a week'**
  String get programFullBodyTagline;

  /// No description provided for @programUpperLowerTagline.
  ///
  /// In en, this message translates to:
  /// **'Upper and lower body on separate days'**
  String get programUpperLowerTagline;

  /// No description provided for @programPushPullLegsTagline.
  ///
  /// In en, this message translates to:
  /// **'Push, pull and legs, each twice a week'**
  String get programPushPullLegsTagline;

  /// No description provided for @programFullBodyDescription.
  ///
  /// In en, this message translates to:
  /// **'Every session works your legs, chest, back and shoulders. Two sessions, A and B, alternate with a rest day in between. A simple way to start if you are new to the gym.'**
  String get programFullBodyDescription;

  /// No description provided for @programUpperLowerDescription.
  ///
  /// In en, this message translates to:
  /// **'Two upper body and two lower body sessions a week. Each muscle group is trained twice a week, with shorter sessions than full body.'**
  String get programUpperLowerDescription;

  /// No description provided for @programPushPullLegsDescription.
  ///
  /// In en, this message translates to:
  /// **'Push days train chest, shoulders and triceps. Pull days train back and biceps. Leg days train the lower body. Six sessions a week, for when training is already a habit.'**
  String get programPushPullLegsDescription;

  /// No description provided for @dayFullBodyA.
  ///
  /// In en, this message translates to:
  /// **'Full Body A'**
  String get dayFullBodyA;

  /// No description provided for @dayFullBodyB.
  ///
  /// In en, this message translates to:
  /// **'Full Body B'**
  String get dayFullBodyB;

  /// No description provided for @dayUpper.
  ///
  /// In en, this message translates to:
  /// **'Upper body'**
  String get dayUpper;

  /// No description provided for @dayLower.
  ///
  /// In en, this message translates to:
  /// **'Lower body'**
  String get dayLower;

  /// No description provided for @dayPush.
  ///
  /// In en, this message translates to:
  /// **'Push'**
  String get dayPush;

  /// No description provided for @dayPull.
  ///
  /// In en, this message translates to:
  /// **'Pull'**
  String get dayPull;

  /// No description provided for @dayLegs.
  ///
  /// In en, this message translates to:
  /// **'Legs'**
  String get dayLegs;

  /// No description provided for @dayShortFullBodyA.
  ///
  /// In en, this message translates to:
  /// **'A'**
  String get dayShortFullBodyA;

  /// No description provided for @dayShortFullBodyB.
  ///
  /// In en, this message translates to:
  /// **'B'**
  String get dayShortFullBodyB;

  /// No description provided for @dayShortUpper.
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get dayShortUpper;

  /// No description provided for @dayShortLower.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get dayShortLower;

  /// No description provided for @dayShortPush.
  ///
  /// In en, this message translates to:
  /// **'Push'**
  String get dayShortPush;

  /// No description provided for @dayShortPull.
  ///
  /// In en, this message translates to:
  /// **'Pull'**
  String get dayShortPull;

  /// No description provided for @dayShortLegs.
  ///
  /// In en, this message translates to:
  /// **'Legs'**
  String get dayShortLegs;

  /// No description provided for @levelBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get levelBeginner;

  /// No description provided for @levelIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get levelIntermediate;

  /// No description provided for @programDaysPerWeek.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day / week} other{{count} days / week}}'**
  String programDaysPerWeek(int count);

  /// No description provided for @programExerciseCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 exercise} other{{count} exercises}}'**
  String programExerciseCount(int count);

  /// No description provided for @programWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'Your week'**
  String get programWeekTitle;

  /// No description provided for @programSessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get programSessionsTitle;

  /// No description provided for @programRestDay.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get programRestDay;

  /// No description provided for @programTargetReps.
  ///
  /// In en, this message translates to:
  /// **'{sets} × {min}–{max} reps'**
  String programTargetReps(int sets, int min, int max);

  /// No description provided for @programTargetRepsFixed.
  ///
  /// In en, this message translates to:
  /// **'{sets} × {reps} reps'**
  String programTargetRepsFixed(int sets, int reps);

  /// No description provided for @programTargetSeconds.
  ///
  /// In en, this message translates to:
  /// **'{sets} × {seconds} s'**
  String programTargetSeconds(int sets, int seconds);

  /// No description provided for @programTapToLog.
  ///
  /// In en, this message translates to:
  /// **'Tap an exercise to log today\'s sets.'**
  String get programTapToLog;

  /// No description provided for @programNotFound.
  ///
  /// In en, this message translates to:
  /// **'This program doesn\'t exist.'**
  String get programNotFound;

  /// No description provided for @programOpen.
  ///
  /// In en, this message translates to:
  /// **'Open {name}'**
  String programOpen(String name);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @programStart.
  ///
  /// In en, this message translates to:
  /// **'Start this program'**
  String get programStart;

  /// No description provided for @programStop.
  ///
  /// In en, this message translates to:
  /// **'Stop this program'**
  String get programStop;

  /// No description provided for @programActive.
  ///
  /// In en, this message translates to:
  /// **'Current program'**
  String get programActive;

  /// No description provided for @programStarted.
  ///
  /// In en, this message translates to:
  /// **'Program started. Today\'s session is on Home.'**
  String get programStarted;

  /// No description provided for @programSince.
  ///
  /// In en, this message translates to:
  /// **'Since {date}'**
  String programSince(String date);

  /// No description provided for @programSwitchTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch program?'**
  String get programSwitchTitle;

  /// No description provided for @programSwitchBody.
  ///
  /// In en, this message translates to:
  /// **'You\'re following {name}. Starting this one replaces it. Your logged workouts are kept.'**
  String programSwitchBody(String name);

  /// No description provided for @programSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get programSwitch;

  /// No description provided for @programStopTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop this program?'**
  String get programStopTitle;

  /// No description provided for @programStopBody.
  ///
  /// In en, this message translates to:
  /// **'Home won\'t show a planned session anymore. Your logged workouts are kept.'**
  String get programStopBody;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hi, {name}'**
  String homeGreeting(String name);

  /// No description provided for @homeToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get homeToday;

  /// No description provided for @homeSessionProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String homeSessionProgress(int done, int total);

  /// No description provided for @homeSessionComplete.
  ///
  /// In en, this message translates to:
  /// **'Session complete. Nice work!'**
  String get homeSessionComplete;

  /// No description provided for @homeRestDay.
  ///
  /// In en, this message translates to:
  /// **'Rest day'**
  String get homeRestDay;

  /// No description provided for @homeRestBody.
  ///
  /// In en, this message translates to:
  /// **'No session planned today.'**
  String get homeRestBody;

  /// No description provided for @homeNextSession.
  ///
  /// In en, this message translates to:
  /// **'Next: {session} · {day}'**
  String homeNextSession(String session, String day);

  /// No description provided for @homeNoProgramTitle.
  ///
  /// In en, this message translates to:
  /// **'Follow a program'**
  String get homeNoProgramTitle;

  /// No description provided for @homeNoProgramBody.
  ///
  /// In en, this message translates to:
  /// **'Pick a plan and each day\'s session will show up here.'**
  String get homeNoProgramBody;

  /// No description provided for @homeBrowsePrograms.
  ///
  /// In en, this message translates to:
  /// **'Browse programs'**
  String get homeBrowsePrograms;

  /// No description provided for @homeWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get homeWeekTitle;

  /// No description provided for @homeStatWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get homeStatWorkouts;

  /// No description provided for @homeStatSets.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get homeStatSets;

  /// No description provided for @homeStatVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get homeStatVolume;

  /// No description provided for @homeDayDone.
  ///
  /// In en, this message translates to:
  /// **'{day}: done'**
  String homeDayDone(String day);

  /// No description provided for @homeDayPlanned.
  ///
  /// In en, this message translates to:
  /// **'{day}: planned'**
  String homeDayPlanned(String day);

  /// No description provided for @homeDayEmpty.
  ///
  /// In en, this message translates to:
  /// **'{day}: nothing'**
  String homeDayEmpty(String day);

  /// No description provided for @logSetDone.
  ///
  /// In en, this message translates to:
  /// **'Set {index} done'**
  String logSetDone(int index);

  /// No description provided for @restTitle.
  ///
  /// In en, this message translates to:
  /// **'Rest timer'**
  String get restTitle;

  /// No description provided for @restLabel.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get restLabel;

  /// No description provided for @restOver.
  ///
  /// In en, this message translates to:
  /// **'Rest over'**
  String get restOver;

  /// No description provided for @restSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get restSkip;

  /// No description provided for @restClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get restClose;

  /// No description provided for @restLess.
  ///
  /// In en, this message translates to:
  /// **'Remove 15 seconds'**
  String get restLess;

  /// No description provided for @restMore.
  ///
  /// In en, this message translates to:
  /// **'Add 15 seconds'**
  String get restMore;

  /// No description provided for @restNotifBody.
  ///
  /// In en, this message translates to:
  /// **'Time for your next set of {exercise}.'**
  String restNotifBody(String exercise);

  /// No description provided for @restAlertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Get notified when your rest is over?'**
  String get restAlertsTitle;

  /// No description provided for @restAlertsBody.
  ///
  /// In en, this message translates to:
  /// **'If you leave the app during a rest, PrimalLift can send you a notification when it\'s time for your next set. You can change this later in your phone settings.'**
  String get restAlertsBody;

  /// No description provided for @restAlertsAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get restAlertsAllow;

  /// No description provided for @restAlertsNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get restAlertsNotNow;

  /// No description provided for @restSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Default rest between sets'**
  String get restSettingSubtitle;

  /// No description provided for @prBadge.
  ///
  /// In en, this message translates to:
  /// **'PR'**
  String get prBadge;

  /// No description provided for @prLabel.
  ///
  /// In en, this message translates to:
  /// **'Personal record'**
  String get prLabel;

  /// No description provided for @logSavedPr.
  ///
  /// In en, this message translates to:
  /// **'Saved. New personal record! 🏆'**
  String get logSavedPr;

  /// No description provided for @summaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout summary'**
  String get summaryTitle;

  /// No description provided for @summaryButton.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summaryButton;

  /// No description provided for @summaryExercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get summaryExercises;

  /// No description provided for @summarySets.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get summarySets;

  /// No description provided for @summaryReps.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get summaryReps;

  /// No description provided for @summaryVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get summaryVolume;

  /// No description provided for @summaryRecords.
  ///
  /// In en, this message translates to:
  /// **'Personal records'**
  String get summaryRecords;

  /// No description provided for @summaryExercisesTitle.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get summaryExercisesTitle;

  /// No description provided for @summaryPrWeight.
  ///
  /// In en, this message translates to:
  /// **'Heaviest weight'**
  String get summaryPrWeight;

  /// No description provided for @summaryPrReps.
  ///
  /// In en, this message translates to:
  /// **'Most reps'**
  String get summaryPrReps;

  /// No description provided for @summaryPrWas.
  ///
  /// In en, this message translates to:
  /// **'Before: {set}'**
  String summaryPrWas(String set);

  /// No description provided for @summaryTrendFirst.
  ///
  /// In en, this message translates to:
  /// **'First time'**
  String get summaryTrendFirst;

  /// No description provided for @summaryTrendSame.
  ///
  /// In en, this message translates to:
  /// **'Same as last time'**
  String get summaryTrendSame;

  /// No description provided for @summaryTrendUp.
  ///
  /// In en, this message translates to:
  /// **'+{percent}% vs last time'**
  String summaryTrendUp(int percent);

  /// No description provided for @summaryTrendDown.
  ///
  /// In en, this message translates to:
  /// **'−{percent}% vs last time'**
  String summaryTrendDown(int percent);

  /// No description provided for @summaryTrendUpNoPercent.
  ///
  /// In en, this message translates to:
  /// **'Up vs last time'**
  String get summaryTrendUpNoPercent;

  /// No description provided for @summaryLineVolume.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 set} other{{count} sets}} · {volume} {unit}'**
  String summaryLineVolume(int count, String volume, String unit);

  /// No description provided for @summaryLineReps.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 set} other{{count} sets}} · {reps} reps'**
  String summaryLineReps(int count, int reps);

  /// No description provided for @summaryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged on this day.'**
  String get summaryEmpty;

  /// No description provided for @summaryDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get summaryDone;

  /// No description provided for @progressTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressTitle;

  /// No description provided for @progressMetricBestWeight.
  ///
  /// In en, this message translates to:
  /// **'Best weight'**
  String get progressMetricBestWeight;

  /// No description provided for @progressMetricVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get progressMetricVolume;

  /// No description provided for @progressMetricBestReps.
  ///
  /// In en, this message translates to:
  /// **'Most reps'**
  String get progressMetricBestReps;

  /// No description provided for @progressMetricTotalReps.
  ///
  /// In en, this message translates to:
  /// **'Total reps'**
  String get progressMetricTotalReps;

  /// No description provided for @progressRange1m.
  ///
  /// In en, this message translates to:
  /// **'1 month'**
  String get progressRange1m;

  /// No description provided for @progressRange3m.
  ///
  /// In en, this message translates to:
  /// **'3 months'**
  String get progressRange3m;

  /// No description provided for @progressRangeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get progressRangeAll;

  /// No description provided for @progressEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log this exercise on at least two days to see your progress.'**
  String get progressEmpty;

  /// No description provided for @progressRangeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Not enough sessions in this period. Try a longer one.'**
  String get progressRangeEmpty;

  /// No description provided for @progressChange.
  ///
  /// In en, this message translates to:
  /// **'{change} since {date}'**
  String progressChange(String change, String date);

  /// No description provided for @progressRepsValue.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 rep} other{{count} reps}}'**
  String progressRepsValue(int count);

  /// No description provided for @progressChartLabel.
  ///
  /// In en, this message translates to:
  /// **'{metric} chart, from {first} to {last}'**
  String progressChartLabel(String metric, String first, String last);

  /// No description provided for @overloadAddWeight.
  ///
  /// In en, this message translates to:
  /// **'You hit {reps} reps on every set last time. Try {weight} today.'**
  String overloadAddWeight(int reps, String weight);

  /// No description provided for @overloadMoreReps.
  ///
  /// In en, this message translates to:
  /// **'Aim for one more rep per set at {weight}.'**
  String overloadMoreReps(String weight);

  /// No description provided for @overloadMoreRepsBodyweight.
  ///
  /// In en, this message translates to:
  /// **'Aim for one more rep per set than last time.'**
  String get overloadMoreRepsBodyweight;

  /// No description provided for @homeWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Home workout'**
  String get homeWorkoutTitle;

  /// No description provided for @equipmentPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you have at home?'**
  String get equipmentPickerTitle;

  /// No description provided for @equipmentPickerBody.
  ///
  /// In en, this message translates to:
  /// **'Pick everything you own. We\'ll show the exercises you can do with it.'**
  String get equipmentPickerBody;

  /// No description provided for @equipmentNone.
  ///
  /// In en, this message translates to:
  /// **'No equipment'**
  String get equipmentNone;

  /// No description provided for @equipmentDumbbells.
  ///
  /// In en, this message translates to:
  /// **'Dumbbells'**
  String get equipmentDumbbells;

  /// No description provided for @equipmentResistanceBands.
  ///
  /// In en, this message translates to:
  /// **'Resistance bands'**
  String get equipmentResistanceBands;

  /// No description provided for @equipmentKettlebell.
  ///
  /// In en, this message translates to:
  /// **'Kettlebell'**
  String get equipmentKettlebell;

  /// No description provided for @equipmentPullUpBar.
  ///
  /// In en, this message translates to:
  /// **'Pull-up bar'**
  String get equipmentPullUpBar;

  /// No description provided for @equipmentBench.
  ///
  /// In en, this message translates to:
  /// **'Bench or chair'**
  String get equipmentBench;

  /// No description provided for @equipmentGym.
  ///
  /// In en, this message translates to:
  /// **'Gym machines'**
  String get equipmentGym;

  /// No description provided for @equipmentSave.
  ///
  /// In en, this message translates to:
  /// **'Show my exercises'**
  String get equipmentSave;

  /// No description provided for @equipmentEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Your equipment'**
  String get equipmentEditTitle;

  /// No description provided for @equipmentChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get equipmentChange;

  /// No description provided for @homeWorkoutEmpty.
  ///
  /// In en, this message translates to:
  /// **'No exercises for this muscle with your equipment.'**
  String get homeWorkoutEmpty;

  /// No description provided for @exerciseVideoPlay.
  ///
  /// In en, this message translates to:
  /// **'Play the video tutorial'**
  String get exerciseVideoPlay;

  /// No description provided for @exerciseVideoPause.
  ///
  /// In en, this message translates to:
  /// **'Pause the video'**
  String get exerciseVideoPause;

  /// No description provided for @exerciseVideoError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t play the video.'**
  String get exerciseVideoError;

  /// No description provided for @profilePhotoChange.
  ///
  /// In en, this message translates to:
  /// **'Change profile photo'**
  String get profilePhotoChange;

  /// No description provided for @profilePhotoTake.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get profilePhotoTake;

  /// No description provided for @profilePhotoGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get profilePhotoGallery;

  /// No description provided for @profilePhotoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get profilePhotoRemove;

  /// No description provided for @profilePhotoError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get the photo. Check that PrimalLift may use the camera and photos in your phone settings.'**
  String get profilePhotoError;

  /// No description provided for @exportDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Export my data'**
  String get exportDataTitle;

  /// No description provided for @exportDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get a copy of everything you logged'**
  String get exportDataSubtitle;

  /// No description provided for @exportDataError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t export your data. Please try again.'**
  String get exportDataError;

  /// No description provided for @privacyPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicyTitle;

  /// No description provided for @termsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get termsTitle;

  /// No description provided for @linkOpenError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the page.'**
  String get linkOpenError;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account and everything in it: workouts, profile and settings, on this phone and in the cloud. It can\'t be undone.'**
  String get deleteAccountBody;

  /// No description provided for @deleteAccountGuestBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes everything you logged on this phone: workouts, profile and settings. It can\'t be undone.'**
  String get deleteAccountGuestBody;

  /// No description provided for @deleteAccountExportHint.
  ///
  /// In en, this message translates to:
  /// **'Want a copy first? Use Export my data.'**
  String get deleteAccountExportHint;

  /// No description provided for @deleteAccountPassword.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get deleteAccountPassword;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAccountConfirm;

  /// No description provided for @errorRecentLogin.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password again.'**
  String get errorRecentLogin;

  /// No description provided for @librarySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search exercises'**
  String get librarySearchHint;

  /// No description provided for @librarySearchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get librarySearchClear;

  /// No description provided for @librarySearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No exercise matches your search.'**
  String get librarySearchEmpty;

  /// No description provided for @exerciseMuscles.
  ///
  /// In en, this message translates to:
  /// **'Muscles worked'**
  String get exerciseMuscles;

  /// No description provided for @exerciseEquipment.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get exerciseEquipment;

  /// No description provided for @exerciseBodyweight.
  ///
  /// In en, this message translates to:
  /// **'Bodyweight'**
  String get exerciseBodyweight;

  /// No description provided for @exerciseSteps.
  ///
  /// In en, this message translates to:
  /// **'How to do it'**
  String get exerciseSteps;

  /// No description provided for @exerciseTips.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get exerciseTips;

  /// No description provided for @exerciseNoGuide.
  ///
  /// In en, this message translates to:
  /// **'Instructions for this exercise are coming soon.'**
  String get exerciseNoGuide;

  /// No description provided for @exerciseLogThis.
  ///
  /// In en, this message translates to:
  /// **'Log this exercise'**
  String get exerciseLogThis;

  /// No description provided for @routinesTitle.
  ///
  /// In en, this message translates to:
  /// **'My routines'**
  String get routinesTitle;

  /// No description provided for @routinesNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get routinesNew;

  /// No description provided for @routinesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Build your own workout'**
  String get routinesEmptyTitle;

  /// No description provided for @routinesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Pick your exercises, set the sets and reps, and use it whenever you train.'**
  String get routinesEmptyBody;

  /// No description provided for @routinesCreate.
  ///
  /// In en, this message translates to:
  /// **'Create a routine'**
  String get routinesCreate;

  /// No description provided for @routineNotFound.
  ///
  /// In en, this message translates to:
  /// **'This routine doesn\'t exist anymore.'**
  String get routineNotFound;

  /// No description provided for @routineTapToLog.
  ///
  /// In en, this message translates to:
  /// **'Tap an exercise to log today\'s sets.'**
  String get routineTapToLog;

  /// No description provided for @routineEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get routineEdit;

  /// No description provided for @routineMore.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get routineMore;

  /// No description provided for @routineDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete routine'**
  String get routineDelete;

  /// No description provided for @routineDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this routine?'**
  String get routineDeleteTitle;

  /// No description provided for @routineDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Only the routine is deleted, and it leaves your programs. Your logged workouts are kept.'**
  String get routineDeleteBody;

  /// No description provided for @routineDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get routineDeleteConfirm;

  /// No description provided for @routineNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New routine'**
  String get routineNewTitle;

  /// No description provided for @routineEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit routine'**
  String get routineEditTitle;

  /// No description provided for @routineNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Routine name'**
  String get routineNameLabel;

  /// No description provided for @routineNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Chest and back'**
  String get routineNameHint;

  /// No description provided for @routineExercisesTitle.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get routineExercisesTitle;

  /// No description provided for @routineAddExercises.
  ///
  /// In en, this message translates to:
  /// **'Add exercises'**
  String get routineAddExercises;

  /// No description provided for @routineNoExercises.
  ///
  /// In en, this message translates to:
  /// **'No exercises yet. Add some to build your routine.'**
  String get routineNoExercises;

  /// No description provided for @routineEditHint.
  ///
  /// In en, this message translates to:
  /// **'Tap an exercise to change its target. Drag the handle to reorder.'**
  String get routineEditHint;

  /// No description provided for @routineSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get routineSave;

  /// No description provided for @routineSaved.
  ///
  /// In en, this message translates to:
  /// **'Routine saved.'**
  String get routineSaved;

  /// No description provided for @routineSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the routine. Try again.'**
  String get routineSaveError;

  /// No description provided for @routineRemoveExercise.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}'**
  String routineRemoveExercise(String name);

  /// No description provided for @routineReorder.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder {name}'**
  String routineReorder(String name);

  /// No description provided for @routineFull.
  ///
  /// In en, this message translates to:
  /// **'A routine holds up to {count} exercises.'**
  String routineFull(int count);

  /// No description provided for @routineDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Your changes to this routine are not saved yet.'**
  String get routineDiscardBody;

  /// No description provided for @routineSaveAsRoutine.
  ///
  /// In en, this message translates to:
  /// **'Save as my routine'**
  String get routineSaveAsRoutine;

  /// No description provided for @pickerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search exercises'**
  String get pickerSearchHint;

  /// No description provided for @pickerAdd.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Add} =1{Add 1 exercise} other{Add {count} exercises}}'**
  String pickerAdd(int count);

  /// No description provided for @pickerAlreadyAdded.
  ///
  /// In en, this message translates to:
  /// **'Already in the routine'**
  String get pickerAlreadyAdded;

  /// No description provided for @targetSets.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get targetSets;

  /// No description provided for @targetReps.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get targetReps;

  /// No description provided for @targetSeconds.
  ///
  /// In en, this message translates to:
  /// **'Seconds'**
  String get targetSeconds;

  /// No description provided for @targetMinReps.
  ///
  /// In en, this message translates to:
  /// **'Min reps'**
  String get targetMinReps;

  /// No description provided for @targetMaxReps.
  ///
  /// In en, this message translates to:
  /// **'Max reps'**
  String get targetMaxReps;

  /// No description provided for @targetHold.
  ///
  /// In en, this message translates to:
  /// **'Hold (seconds)'**
  String get targetHold;

  /// No description provided for @targetDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get targetDone;

  /// No description provided for @targetDecrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease {label}'**
  String targetDecrease(String label);

  /// No description provided for @targetIncrease.
  ///
  /// In en, this message translates to:
  /// **'Increase {label}'**
  String targetIncrease(String label);

  /// No description provided for @homeGoalRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more day to reach your goal} other{{count} more days to reach your goal}}'**
  String homeGoalRemaining(int count);

  /// No description provided for @homeGoalMet.
  ///
  /// In en, this message translates to:
  /// **'Weekly goal reached!'**
  String get homeGoalMet;

  /// No description provided for @homeStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1-week streak} other{{count}-week streak}}'**
  String homeStreak(int count);

  /// No description provided for @sectionTraining.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get sectionTraining;

  /// No description provided for @weeklyGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly goal'**
  String get weeklyGoalTitle;

  /// No description provided for @weeklyGoalValue.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day a week} other{{count} days a week}}'**
  String weeklyGoalValue(int count);

  /// No description provided for @remindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout reminders'**
  String get remindersTitle;

  /// No description provided for @remindersOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get remindersOff;

  /// No description provided for @remindersSummary.
  ///
  /// In en, this message translates to:
  /// **'{days} · {time}'**
  String remindersSummary(String days, String time);

  /// No description provided for @remindersIntro.
  ///
  /// In en, this message translates to:
  /// **'Get a notification on the days you plan to train. Reminders stay on this phone.'**
  String get remindersIntro;

  /// No description provided for @remindersSwitch.
  ///
  /// In en, this message translates to:
  /// **'Remind me to train'**
  String get remindersSwitch;

  /// No description provided for @remindersDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get remindersDays;

  /// No description provided for @remindersTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get remindersTime;

  /// No description provided for @remindersNoDays.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one day.'**
  String get remindersNoDays;

  /// No description provided for @remindersPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Notifications are blocked for PrimalLift. Allow them in your phone settings to get reminders.'**
  String get remindersPermissionDenied;

  /// No description provided for @reminderNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to train'**
  String get reminderNotificationTitle;

  /// No description provided for @reminderNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Your workout is waiting for you.'**
  String get reminderNotificationBody;

  /// No description provided for @badgesTitle.
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get badgesTitle;

  /// No description provided for @badgesSummary.
  ///
  /// In en, this message translates to:
  /// **'{earned} of {total} earned'**
  String badgesSummary(int earned, int total);

  /// No description provided for @badgesIntro.
  ///
  /// In en, this message translates to:
  /// **'Earn a badge each time you reach a number of training days. A training day is any day with at least one logged set.'**
  String get badgesIntro;

  /// No description provided for @badgeWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{First workout} other{{count} workouts}}'**
  String badgeWorkoutTitle(int count);

  /// No description provided for @badgeEarnedOn.
  ///
  /// In en, this message translates to:
  /// **'Earned on {date}'**
  String badgeEarnedOn(String date);

  /// No description provided for @badgeProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} training days'**
  String badgeProgress(int done, int total);

  /// No description provided for @healthAppleHealth.
  ///
  /// In en, this message translates to:
  /// **'Apple Health'**
  String get healthAppleHealth;

  /// No description provided for @healthHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Health Connect'**
  String get healthHealthConnect;

  /// No description provided for @healthIntro.
  ///
  /// In en, this message translates to:
  /// **'Save each day you train as a strength workout in {app}.'**
  String healthIntro(String app);

  /// No description provided for @healthSwitch.
  ///
  /// In en, this message translates to:
  /// **'Save my workouts'**
  String get healthSwitch;

  /// No description provided for @healthTimesNote.
  ///
  /// In en, this message translates to:
  /// **'PrimalLift does not time your sessions: a workout runs from your first to your last saved exercise of the day. Only today\'s training is saved, not past days.'**
  String get healthTimesNote;

  /// No description provided for @healthOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get healthOn;

  /// No description provided for @healthOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get healthOff;

  /// No description provided for @healthDenied.
  ///
  /// In en, this message translates to:
  /// **'{app} did not allow PrimalLift to save workouts. You can change this in {app}.'**
  String healthDenied(String app);

  /// No description provided for @healthNeedsInstall.
  ///
  /// In en, this message translates to:
  /// **'Install or update Health Connect to save your workouts.'**
  String get healthNeedsInstall;

  /// No description provided for @healthInstall.
  ///
  /// In en, this message translates to:
  /// **'Get Health Connect'**
  String get healthInstall;

  /// No description provided for @healthUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Not available on this phone.'**
  String get healthUnsupported;

  /// No description provided for @healthWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'PrimalLift workout'**
  String get healthWorkoutTitle;

  /// No description provided for @widgetProgress.
  ///
  /// In en, this message translates to:
  /// **'{days} / {goal} days this week'**
  String widgetProgress(int days, int goal);

  /// No description provided for @caloriesValue.
  ///
  /// In en, this message translates to:
  /// **'≈ {kcal} kcal'**
  String caloriesValue(String kcal);

  /// No description provided for @homeCaloriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Calories today'**
  String get homeCaloriesTitle;

  /// No description provided for @homeCaloriesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log a workout to see the calories you burn.'**
  String get homeCaloriesEmpty;

  /// No description provided for @homeCaloriesFromWatch.
  ///
  /// In en, this message translates to:
  /// **'From your watch'**
  String get homeCaloriesFromWatch;

  /// No description provided for @homeCaloriesFromPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone activity + workout estimate'**
  String get homeCaloriesFromPhone;

  /// No description provided for @homeCaloriesEstimate.
  ///
  /// In en, this message translates to:
  /// **'Workout estimate'**
  String get homeCaloriesEstimate;

  /// No description provided for @homeCaloriesNeedWeight.
  ///
  /// In en, this message translates to:
  /// **'Add your weight to estimate the calories of your workouts.'**
  String get homeCaloriesNeedWeight;

  /// No description provided for @homeCaloriesAddWeight.
  ///
  /// In en, this message translates to:
  /// **'Add my weight'**
  String get homeCaloriesAddWeight;

  /// No description provided for @homeCaloriesConnect.
  ///
  /// In en, this message translates to:
  /// **'Count your whole day with {app}.'**
  String homeCaloriesConnect(String app);

  /// No description provided for @homeCaloriesConnectAction.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get homeCaloriesConnectAction;

  /// No description provided for @healthWorkoutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get healthWorkoutsTitle;

  /// No description provided for @healthCaloriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get healthCaloriesTitle;

  /// No description provided for @healthCaloriesSwitch.
  ///
  /// In en, this message translates to:
  /// **'Show my calories on Home'**
  String get healthCaloriesSwitch;

  /// No description provided for @healthCaloriesNote.
  ///
  /// In en, this message translates to:
  /// **'PrimalLift reads today\'s active calories and steps from {app}. If a watch recorded them, its count is used. Otherwise your phone\'s activity is added to an estimate of your workout. Nothing is stored or sent.'**
  String healthCaloriesNote(String app);

  /// No description provided for @healthCaloriesDenied.
  ///
  /// In en, this message translates to:
  /// **'{app} did not allow PrimalLift to read your calories. You can change this in {app}.'**
  String healthCaloriesDenied(String app);

  /// No description provided for @summaryCalories.
  ///
  /// In en, this message translates to:
  /// **'Calories (estimate)'**
  String get summaryCalories;

  /// No description provided for @updateTitle.
  ///
  /// In en, this message translates to:
  /// **'A new version is available'**
  String get updateTitle;

  /// No description provided for @updateVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version} is ready to install.'**
  String updateVersion(String version);

  /// No description provided for @updateWhatsNew.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get updateWhatsNew;

  /// No description provided for @updateLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateLater;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateNow;

  /// No description provided for @libraryMineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Programs and routines you built.'**
  String get libraryMineSubtitle;

  /// No description provided for @customProgramsTitle.
  ///
  /// In en, this message translates to:
  /// **'My programs'**
  String get customProgramsTitle;

  /// No description provided for @customProgramsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Group your routines into a program'**
  String get customProgramsEmptyTitle;

  /// No description provided for @customProgramsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Put several routines together, like Day A, Day B and Day C, to keep them as one plan.'**
  String get customProgramsEmptyBody;

  /// No description provided for @customProgramsCreate.
  ///
  /// In en, this message translates to:
  /// **'Create a program'**
  String get customProgramsCreate;

  /// No description provided for @customProgramRoutineCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 routine} other{{count} routines}}'**
  String customProgramRoutineCount(int count);

  /// No description provided for @customProgramNotFound.
  ///
  /// In en, this message translates to:
  /// **'This program doesn\'t exist anymore.'**
  String get customProgramNotFound;

  /// No description provided for @customProgramTapRoutine.
  ///
  /// In en, this message translates to:
  /// **'Tap a routine to see its exercises.'**
  String get customProgramTapRoutine;

  /// No description provided for @customProgramNoRoutinesLeft.
  ///
  /// In en, this message translates to:
  /// **'This program has no routines anymore. Edit it to add some.'**
  String get customProgramNoRoutinesLeft;

  /// No description provided for @customProgramDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete program'**
  String get customProgramDelete;

  /// No description provided for @customProgramDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this program?'**
  String get customProgramDeleteTitle;

  /// No description provided for @customProgramDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Only the program is deleted. Its routines and your logged workouts are kept.'**
  String get customProgramDeleteBody;

  /// No description provided for @customProgramNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New program'**
  String get customProgramNewTitle;

  /// No description provided for @customProgramEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit program'**
  String get customProgramEditTitle;

  /// No description provided for @customProgramNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Program name'**
  String get customProgramNameLabel;

  /// No description provided for @customProgramNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 3-day split'**
  String get customProgramNameHint;

  /// No description provided for @customProgramRoutinesTitle.
  ///
  /// In en, this message translates to:
  /// **'Routines'**
  String get customProgramRoutinesTitle;

  /// No description provided for @customProgramNoRoutines.
  ///
  /// In en, this message translates to:
  /// **'No routines yet. Add the routines that make up this program.'**
  String get customProgramNoRoutines;

  /// No description provided for @customProgramEditHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the handle to change the order.'**
  String get customProgramEditHint;

  /// No description provided for @customProgramAddRoutines.
  ///
  /// In en, this message translates to:
  /// **'Add routines'**
  String get customProgramAddRoutines;

  /// No description provided for @customProgramFull.
  ///
  /// In en, this message translates to:
  /// **'A program holds up to {count} routines.'**
  String customProgramFull(int count);

  /// No description provided for @customProgramSaved.
  ///
  /// In en, this message translates to:
  /// **'Program saved.'**
  String get customProgramSaved;

  /// No description provided for @customProgramSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the program. Try again.'**
  String get customProgramSaveError;

  /// No description provided for @customProgramDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Your changes to this program are not saved yet.'**
  String get customProgramDiscardBody;

  /// No description provided for @routinePickerNone.
  ///
  /// In en, this message translates to:
  /// **'You have no routines yet. Create one first, then add it here.'**
  String get routinePickerNone;

  /// No description provided for @routinePickerAllAdded.
  ///
  /// In en, this message translates to:
  /// **'All your routines are already in this program.'**
  String get routinePickerAllAdded;

  /// No description provided for @routinePickerAdd.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Add} =1{Add 1 routine} other{Add {count} routines}}'**
  String routinePickerAdd(int count);

  /// No description provided for @shareProgram.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareProgram;

  /// No description provided for @shareGuestTitle.
  ///
  /// In en, this message translates to:
  /// **'Create an account to share'**
  String get shareGuestTitle;

  /// No description provided for @shareGuestBody.
  ///
  /// In en, this message translates to:
  /// **'Sharing puts a copy of your program online, so it needs an account. It\'s free, and your data is kept.'**
  String get shareGuestBody;

  /// No description provided for @shareGuestCreate.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get shareGuestCreate;

  /// No description provided for @shareDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Share this program'**
  String get shareDialogTitle;

  /// No description provided for @shareDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Anyone with the code can see this program: its name, routines, exercises and targets. Your workouts and profile are never shared.'**
  String get shareDialogBody;

  /// No description provided for @shareDialogChanged.
  ///
  /// In en, this message translates to:
  /// **'You changed this program since you shared it. Sharing makes a new code, and the old code stops working.'**
  String get shareDialogChanged;

  /// No description provided for @shareNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name shown with the program (optional)'**
  String get shareNameLabel;

  /// No description provided for @shareMessage.
  ///
  /// In en, this message translates to:
  /// **'Here is my workout program \"{name}\" on PrimalLift.\nIn the app, open Library, tap \"Add from code\" and enter: {code}'**
  String shareMessage(String name, String code);

  /// No description provided for @shareMessageWithLink.
  ///
  /// In en, this message translates to:
  /// **'Here is my workout program \"{name}\" on PrimalLift.\nOpen it: {link}\nOr in the app, open Library, tap \"Add from code\" and enter: {code}'**
  String shareMessageWithLink(String name, String link, String code);

  /// No description provided for @shareError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share. Check your connection and try again.'**
  String get shareError;

  /// No description provided for @shareStatus.
  ///
  /// In en, this message translates to:
  /// **'Shared · code {code}'**
  String shareStatus(String code);

  /// No description provided for @shareStatusHint.
  ///
  /// In en, this message translates to:
  /// **'People enter this code in Library > Add from code.'**
  String get shareStatusHint;

  /// No description provided for @shareCopyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get shareCopyCode;

  /// No description provided for @shareCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied.'**
  String get shareCodeCopied;

  /// No description provided for @shareSendAgain.
  ///
  /// In en, this message translates to:
  /// **'Send again'**
  String get shareSendAgain;

  /// No description provided for @shareStop.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing'**
  String get shareStop;

  /// No description provided for @shareStopTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing this program?'**
  String get shareStopTitle;

  /// No description provided for @shareStopBody.
  ///
  /// In en, this message translates to:
  /// **'The code stops working. People who already added the program keep their copy.'**
  String get shareStopBody;

  /// No description provided for @shareStopError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t stop sharing. Check your connection and try again.'**
  String get shareStopError;

  /// No description provided for @addFromCode.
  ///
  /// In en, this message translates to:
  /// **'Add from code'**
  String get addFromCode;

  /// No description provided for @addFromCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a shared program'**
  String get addFromCodeTitle;

  /// No description provided for @addFromCodeBody.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-character code you received.'**
  String get addFromCodeBody;

  /// No description provided for @addFromCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get addFromCodeLabel;

  /// No description provided for @addFromCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'A code has 6 letters and digits.'**
  String get addFromCodeInvalid;

  /// No description provided for @addFromCodeOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get addFromCodeOpen;

  /// No description provided for @sharedTitle.
  ///
  /// In en, this message translates to:
  /// **'Shared program'**
  String get sharedTitle;

  /// No description provided for @sharedBy.
  ///
  /// In en, this message translates to:
  /// **'Shared by {name}'**
  String sharedBy(String name);

  /// No description provided for @sharedIntro.
  ///
  /// In en, this message translates to:
  /// **'Adding it copies these routines into your library. You can change them as you like.'**
  String get sharedIntro;

  /// No description provided for @sharedNotFound.
  ///
  /// In en, this message translates to:
  /// **'No program found for this code. Check it with the person who sent it.'**
  String get sharedNotFound;

  /// No description provided for @sharedLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the program. Check your connection.'**
  String get sharedLoadError;

  /// No description provided for @sharedRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get sharedRetry;

  /// No description provided for @sharedAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to my library'**
  String get sharedAdd;

  /// No description provided for @sharedAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to your library.'**
  String get sharedAdded;

  /// No description provided for @sharedAddError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add the program. Try again.'**
  String get sharedAddError;

  /// No description provided for @programAmateur.
  ///
  /// In en, this message translates to:
  /// **'Amateur'**
  String get programAmateur;

  /// No description provided for @programAmateurTagline.
  ///
  /// In en, this message translates to:
  /// **'Your very first program'**
  String get programAmateurTagline;

  /// No description provided for @programAmateurDescription.
  ///
  /// In en, this message translates to:
  /// **'Made for your first weeks in the gym: three short full-body sessions a week, mostly on machines that guide the movement. Two sessions, A and B, alternate with a rest day in between.'**
  String get programAmateurDescription;

  /// No description provided for @dayAmateurA.
  ///
  /// In en, this message translates to:
  /// **'Day A'**
  String get dayAmateurA;

  /// No description provided for @dayAmateurB.
  ///
  /// In en, this message translates to:
  /// **'Day B'**
  String get dayAmateurB;

  /// No description provided for @dayShortAmateurA.
  ///
  /// In en, this message translates to:
  /// **'A'**
  String get dayShortAmateurA;

  /// No description provided for @dayShortAmateurB.
  ///
  /// In en, this message translates to:
  /// **'B'**
  String get dayShortAmateurB;

  /// No description provided for @homeCardNoProgram.
  ///
  /// In en, this message translates to:
  /// **'No program'**
  String get homeCardNoProgram;

  /// No description provided for @homeCardNoProgramBody.
  ///
  /// In en, this message translates to:
  /// **'Log any exercise, freely'**
  String get homeCardNoProgramBody;

  /// No description provided for @homeCardAmateur.
  ///
  /// In en, this message translates to:
  /// **'Amateur'**
  String get homeCardAmateur;

  /// No description provided for @homeCardAmateurBody.
  ///
  /// In en, this message translates to:
  /// **'Your very first program'**
  String get homeCardAmateurBody;

  /// No description provided for @homeCardHomeWorkoutBody.
  ///
  /// In en, this message translates to:
  /// **'Train with what you have'**
  String get homeCardHomeWorkoutBody;

  /// No description provided for @homeCardCreateProgram.
  ///
  /// In en, this message translates to:
  /// **'Create program'**
  String get homeCardCreateProgram;

  /// No description provided for @homeCardCreateProgramBody.
  ///
  /// In en, this message translates to:
  /// **'Build your own plan'**
  String get homeCardCreateProgramBody;

  /// No description provided for @exploreTabPrograms.
  ///
  /// In en, this message translates to:
  /// **'Programs'**
  String get exploreTabPrograms;

  /// No description provided for @exploreTabExercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get exploreTabExercises;

  /// No description provided for @exploreMuscleGroups.
  ///
  /// In en, this message translates to:
  /// **'Muscle groups'**
  String get exploreMuscleGroups;

  /// No description provided for @exploreAllExercises.
  ///
  /// In en, this message translates to:
  /// **'All exercises'**
  String get exploreAllExercises;

  /// No description provided for @exerciseTabAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get exerciseTabAbout;

  /// No description provided for @exerciseTabHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get exerciseTabHistory;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No sets logged for this exercise yet. Log it and every session shows up here.'**
  String get historyEmpty;

  /// No description provided for @historySetHeader.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get historySetHeader;

  /// No description provided for @historyWeightRepsHeader.
  ///
  /// In en, this message translates to:
  /// **'Weight × reps'**
  String get historyWeightRepsHeader;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
