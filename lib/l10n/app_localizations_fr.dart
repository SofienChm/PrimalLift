// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'PrimalLift';

  @override
  String get welcomeTitle => 'Entraîne-toi plus fort.\nSuis ta progression.';

  @override
  String get welcomeSubtitle =>
      'Enregistre tes séances, suis tes progrès et bats de nouveaux records.';

  @override
  String get getStarted => 'Commencer';

  @override
  String get continueAsGuest => 'Continuer en invité';

  @override
  String get signIn => 'Se connecter';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get passwordResetSent => 'E-mail de réinitialisation envoyé.';

  @override
  String get haveAccountSignIn => 'Déjà un compte ? Se connecter';

  @override
  String get noAccountSignUp => 'Pas encore de compte ? En créer un';

  @override
  String get navHome => 'Accueil';

  @override
  String get navExplore => 'Explorer';

  @override
  String get navWorkout => 'Séance';

  @override
  String get navLibrary => 'Bibliothèque';

  @override
  String get navYou => 'Toi';

  @override
  String get comingSoon => 'Bientôt disponible';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get save => 'Enregistrer';

  @override
  String get editProfile => 'Modifier le profil';

  @override
  String get profileSaved => 'Profil enregistré.';

  @override
  String get guestLabel => 'Invité';

  @override
  String get athleteFallback => 'Athlète';

  @override
  String get guestCardTitle => 'Sauvegarde ta progression';

  @override
  String get fieldName => 'Nom';

  @override
  String get fieldGender => 'Genre';

  @override
  String get fieldBirthDate => 'Date de naissance';

  @override
  String get fieldHeight => 'Taille';

  @override
  String get fieldWeight => 'Poids';

  @override
  String get fieldAge => 'Âge';

  @override
  String get fieldGoal => 'Ton objectif';

  @override
  String get errorHeight => 'Saisis une taille entre 50 et 260 cm.';

  @override
  String get errorWeight => 'Saisis un poids valide.';

  @override
  String get genderMale => 'Homme';

  @override
  String get genderFemale => 'Femme';

  @override
  String get genderOther => 'Autre';

  @override
  String get genderPreferNotToSay => 'Je préfère ne pas dire';

  @override
  String get goalBuildMuscle => 'Prendre du muscle';

  @override
  String get goalLoseFat => 'Perdre du gras';

  @override
  String get goalGetStronger => 'Gagner en force';

  @override
  String get goalStayActive => 'Rester actif';

  @override
  String get sectionPreferences => 'Préférences';

  @override
  String get sectionPrivacy => 'Confidentialité';

  @override
  String get sectionAccount => 'Compte';

  @override
  String get unitsTitle => 'Unité de poids';

  @override
  String get languageTitle => 'Langue';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get appearanceTitle => 'Apparence';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeLight => 'Clair';

  @override
  String get analyticsTitle => 'Statistiques d\'utilisation';

  @override
  String get analyticsSubtitle =>
      'Partage des données d\'usage anonymes pour nous aider à améliorer l\'app.';

  @override
  String get crashTitle => 'Rapports de plantage';

  @override
  String get crashSubtitle =>
      'Envoie des rapports anonymes pour nous aider à corriger les bugs.';

  @override
  String get guestSession => 'Session invité';

  @override
  String get guestBanner =>
      'Tes données sont enregistrées uniquement sur cet appareil. Crée un compte pour les sauvegarder et les synchroniser.';

  @override
  String get errorInvalidEmail => 'Saisis une adresse e-mail valide.';

  @override
  String get errorWrongCredentials => 'E-mail ou mot de passe incorrect.';

  @override
  String get errorEmailInUse =>
      'Cet e-mail est déjà utilisé par un autre compte.';

  @override
  String get errorWeakPassword =>
      'Le mot de passe doit contenir au moins 6 caractères.';

  @override
  String get errorNetwork =>
      'Pas de connexion. Vérifie ton internet et réessaie.';

  @override
  String get errorTooManyRequests => 'Trop de tentatives. Réessaie plus tard.';

  @override
  String get errorUnknown => 'Une erreur est survenue. Réessaie.';

  @override
  String get muscleChest => 'Pectoraux';

  @override
  String get muscleBack => 'Dos';

  @override
  String get muscleShoulders => 'Épaules';

  @override
  String get muscleBiceps => 'Biceps';

  @override
  String get muscleTriceps => 'Triceps';

  @override
  String get muscleAbs => 'Abdos';

  @override
  String get muscleQuadriceps => 'Quadriceps';

  @override
  String get muscleHamstrings => 'Ischios';

  @override
  String get muscleGlutes => 'Fessiers';

  @override
  String get muscleCalves => 'Mollets';

  @override
  String get muscleForearms => 'Avant-bras';

  @override
  String get muscleNeck => 'Cou';

  @override
  String get muscleCardio => 'Cardio';

  @override
  String get exercisesEmpty => 'Aucun exercice pour ce muscle pour l\'instant.';

  @override
  String get exercisesLoadError =>
      'Impossible de charger les exercices. Réessaie.';

  @override
  String get logTitle => 'Enregistrer les séries';

  @override
  String get logSet => 'Série';

  @override
  String get logReps => 'Rép.';

  @override
  String get logAddSet => 'Ajouter une série';

  @override
  String logRemoveSet(int index) {
    return 'Supprimer la série $index';
  }

  @override
  String get logSave => 'Enregistrer';

  @override
  String get logSaved => 'Séance enregistrée';

  @override
  String get logSaveError => 'Impossible d’enregistrer. Réessayez.';

  @override
  String logLastTime(String date) {
    return 'La dernière fois · $date';
  }

  @override
  String get logFirstTime =>
      'Première fois sur cet exercice. Saisissez le poids et les répétitions de chaque série.';

  @override
  String get logBodyweightHint =>
      'Laissez le poids vide pour le poids du corps.';

  @override
  String logSetSummary(String weight, String unit, int reps) {
    return '$weight $unit × $reps';
  }

  @override
  String get logFutureDay =>
      'Impossible d’enregistrer une séance sur un jour futur.';

  @override
  String get logDiscardTitle => 'Abandonner les modifications ?';

  @override
  String get logDiscardBody =>
      'Vos séries sur cet écran ne sont pas encore enregistrées.';

  @override
  String get logDiscard => 'Abandonner';

  @override
  String get logKeepEditing => 'Continuer';

  @override
  String get dayLogToday => 'Séance du jour';

  @override
  String dayLogTitle(String date) {
    return 'Séance · $date';
  }

  @override
  String get dayLogEmpty =>
      'Rien d’enregistré ce jour-là. Choisissez un exercice ci-dessous pour commencer.';

  @override
  String dayLogSummary(int count, String best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séries',
      one: '1 série',
    );
    return '$_temp0 · max $best';
  }

  @override
  String get pickDate => 'Choisir une date';

  @override
  String get exploreSubtitle =>
      'Choisissez un plan et suivez-le semaine après semaine.';

  @override
  String get programFullBody => 'Full Body';

  @override
  String get programUpperLower => 'Haut / Bas';

  @override
  String get programPushPullLegs => 'Push Pull Legs';

  @override
  String get programFullBodyTagline => 'Tout le corps, trois fois par semaine';

  @override
  String get programUpperLowerTagline =>
      'Haut et bas du corps sur des jours séparés';

  @override
  String get programPushPullLegsTagline =>
      'Poussée, tirage et jambes, deux fois par semaine';

  @override
  String get programFullBodyDescription =>
      'Chaque séance fait travailler les jambes, les pectoraux, le dos et les épaules. Deux séances, A et B, alternent avec un jour de repos entre les deux. Une façon simple de commencer si vous débutez en salle.';

  @override
  String get programUpperLowerDescription =>
      'Deux séances haut du corps et deux séances bas du corps par semaine. Chaque groupe musculaire travaille deux fois par semaine, avec des séances plus courtes qu’en full body.';

  @override
  String get programPushPullLegsDescription =>
      'Les jours de poussée travaillent pectoraux, épaules et triceps. Les jours de tirage travaillent le dos et les biceps. Les jours jambes travaillent le bas du corps. Six séances par semaine, quand l’entraînement est déjà une habitude.';

  @override
  String get dayFullBodyA => 'Full Body A';

  @override
  String get dayFullBodyB => 'Full Body B';

  @override
  String get dayUpper => 'Haut du corps';

  @override
  String get dayLower => 'Bas du corps';

  @override
  String get dayPush => 'Poussée';

  @override
  String get dayPull => 'Tirage';

  @override
  String get dayLegs => 'Jambes';

  @override
  String get dayShortFullBodyA => 'A';

  @override
  String get dayShortFullBodyB => 'B';

  @override
  String get dayShortUpper => 'Haut';

  @override
  String get dayShortLower => 'Bas';

  @override
  String get dayShortPush => 'Pous.';

  @override
  String get dayShortPull => 'Tir.';

  @override
  String get dayShortLegs => 'Jamb.';

  @override
  String get levelBeginner => 'Débutant';

  @override
  String get levelIntermediate => 'Intermédiaire';

  @override
  String programDaysPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours / semaine',
      one: '1 jour / semaine',
    );
    return '$_temp0';
  }

  @override
  String programExerciseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercices',
      one: '1 exercice',
    );
    return '$_temp0';
  }

  @override
  String get programWeekTitle => 'Votre semaine';

  @override
  String get programSessionsTitle => 'Séances';

  @override
  String get programRestDay => 'Repos';

  @override
  String programTargetReps(int sets, int min, int max) {
    return '$sets × $min–$max répétitions';
  }

  @override
  String programTargetRepsFixed(int sets, int reps) {
    return '$sets × $reps répétitions';
  }

  @override
  String programTargetSeconds(int sets, int seconds) {
    return '$sets × $seconds s';
  }

  @override
  String get programTapToLog =>
      'Touchez un exercice pour enregistrer vos séries du jour.';

  @override
  String get programNotFound => 'Ce programme n’existe pas.';

  @override
  String programOpen(String name) {
    return 'Ouvrir $name';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get programStart => 'Commencer ce programme';

  @override
  String get programStop => 'Arrêter ce programme';

  @override
  String get programActive => 'Programme en cours';

  @override
  String get programStarted =>
      'Programme lancé. La séance du jour est sur l’accueil.';

  @override
  String programSince(String date) {
    return 'Depuis le $date';
  }

  @override
  String get programSwitchTitle => 'Changer de programme ?';

  @override
  String programSwitchBody(String name) {
    return 'Vous suivez $name. Commencer celui-ci le remplace. Vos séances enregistrées sont conservées.';
  }

  @override
  String get programSwitch => 'Changer';

  @override
  String get programStopTitle => 'Arrêter ce programme ?';

  @override
  String get programStopBody =>
      'L’accueil n’affichera plus de séance prévue. Vos séances enregistrées sont conservées.';

  @override
  String homeGreeting(String name) {
    return 'Salut, $name';
  }

  @override
  String get homeToday => 'Aujourd’hui';

  @override
  String homeSessionProgress(int done, int total) {
    return '$done sur $total faits';
  }

  @override
  String get homeSessionComplete => 'Séance terminée. Bravo !';

  @override
  String get homeRestDay => 'Jour de repos';

  @override
  String get homeRestBody => 'Aucune séance prévue aujourd’hui.';

  @override
  String homeNextSession(String session, String day) {
    return 'Prochaine : $session · $day';
  }

  @override
  String get homeNoProgramTitle => 'Suivez un programme';

  @override
  String get homeNoProgramBody =>
      'Choisissez un plan et la séance de chaque jour apparaîtra ici.';

  @override
  String get homeBrowsePrograms => 'Voir les programmes';

  @override
  String get homeWeekTitle => 'Cette semaine';

  @override
  String get homeStatWorkouts => 'Séances';

  @override
  String get homeStatSets => 'Séries';

  @override
  String get homeStatVolume => 'Volume';

  @override
  String homeDayDone(String day) {
    return '$day : fait';
  }

  @override
  String homeDayPlanned(String day) {
    return '$day : prévu';
  }

  @override
  String homeDayEmpty(String day) {
    return '$day : rien';
  }

  @override
  String logSetDone(int index) {
    return 'Série $index faite';
  }

  @override
  String get restTitle => 'Minuteur de repos';

  @override
  String get restLabel => 'Repos';

  @override
  String get restOver => 'Repos terminé';

  @override
  String get restSkip => 'Passer';

  @override
  String get restClose => 'Fermer';

  @override
  String get restLess => 'Retirer 15 secondes';

  @override
  String get restMore => 'Ajouter 15 secondes';

  @override
  String restNotifBody(String exercise) {
    return 'C’est l’heure de votre prochaine série de $exercise.';
  }

  @override
  String get restAlertsTitle => 'Être averti à la fin du repos ?';

  @override
  String get restAlertsBody =>
      'Si vous quittez l’app pendant un repos, PrimalLift peut vous envoyer une notification quand c’est l’heure de la série suivante. Vous pourrez changer cela plus tard dans les réglages du téléphone.';

  @override
  String get restAlertsAllow => 'Autoriser';

  @override
  String get restAlertsNotNow => 'Plus tard';

  @override
  String get restSettingSubtitle => 'Repos par défaut entre les séries';

  @override
  String get prBadge => 'Record';

  @override
  String get prLabel => 'Record personnel';

  @override
  String get logSavedPr => 'Enregistré. Nouveau record personnel ! 🏆';

  @override
  String get summaryTitle => 'Résumé de la séance';

  @override
  String get summaryButton => 'Résumé';

  @override
  String get summaryExercises => 'Exercices';

  @override
  String get summarySets => 'Séries';

  @override
  String get summaryReps => 'Répétitions';

  @override
  String get summaryVolume => 'Volume';

  @override
  String get summaryRecords => 'Records personnels';

  @override
  String get summaryExercisesTitle => 'Exercices';

  @override
  String get summaryPrWeight => 'Charge la plus lourde';

  @override
  String get summaryPrReps => 'Plus de répétitions';

  @override
  String summaryPrWas(String set) {
    return 'Avant : $set';
  }

  @override
  String get summaryTrendFirst => 'Première fois';

  @override
  String get summaryTrendSame => 'Comme la dernière fois';

  @override
  String summaryTrendUp(int percent) {
    return '+$percent % vs dernière fois';
  }

  @override
  String summaryTrendDown(int percent) {
    return '−$percent % vs dernière fois';
  }

  @override
  String get summaryTrendUpNoPercent => 'En hausse vs dernière fois';

  @override
  String summaryLineVolume(int count, String volume, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séries',
      one: '1 série',
    );
    return '$_temp0 · $volume $unit';
  }

  @override
  String summaryLineReps(int count, int reps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séries',
      one: '1 série',
    );
    return '$_temp0 · $reps rép.';
  }

  @override
  String get summaryEmpty => 'Rien d’enregistré ce jour-là.';

  @override
  String get summaryDone => 'Terminé';

  @override
  String get progressTitle => 'Progression';

  @override
  String get progressMetricBestWeight => 'Meilleure charge';

  @override
  String get progressMetricVolume => 'Volume';

  @override
  String get progressMetricBestReps => 'Max de rép.';

  @override
  String get progressMetricTotalReps => 'Total rép.';

  @override
  String get progressRange1m => '1 mois';

  @override
  String get progressRange3m => '3 mois';

  @override
  String get progressRangeAll => 'Tout';

  @override
  String get progressEmpty =>
      'Enregistrez cet exercice sur au moins deux jours pour voir votre progression.';

  @override
  String get progressRangeEmpty =>
      'Pas assez de séances sur cette période. Essayez-en une plus longue.';

  @override
  String progressChange(String change, String date) {
    return '$change depuis le $date';
  }

  @override
  String progressRepsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rép.',
      one: '1 rép.',
    );
    return '$_temp0';
  }

  @override
  String progressChartLabel(String metric, String first, String last) {
    return 'Graphique $metric, de $first à $last';
  }

  @override
  String overloadAddWeight(int reps, String weight) {
    return 'Vous avez fait $reps répétitions à chaque série la dernière fois. Essayez $weight aujourd’hui.';
  }

  @override
  String overloadMoreReps(String weight) {
    return 'Visez une répétition de plus par série à $weight.';
  }

  @override
  String get overloadMoreRepsBodyweight =>
      'Visez une répétition de plus par série que la dernière fois.';

  @override
  String get homeWorkoutTitle => 'Entraînement à la maison';

  @override
  String get equipmentPickerTitle => 'Qu’avez-vous chez vous ?';

  @override
  String get equipmentPickerBody =>
      'Choisissez tout ce que vous avez. Nous afficherons les exercices que vous pouvez faire avec.';

  @override
  String get equipmentNone => 'Sans matériel';

  @override
  String get equipmentDumbbells => 'Haltères';

  @override
  String get equipmentResistanceBands => 'Élastiques';

  @override
  String get equipmentKettlebell => 'Kettlebell';

  @override
  String get equipmentPullUpBar => 'Barre de traction';

  @override
  String get equipmentBench => 'Banc ou chaise';

  @override
  String get equipmentGym => 'Machines de salle';

  @override
  String get equipmentSave => 'Voir mes exercices';

  @override
  String get equipmentEditTitle => 'Votre matériel';

  @override
  String get equipmentChange => 'Modifier';

  @override
  String get homeWorkoutEmpty =>
      'Aucun exercice pour ce muscle avec votre matériel.';

  @override
  String get exerciseVideoPlay => 'Lire la vidéo tutoriel';

  @override
  String get exerciseVideoPause => 'Mettre la vidéo en pause';

  @override
  String get exerciseVideoError => 'Impossible de lire la vidéo.';

  @override
  String get profilePhotoChange => 'Changer la photo de profil';

  @override
  String get profilePhotoTake => 'Prendre une photo';

  @override
  String get profilePhotoGallery => 'Choisir dans la galerie';

  @override
  String get profilePhotoRemove => 'Supprimer la photo';

  @override
  String get profilePhotoError =>
      'Impossible d’obtenir la photo. Vérifiez que PrimalLift peut accéder à l’appareil photo et aux photos dans les réglages du téléphone.';

  @override
  String get exportDataTitle => 'Exporter mes données';

  @override
  String get exportDataSubtitle =>
      'Recevez une copie de tout ce que vous avez enregistré';

  @override
  String get exportDataError => 'Impossible d’exporter vos données. Réessayez.';

  @override
  String get privacyPolicyTitle => 'Politique de confidentialité';

  @override
  String get termsTitle => 'Conditions d’utilisation';

  @override
  String get linkOpenError => 'Impossible d’ouvrir la page.';

  @override
  String get deleteAccountTitle => 'Supprimer le compte';

  @override
  String get deleteAccountBody =>
      'Votre compte et tout son contenu seront définitivement supprimés : séances, profil et réglages, sur ce téléphone et dans le cloud. Cette action est irréversible.';

  @override
  String get deleteAccountGuestBody =>
      'Tout ce que vous avez enregistré sur ce téléphone sera définitivement supprimé : séances, profil et réglages. Cette action est irréversible.';

  @override
  String get deleteAccountExportHint =>
      'Vous voulez une copie avant ? Utilisez Exporter mes données.';

  @override
  String get deleteAccountPassword => 'Votre mot de passe';

  @override
  String get deleteAccountConfirm => 'Supprimer';

  @override
  String get errorRecentLogin => 'Saisissez à nouveau votre mot de passe.';

  @override
  String get librarySearchHint => 'Rechercher un exercice';

  @override
  String get librarySearchClear => 'Effacer la recherche';

  @override
  String get librarySearchEmpty =>
      'Aucun exercice ne correspond à votre recherche.';

  @override
  String get exerciseMuscles => 'Muscles sollicités';

  @override
  String get exerciseEquipment => 'Matériel';

  @override
  String get exerciseBodyweight => 'Poids du corps';

  @override
  String get exerciseSteps => 'Exécution';

  @override
  String get exerciseTips => 'Conseils';

  @override
  String get exerciseNoGuide =>
      'Les instructions de cet exercice arrivent bientôt.';

  @override
  String get exerciseLogThis => 'Enregistrer cet exercice';

  @override
  String get routinesTitle => 'Mes routines';

  @override
  String get routinesNew => 'Nouvelle';

  @override
  String get routinesEmptyTitle => 'Créez votre propre séance';

  @override
  String get routinesEmptyBody =>
      'Choisissez vos exercices, réglez les séries et les répétitions, et utilisez-la à chaque entraînement.';

  @override
  String get routinesCreate => 'Créer une routine';

  @override
  String get routineNotFound => 'Cette routine n\'existe plus.';

  @override
  String get routineTapToLog =>
      'Touchez un exercice pour noter les séries du jour.';

  @override
  String get routineEdit => 'Modifier';

  @override
  String get routineMore => 'Plus d\'options';

  @override
  String get routineDelete => 'Supprimer la routine';

  @override
  String get routineDeleteTitle => 'Supprimer cette routine ?';

  @override
  String get routineDeleteBody =>
      'Seule la routine est supprimée, et elle quitte vos programmes. Vos séances enregistrées sont conservées.';

  @override
  String get routineDeleteConfirm => 'Supprimer';

  @override
  String get routineNewTitle => 'Nouvelle routine';

  @override
  String get routineEditTitle => 'Modifier la routine';

  @override
  String get routineNameLabel => 'Nom de la routine';

  @override
  String get routineNameHint => 'ex. : Pectoraux et dos';

  @override
  String get routineExercisesTitle => 'Exercices';

  @override
  String get routineAddExercises => 'Ajouter des exercices';

  @override
  String get routineNoExercises =>
      'Aucun exercice pour l\'instant. Ajoutez-en pour créer votre routine.';

  @override
  String get routineEditHint =>
      'Touchez un exercice pour changer son objectif. Faites glisser la poignée pour réordonner.';

  @override
  String get routineSave => 'Enregistrer';

  @override
  String get routineSaved => 'Routine enregistrée.';

  @override
  String get routineSaveError =>
      'Impossible d\'enregistrer la routine. Réessayez.';

  @override
  String routineRemoveExercise(String name) {
    return 'Retirer $name';
  }

  @override
  String routineReorder(String name) {
    return 'Faire glisser pour déplacer $name';
  }

  @override
  String routineFull(int count) {
    return 'Une routine contient au plus $count exercices.';
  }

  @override
  String get routineDiscardBody =>
      'Les modifications de cette routine ne sont pas encore enregistrées.';

  @override
  String get routineSaveAsRoutine => 'Enregistrer comme ma routine';

  @override
  String get pickerSearchHint => 'Rechercher un exercice';

  @override
  String pickerAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ajouter $count exercices',
      one: 'Ajouter 1 exercice',
      zero: 'Ajouter',
    );
    return '$_temp0';
  }

  @override
  String get pickerAlreadyAdded => 'Déjà dans la routine';

  @override
  String get targetSets => 'Séries';

  @override
  String get targetReps => 'Répétitions';

  @override
  String get targetSeconds => 'Secondes';

  @override
  String get targetMinReps => 'Rép. min';

  @override
  String get targetMaxReps => 'Rép. max';

  @override
  String get targetHold => 'Maintien (secondes)';

  @override
  String get targetDone => 'OK';

  @override
  String targetDecrease(String label) {
    return 'Diminuer : $label';
  }

  @override
  String targetIncrease(String label) {
    return 'Augmenter : $label';
  }

  @override
  String homeGoalRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count jours pour atteindre votre objectif',
      one: 'Encore 1 jour pour atteindre votre objectif',
    );
    return '$_temp0';
  }

  @override
  String get homeGoalMet => 'Objectif de la semaine atteint !';

  @override
  String homeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semaines d\'affilée',
      one: '1 semaine d\'affilée',
    );
    return '$_temp0';
  }

  @override
  String get sectionTraining => 'Entraînement';

  @override
  String get weeklyGoalTitle => 'Objectif hebdomadaire';

  @override
  String weeklyGoalValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours par semaine',
      one: '1 jour par semaine',
    );
    return '$_temp0';
  }

  @override
  String get remindersTitle => 'Rappels d\'entraînement';

  @override
  String get remindersOff => 'Désactivés';

  @override
  String remindersSummary(String days, String time) {
    return '$days · $time';
  }

  @override
  String get remindersIntro =>
      'Recevez une notification les jours où vous prévoyez de vous entraîner. Les rappels restent sur ce téléphone.';

  @override
  String get remindersSwitch => 'Me rappeler de m\'entraîner';

  @override
  String get remindersDays => 'Jours';

  @override
  String get remindersTime => 'Heure';

  @override
  String get remindersNoDays => 'Choisissez au moins un jour.';

  @override
  String get remindersPermissionDenied =>
      'Les notifications sont bloquées pour PrimalLift. Autorisez-les dans les réglages du téléphone pour recevoir les rappels.';

  @override
  String get reminderNotificationTitle => 'C\'est l\'heure de s\'entraîner';

  @override
  String get reminderNotificationBody => 'Votre séance vous attend.';

  @override
  String get badgesTitle => 'Badges';

  @override
  String badgesSummary(int earned, int total) {
    return '$earned sur $total obtenus';
  }

  @override
  String get badgesIntro =>
      'Gagnez un badge chaque fois que vous atteignez un nombre de jours d\'entraînement. Un jour d\'entraînement est un jour avec au moins une série enregistrée.';

  @override
  String badgeWorkoutTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séances',
      one: 'Première séance',
    );
    return '$_temp0';
  }

  @override
  String badgeEarnedOn(String date) {
    return 'Obtenu le $date';
  }

  @override
  String badgeProgress(int done, int total) {
    return '$done / $total jours d\'entraînement';
  }

  @override
  String get healthAppleHealth => 'Apple Santé';

  @override
  String get healthHealthConnect => 'Santé Connect';

  @override
  String healthIntro(String app) {
    return 'Enregistrez chaque jour d\'entraînement comme une séance de musculation dans $app.';
  }

  @override
  String get healthSwitch => 'Enregistrer mes séances';

  @override
  String get healthTimesNote =>
      'PrimalLift ne chronomètre pas vos séances : une séance va de votre premier à votre dernier exercice enregistré de la journée. Seul l\'entraînement du jour est enregistré, pas les jours passés.';

  @override
  String get healthOn => 'Activé';

  @override
  String get healthOff => 'Désactivé';

  @override
  String healthDenied(String app) {
    return '$app n\'a pas autorisé PrimalLift à enregistrer des séances. Vous pouvez le modifier dans $app.';
  }

  @override
  String get healthNeedsInstall =>
      'Installez ou mettez à jour Santé Connect pour enregistrer vos séances.';

  @override
  String get healthInstall => 'Obtenir Santé Connect';

  @override
  String get healthUnsupported => 'Non disponible sur ce téléphone.';

  @override
  String get healthWorkoutTitle => 'Séance PrimalLift';

  @override
  String widgetProgress(int days, int goal) {
    return '$days / $goal jours cette semaine';
  }

  @override
  String caloriesValue(String kcal) {
    return '≈ $kcal kcal';
  }

  @override
  String get homeCaloriesTitle => 'Calories aujourd\'hui';

  @override
  String get homeCaloriesEmpty =>
      'Enregistrez une séance pour voir les calories dépensées.';

  @override
  String get homeCaloriesFromWatch => 'Depuis votre montre';

  @override
  String get homeCaloriesFromPhone =>
      'Activité du téléphone + estimation de la séance';

  @override
  String get homeCaloriesEstimate => 'Estimation de la séance';

  @override
  String get homeCaloriesNeedWeight =>
      'Ajoutez votre poids pour estimer les calories de vos séances.';

  @override
  String get homeCaloriesAddWeight => 'Ajouter mon poids';

  @override
  String homeCaloriesConnect(String app) {
    return 'Comptez toute votre journée avec $app.';
  }

  @override
  String get homeCaloriesConnectAction => 'Connecter';

  @override
  String get healthWorkoutsTitle => 'Séances';

  @override
  String get healthCaloriesTitle => 'Calories';

  @override
  String get healthCaloriesSwitch => 'Afficher mes calories sur l\'accueil';

  @override
  String healthCaloriesNote(String app) {
    return 'PrimalLift lit les calories actives et les pas du jour dans $app. Si une montre les a enregistrés, son total est utilisé. Sinon, l\'activité de votre téléphone est ajoutée à une estimation de votre séance. Rien n\'est conservé ni envoyé.';
  }

  @override
  String healthCaloriesDenied(String app) {
    return '$app n\'a pas autorisé PrimalLift à lire vos calories. Vous pouvez le modifier dans $app.';
  }

  @override
  String get summaryCalories => 'Calories (estimation)';

  @override
  String get updateTitle => 'Une nouvelle version est disponible';

  @override
  String updateVersion(String version) {
    return 'La version $version est prête à être installée.';
  }

  @override
  String get updateWhatsNew => 'Nouveautés';

  @override
  String get updateLater => 'Plus tard';

  @override
  String get updateNow => 'Mettre à jour';

  @override
  String get libraryMineSubtitle =>
      'Les programmes et routines que vous avez créés.';

  @override
  String get customProgramsTitle => 'Mes programmes';

  @override
  String get customProgramsEmptyTitle => 'Regroupez vos routines en programme';

  @override
  String get customProgramsEmptyBody =>
      'Réunissez plusieurs routines, comme Jour A, Jour B et Jour C, pour en faire un seul plan.';

  @override
  String get customProgramsCreate => 'Créer un programme';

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
  String get customProgramNotFound => 'Ce programme n\'existe plus.';

  @override
  String get customProgramTapRoutine =>
      'Touchez une routine pour voir ses exercices.';

  @override
  String get customProgramNoRoutinesLeft =>
      'Ce programme n\'a plus de routines. Modifiez-le pour en ajouter.';

  @override
  String get customProgramDelete => 'Supprimer le programme';

  @override
  String get customProgramDeleteTitle => 'Supprimer ce programme ?';

  @override
  String get customProgramDeleteBody =>
      'Seul le programme est supprimé. Ses routines et vos séances enregistrées sont conservées.';

  @override
  String get customProgramNewTitle => 'Nouveau programme';

  @override
  String get customProgramEditTitle => 'Modifier le programme';

  @override
  String get customProgramNameLabel => 'Nom du programme';

  @override
  String get customProgramNameHint => 'ex. Programme sur 3 jours';

  @override
  String get customProgramRoutinesTitle => 'Routines';

  @override
  String get customProgramNoRoutines =>
      'Aucune routine pour l\'instant. Ajoutez les routines qui composent ce programme.';

  @override
  String get customProgramEditHint =>
      'Faites glisser la poignée pour changer l\'ordre.';

  @override
  String get customProgramAddRoutines => 'Ajouter des routines';

  @override
  String customProgramFull(int count) {
    return 'Un programme contient jusqu\'à $count routines.';
  }

  @override
  String get customProgramSaved => 'Programme enregistré.';

  @override
  String get customProgramSaveError =>
      'Impossible d\'enregistrer le programme. Réessayez.';

  @override
  String get customProgramDiscardBody =>
      'Les modifications de ce programme ne sont pas encore enregistrées.';

  @override
  String get routinePickerNone =>
      'Vous n\'avez pas encore de routine. Créez-en une, puis ajoutez-la ici.';

  @override
  String get routinePickerAllAdded =>
      'Toutes vos routines sont déjà dans ce programme.';

  @override
  String routinePickerAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ajouter $count routines',
      one: 'Ajouter 1 routine',
      zero: 'Ajouter',
    );
    return '$_temp0';
  }

  @override
  String get shareProgram => 'Partager';

  @override
  String get shareGuestTitle => 'Créez un compte pour partager';

  @override
  String get shareGuestBody =>
      'Le partage met une copie de votre programme en ligne : il faut un compte. C\'est gratuit et vos données sont conservées.';

  @override
  String get shareGuestCreate => 'Créer un compte';

  @override
  String get shareDialogTitle => 'Partager ce programme';

  @override
  String get shareDialogBody =>
      'Toute personne ayant le code peut voir ce programme : son nom, ses routines, ses exercices et ses objectifs. Vos séances et votre profil ne sont jamais partagés.';

  @override
  String get shareDialogChanged =>
      'Vous avez modifié ce programme depuis son partage. Le partager crée un nouveau code, et l\'ancien ne fonctionne plus.';

  @override
  String get shareNameLabel => 'Nom affiché avec le programme (facultatif)';

  @override
  String shareMessage(String name, String code) {
    return 'Voici mon programme d\'entraînement « $name » sur PrimalLift.\nDans l\'app, ouvrez Bibliothèque, touchez « Ajouter avec un code » et saisissez : $code';
  }

  @override
  String shareMessageWithLink(String name, String link, String code) {
    return 'Voici mon programme d\'entraînement « $name » sur PrimalLift.\nOuvrez-le : $link\nOu dans l\'app, ouvrez Bibliothèque, touchez « Ajouter avec un code » et saisissez : $code';
  }

  @override
  String get shareError =>
      'Impossible de partager. Vérifiez votre connexion et réessayez.';

  @override
  String shareStatus(String code) {
    return 'Partagé · code $code';
  }

  @override
  String get shareStatusHint =>
      'Les gens saisissent ce code dans Bibliothèque > Ajouter avec un code.';

  @override
  String get shareCopyCode => 'Copier le code';

  @override
  String get shareCodeCopied => 'Code copié.';

  @override
  String get shareSendAgain => 'Renvoyer';

  @override
  String get shareStop => 'Arrêter le partage';

  @override
  String get shareStopTitle => 'Arrêter de partager ce programme ?';

  @override
  String get shareStopBody =>
      'Le code ne fonctionnera plus. Les personnes qui ont déjà ajouté le programme gardent leur copie.';

  @override
  String get shareStopError =>
      'Impossible d\'arrêter le partage. Vérifiez votre connexion et réessayez.';

  @override
  String get addFromCode => 'Ajouter avec un code';

  @override
  String get addFromCodeTitle => 'Ajouter un programme partagé';

  @override
  String get addFromCodeBody =>
      'Saisissez le code de 6 caractères que vous avez reçu.';

  @override
  String get addFromCodeLabel => 'Code';

  @override
  String get addFromCodeInvalid => 'Un code contient 6 lettres et chiffres.';

  @override
  String get addFromCodeOpen => 'Ouvrir';

  @override
  String get sharedTitle => 'Programme partagé';

  @override
  String sharedBy(String name) {
    return 'Partagé par $name';
  }

  @override
  String get sharedIntro =>
      'L\'ajouter copie ces routines dans votre bibliothèque. Vous pourrez les modifier comme vous voulez.';

  @override
  String get sharedNotFound =>
      'Aucun programme pour ce code. Vérifiez-le auprès de la personne qui vous l\'a envoyé.';

  @override
  String get sharedLoadError =>
      'Impossible de charger le programme. Vérifiez votre connexion.';

  @override
  String get sharedRetry => 'Réessayer';

  @override
  String get sharedAdd => 'Ajouter à ma bibliothèque';

  @override
  String get sharedAdded => 'Ajouté à votre bibliothèque.';

  @override
  String get sharedAddError => 'Impossible d\'ajouter le programme. Réessayez.';

  @override
  String get programAmateur => 'Amateur';

  @override
  String get programAmateurTagline => 'Votre tout premier programme';

  @override
  String get programAmateurDescription =>
      'Pensé pour vos premières semaines en salle : trois séances courtes du corps entier par semaine, surtout sur des machines qui guident le mouvement. Deux séances, A et B, alternent avec un jour de repos entre les deux.';

  @override
  String get dayAmateurA => 'Jour A';

  @override
  String get dayAmateurB => 'Jour B';

  @override
  String get dayShortAmateurA => 'A';

  @override
  String get dayShortAmateurB => 'B';

  @override
  String get homeCardNoProgram => 'Sans programme';

  @override
  String get homeCardNoProgramBody => 'Enregistrez librement';

  @override
  String get homeCardAmateur => 'Amateur';

  @override
  String get homeCardAmateurBody => 'Votre tout premier programme';

  @override
  String get homeCardHomeWorkoutBody => 'Avec ce que vous avez';

  @override
  String get homeCardCreateProgram => 'Créer un programme';

  @override
  String get homeCardCreateProgramBody => 'Votre plan sur mesure';

  @override
  String get exploreTabPrograms => 'Programmes';

  @override
  String get exploreTabExercises => 'Exercices';

  @override
  String get exploreMuscleGroups => 'Groupes musculaires';

  @override
  String get exploreAllExercises => 'Tous les exercices';

  @override
  String get exerciseTabAbout => 'À propos';

  @override
  String get exerciseTabHistory => 'Historique';

  @override
  String get historyEmpty =>
      'Aucune série enregistrée pour cet exercice. Enregistrez-le et chaque séance apparaîtra ici.';

  @override
  String get historySetHeader => 'Série';

  @override
  String get historyWeightRepsHeader => 'Poids × répétitions';
}
