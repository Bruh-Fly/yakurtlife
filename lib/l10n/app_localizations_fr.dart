// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'YakurtLife';

  @override
  String get navDiary => 'Journal';

  @override
  String get navRecipes => 'Recettes';

  @override
  String get navProfile => 'Profil';

  @override
  String get navPro => 'Pro';

  @override
  String get today => 'Aujourd’hui';

  @override
  String get yesterday => 'Hier';

  @override
  String get summary => 'Résumé';

  @override
  String get details => 'Détails';

  @override
  String get eaten => 'Consommé';

  @override
  String get remaining => 'Restant';

  @override
  String get burned => 'Brûlé';

  @override
  String get nutrition => 'Nutrition';

  @override
  String get more => 'Plus';

  @override
  String get breakfast => 'Petit-déjeuner';

  @override
  String get lunch => 'Déjeuner';

  @override
  String get dinner => 'Dîner';

  @override
  String get snacks => 'Collations';

  @override
  String get calories => 'Calories';

  @override
  String get protein => 'Protéines';

  @override
  String get carbs => 'Glucides';

  @override
  String get carbohydrates => 'Glucides';

  @override
  String get fat => 'Lipides';

  @override
  String get totalFat => 'Lipides totaux';

  @override
  String get kcal => 'kcal';

  @override
  String get kcalPerDay => 'kcal / jour';

  @override
  String get goal => 'Objectif';

  @override
  String get meals => 'Repas';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get saveChanges => 'Enregistrer';

  @override
  String get confirm => 'Confirmer';

  @override
  String get close => 'Fermer';

  @override
  String get retry => 'Réessayer';

  @override
  String get edit => 'Modifier';

  @override
  String get delete => 'Supprimer';

  @override
  String get add => 'Ajouter';

  @override
  String get apply => 'Appliquer';

  @override
  String get done => 'Terminé';

  @override
  String doneCount(int count) {
    return 'Terminé · $count ajoutés';
  }

  @override
  String get back => 'Retour';

  @override
  String get continueBtn => 'Continuer';

  @override
  String get getStarted => 'Commencer';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get update => 'Mettre à jour';

  @override
  String get search => 'Rechercher';

  @override
  String get camera => 'Caméra';

  @override
  String get barcode => 'Code-barres';

  @override
  String get voiceText => 'Voix/Texte';

  @override
  String get share => 'Partager';

  @override
  String get preparingShare => 'Préparation du partage…';

  @override
  String get errorTitle => 'Erreur';

  @override
  String get loadingEllipsis => 'Chargement…';

  @override
  String get notSignedIn => 'Non connecté';

  @override
  String get yes => 'Oui';

  @override
  String get other => 'Autre';

  @override
  String get stepsUnit => 'pas';

  @override
  String get daysUnit => 'jours';

  @override
  String get minUnit => 'min';

  @override
  String get cupsUnit => 'verres';

  @override
  String get activeStatus => 'Actif';

  @override
  String get disabledStatus => 'Désactivé';

  @override
  String get errorDefault =>
      'Un problème de connexion est survenu. Veuillez réessayer.';

  @override
  String get errorTimeout =>
      'Le serveur met trop de temps à répondre. Veuillez réessayer.';

  @override
  String get errorNetwork =>
      'Impossible de joindre le serveur. Vérifiez votre connexion Internet.';

  @override
  String get errorUnauthorized =>
      'Votre session a expiré. Veuillez vous reconnecter.';

  @override
  String get errorRateLimited =>
      'Vous avez utilisé votre quota quotidien d\'analyses. De nouveaux scans seront disponibles à minuit.';

  @override
  String get errorImageTooLarge => 'L\'image doit faire moins de 150 Ko.';

  @override
  String get errorProfileUnavailable => 'Profil indisponible.';

  @override
  String get signInFailed => 'Échec de la connexion. Veuillez réessayer.';

  @override
  String get noSavedProfileFound =>
      'Aucun profil enregistré trouvé pour ce compte. Vérifiez votre compte Google ou votre connexion.';

  @override
  String get welcomeHeadline => 'Manger équilibré,\nselon votre objectif.';

  @override
  String get welcomeSubtitle =>
      'Enregistrez vos repas et suivez votre nutrition chaque jour.';

  @override
  String get welcomeBenefitPhoto => 'Analysez vos repas par photo';

  @override
  String get welcomeBenefitMacros => 'Suivez calories et macros';

  @override
  String get welcomeBenefitGoals => 'Des objectifs adaptés à vous';

  @override
  String get welcomeHaveAccount => 'J\'ai déjà un compte';

  @override
  String onboardingStepOf(int step, int total) {
    return 'Étape $step sur $total';
  }

  @override
  String get onboardingPrivacyHint =>
      'Ces informations servent uniquement à personnaliser vos objectifs.';

  @override
  String get onboardingEyebrowGoal => 'OBJECTIF';

  @override
  String get onboardingEyebrowRate => 'RYTHME';

  @override
  String get onboardingEyebrowBody => 'INFOS CORPORELLES';

  @override
  String get onboardingEyebrowTarget => 'VOTRE OBJECTIF';

  @override
  String get onboardingEyebrowActivity => 'ACTIVITÉ';

  @override
  String get onboardingEyebrowDiet => 'HABITUDES ALIMENTAIRES';

  @override
  String get onboardingEyebrowMeals => 'RYTHME DES REPAS';

  @override
  String get onboardingEyebrowRecovery => 'RÉCUPÉRATION';

  @override
  String get onboardingEyebrowPersonal => 'PERSONNALISER';

  @override
  String get onboardingGoalTitle => 'Que souhaitez-vous atteindre ?';

  @override
  String get onboardingGoalSubtitle =>
      'Nous personnaliserons votre plan selon votre objectif.';

  @override
  String get onboardingRateTitle => 'À quel rythme souhaitez-vous avancer ?';

  @override
  String get onboardingRateSubtitle =>
      'Cette estimation est un point de départ, modifiable à tout moment.';

  @override
  String get onboardingSexTitle => 'Quel est votre sexe biologique ?';

  @override
  String get onboardingSexSubtitle =>
      'Cela permet d\'estimer plus précisément vos besoins énergétiques.';

  @override
  String get onboardingNameTitle => 'Comment devons-nous vous appeler ?';

  @override
  String get onboardingNameSubtitle =>
      'Votre nom apparaîtra dans l\'accueil et votre plan.';

  @override
  String get onboardingNameLabel => 'Votre prénom';

  @override
  String get onboardingNameHint => 'Entrez votre prénom';

  @override
  String get onboardingWelcomeGreeting => 'Bienvenue,';

  @override
  String get onboardingWelcomePlain => 'Bienvenue';

  @override
  String get onboardingWelcomeMessage =>
      'Complétons quelques infos pour créer votre plan personnalisé.';

  @override
  String get onboardingAgeTitle => 'Quel âge avez-vous ?';

  @override
  String get onboardingAgeSubtitle =>
      'L\'âge influence la dépense énergétique de votre corps.';

  @override
  String get onboardingAgeUnit => 'ans';

  @override
  String get onboardingHeightTitle => 'Quelle est votre taille ?';

  @override
  String get onboardingHeightSubtitle =>
      'Ajustez le curseur à la mesure la plus proche.';

  @override
  String get onboardingWeightTitle => 'Quel est votre poids actuel ?';

  @override
  String get onboardingWeightSubtitle =>
      'Sert de point de départ pour suivre vos progrès.';

  @override
  String get onboardingTargetWeightTitle => 'Quel est votre poids cible ?';

  @override
  String get onboardingTargetWeightSubtitle =>
      'Vous pouvez modifier votre objectif à tout moment.';

  @override
  String get onboardingActivityTitle =>
      'Quel est votre niveau d\'activité quotidienne ?';

  @override
  String get onboardingActivitySubtitle =>
      'Choisissez l\'option la plus proche de votre routine.';

  @override
  String get onboardingDietTitle => 'Suivez-vous un régime particulier ?';

  @override
  String get onboardingDietSubtitle =>
      'Choisissez ce qui vous convient le mieux.';

  @override
  String get onboardingMealsTitle => 'Combien de repas prenez-vous par jour ?';

  @override
  String get onboardingMealsSubtitle =>
      'Votre plan répartira les calories selon ce nombre de repas.';

  @override
  String get onboardingExerciseTitle =>
      'À quelle fréquence faites-vous du sport ?';

  @override
  String get onboardingExerciseSubtitle => 'En moyenne par semaine.';

  @override
  String get onboardingSleepTitle =>
      'Combien d\'heures dormez-vous en général ?';

  @override
  String get onboardingSleepSubtitle =>
      'Le sommeil contribue à votre récupération.';

  @override
  String get optGoalLoseDetail => 'Réduisez la masse grasse à votre rythme';

  @override
  String get optGoalMaintain => 'Maintenir le poids';

  @override
  String get optGoalMaintainDetail => 'Mangez équilibré chaque jour';

  @override
  String get optGoalGainDetail => 'Prenez du poids sainement';

  @override
  String get optRateSlow => 'Doucement';

  @override
  String get optRateSlowDetail => 'Petits ajustements faciles à tenir';

  @override
  String get optRateModerate => 'Régulier';

  @override
  String get optRateModerateDetail => 'Équilibre entre progrès et habitudes';

  @override
  String get optRateFast => 'Plus rapide';

  @override
  String get optRateFastDetail => 'Ajustement quotidien plus marqué';

  @override
  String get optSexFemaleDetail => 'Utilise la formule physiologique féminine';

  @override
  String get optSexMaleDetail => 'Utilise la formule physiologique masculine';

  @override
  String get optActSedentaryDetail => 'Peu d\'exercice, travail assis';

  @override
  String get optActLightDetail => 'Sport 1 à 3 jours par semaine';

  @override
  String get optActModerateDetail => 'Sport 3 à 5 jours par semaine';

  @override
  String get optActActiveDetail => 'Sport intense 6 à 7 jours par semaine';

  @override
  String get optActVeryActiveDetail =>
      'Travail physique et entraînement fréquent';

  @override
  String get optDietNoneDetail => 'Je mange de tout';

  @override
  String get optDietVegetarianDetail => 'Sans viande';

  @override
  String get optDietVeganDetail => 'Aucun produit animal';

  @override
  String get optDietGlutenFreeDetail => 'Limiter blé et gluten';

  @override
  String get optDietDairyFreeDetail =>
      'Éviter le lait et les produits laitiers';

  @override
  String get optMeals2 => '2 repas';

  @override
  String get optMeals2Detail => 'Repas plus copieux';

  @override
  String get optMeals3 => '3 repas';

  @override
  String get optMeals3Detail => 'Petit-déjeuner, déjeuner et dîner';

  @override
  String get optMeals4 => '4 repas';

  @override
  String get optMeals4Detail => 'Répartis dans la journée';

  @override
  String get optMeals5 => '5 repas ou plus';

  @override
  String get optMeals5Detail => 'Plusieurs petits repas';

  @override
  String get optExNever => 'Rarement';

  @override
  String get optExNeverDetail => 'Pas encore de routine fixe';

  @override
  String get optEx12 => '1 à 2 séances';

  @override
  String get optEx12Detail => 'Activité occasionnelle';

  @override
  String get optEx34 => '3 à 4 séances';

  @override
  String get optEx34Detail => 'Routine régulière';

  @override
  String get optEx5Plus => '5 séances ou plus';

  @override
  String get optEx5PlusDetail => 'Entraînement fréquent';

  @override
  String get optSleepLess6 => 'Moins de 6 h';

  @override
  String get optSleepLess6Detail => 'Coucher tardif ou peu de sommeil';

  @override
  String get optSleep67 => '6 à 7 h';

  @override
  String get optSleep67Detail => 'Durée modérée';

  @override
  String get optSleep78 => '7 à 8 h';

  @override
  String get optSleep78Detail => 'Durée la plus courante';

  @override
  String get optSleep8Plus => 'Plus de 8 h';

  @override
  String get optSleep8PlusDetail => 'Repos plus long';

  @override
  String get planEyebrow => 'VOTRE PLAN';

  @override
  String planReadyTitle(String name) {
    return '$name, votre plan est prêt';
  }

  @override
  String planGoalPaceSubtitle(String goal, String rate) {
    return '$goal · Rythme $rate';
  }

  @override
  String get planEnergyTarget => 'OBJECTIF ÉNERGÉTIQUE';

  @override
  String get planNutritionTarget => 'OBJECTIF NUTRITIONNEL';

  @override
  String get planMealSplitTitle => 'Répartition suggérée des repas';

  @override
  String get morningSnack => 'Collation matinale';

  @override
  String get afternoonSnack => 'Collation de l\'après-midi';

  @override
  String get planSafetyMaintenance =>
      'Votre objectif a été maintenu au niveau d\'entretien pour votre santé.';

  @override
  String planSafetyFloor(int calories) {
    return 'Votre objectif a été maintenu au minimum sûr ($calories kcal/jour).';
  }

  @override
  String get planDisclaimer =>
      'Ceci est une estimation initiale. Ajustez selon votre ressenti et un avis médical.';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get signInSaveHint =>
      'Connectez-vous pour enregistrer votre profil et synchroniser votre journal.';

  @override
  String get history => 'Historique';

  @override
  String get foodDiary => 'Journal alimentaire';

  @override
  String foodsCount(int count) {
    return '$count aliments';
  }

  @override
  String get noFoodToday => 'Aucun aliment enregistré aujourd’hui';

  @override
  String get noFoodThisDay => 'Aucun aliment enregistré ce jour-là';

  @override
  String get tapPlusFirstMeal =>
      'Touchez + dans Nutrition pour enregistrer votre premier repas.';

  @override
  String get couldNotDeleteMeal =>
      'Impossible de supprimer le repas. Vérifiez votre connexion.';

  @override
  String get chooseDiaryDate => 'Choisir la date du journal';

  @override
  String openMealTooltip(String meal) {
    return 'Ouvrir $meal';
  }

  @override
  String addMealTooltip(String meal) {
    return 'Ajouter à $meal';
  }

  @override
  String get measurements => 'Mesures';

  @override
  String get weight => 'Poids';

  @override
  String get weightGoal => 'Objectif de poids';

  @override
  String get dailyTargetAdjustsWeight =>
      'L\'objectif quotidien s\'ajuste selon le poids';

  @override
  String get decreaseWeightTooltip => 'Diminuer de 0,1 kg';

  @override
  String get increaseWeightTooltip => 'Augmenter de 0,1 kg';

  @override
  String get fasting => 'Jeûne';

  @override
  String get fastingPromoDesc =>
      'Gérez votre routine de jeûne · planifiez et suivez vos jeûnes.';

  @override
  String get goToFasting => 'Ouvrir le jeûne';

  @override
  String get water => 'Eau';

  @override
  String waterCupSemantic(int index, int total) {
    return 'Verre d\'eau $index sur $total';
  }

  @override
  String get activities => 'Activités';

  @override
  String get kcalBurned => 'kcal brûlées';

  @override
  String get connect => 'Connecter';

  @override
  String get trackStepsManually => 'Saisir les pas manuellement';

  @override
  String get healthConnectDenied => 'Autorisation Health Connect refusée.';

  @override
  String healthConnectSynced(int steps) {
    return '$steps pas synchronisés depuis Health Connect.';
  }

  @override
  String get healthConnectSetupHint =>
      'Installez Health Connect puis associez des apps comme Samsung Health.';

  @override
  String get addActivity => 'Ajouter une activité';

  @override
  String get custom => 'Personnalisé';

  @override
  String get searchActivities => 'Rechercher des activités';

  @override
  String get addPersonalActivity => 'Ajouter une activité personnelle';

  @override
  String get activityName => 'Nom de l\'activité';

  @override
  String get duration => 'Durée';

  @override
  String get distance => 'Distance';

  @override
  String get note => 'Note';

  @override
  String get howWasYourDay => 'Comment s\'est passée votre journée ?';

  @override
  String get addNote => 'Ajouter une note';

  @override
  String get addANote => 'Écrivez une note';

  @override
  String get saveNote => 'Enregistrer la note';

  @override
  String get trackFeelings => 'Suivez votre bien-être et votre humeur';

  @override
  String get mood1 => 'Pas terrible';

  @override
  String get mood2 => 'Moyen';

  @override
  String get mood3 => 'Bien';

  @override
  String get mood4 => 'Très bien';

  @override
  String get mood5 => 'Excellent';

  @override
  String get deleteMealTitle => 'Supprimer ce plat ?';

  @override
  String deleteMealConfirm(String name) {
    return 'Supprimer « $name » de votre journal ?';
  }

  @override
  String get cameraTitle => 'Scanner d\'aliments';

  @override
  String get cameraNoDevice => 'Aucune caméra trouvée sur cet appareil.';

  @override
  String get cameraPermissionDenied =>
      'YakurtLife a besoin de l\'accès caméra. Activez-le dans les réglages.';

  @override
  String get cameraOpenFailed =>
      'Impossible d\'ouvrir la caméra sur cet appareil.';

  @override
  String get cameraOpening => 'Ouverture de la caméra…';

  @override
  String get cameraNotReady =>
      'La caméra n\'est pas prête. Veuillez réessayer.';

  @override
  String get cameraCaptureFailed =>
      'Impossible de prendre la photo. Veuillez réessayer.';

  @override
  String get cameraGalleryFailed =>
      'Impossible d\'ouvrir la galerie. Vérifiez les autorisations.';

  @override
  String get cameraEmptyConverted =>
      'L\'image convertie est vide. Veuillez en choisir une autre.';

  @override
  String get cameraUnsupportedImage =>
      'Format d\'image non pris en charge. Utilisez JPEG, PNG ou WebP.';

  @override
  String get cameraFrameHint =>
      'Placez votre plat dans le cadre et appuyez pour capturer';

  @override
  String get cameraAiNote =>
      'Les photos sont envoyées à l\'IA pour estimer la nutrition';

  @override
  String get cameraGallery => 'Galerie';

  @override
  String get cameraTips => 'Astuces';

  @override
  String get cameraAnalyzing => 'Analyse en cours…';

  @override
  String get cameraPreparingImage => 'Préparation de l\'image…';

  @override
  String get cameraCalculating => 'Estimation des calories et nutriments…';

  @override
  String get upgradePro => 'Passer à Pro';

  @override
  String get cameraTipsTitle => 'Conseils pour de meilleurs résultats';

  @override
  String get cameraTip1 => 'Prenez la photo de dessus pour voir tout le plat';

  @override
  String get cameraTip2 => 'Assurez un bon éclairage sans contre-jour';

  @override
  String get cameraTip3 =>
      'Ajoutez un repère de taille pour aider à estimer la portion';

  @override
  String get cameraTip4 => 'Concentrez-vous sur un plat principal par photo';

  @override
  String get cameraTip5 =>
      'Évitez les vitres ou emballages qui cachent l\'aliment';

  @override
  String get cameraTip6 =>
      'Rapprochez-vous des petits plats pour plus de clarté';

  @override
  String get analysisBadge => 'RÉSULTAT DE L\'ANALYSE';

  @override
  String get editResultTooltip => 'Modifier le résultat';

  @override
  String get mealSectionLabel => 'REPAS';

  @override
  String get nutritionInfo => 'Valeurs nutritionnelles';

  @override
  String get resultDisclaimer =>
      'Les estimations peuvent varier. Vous pouvez modifier avant d\'enregistrer.';

  @override
  String get savedToDiary => 'Enregistré dans le journal';

  @override
  String get savingEllipsis => 'Enregistrement…';

  @override
  String get saveToDiary => 'Enregistrer dans le journal';

  @override
  String mealSavedToast(String name) {
    return '$name enregistré dans le journal.';
  }

  @override
  String get shareAnalysisFooter => 'Estimation nutritionnelle · YakurtLife';

  @override
  String get sharePrepareFailed =>
      'Impossible de préparer l\'image à partager.';

  @override
  String get feedbackThanks =>
      'Merci, vos retours aident à améliorer les estimations.';

  @override
  String get feedbackQuestion => 'Cette estimation était-elle précise ?';

  @override
  String get needsCorrection => 'À corriger';

  @override
  String get whatWasWrong => 'Qu\'est-ce qui n\'allait pas ?';

  @override
  String get reasonWrongFood => 'Mauvais aliment';

  @override
  String get reasonPortion => 'Taille de la portion';

  @override
  String get reasonNutrition => 'Valeurs nutritionnelles';

  @override
  String get feedbackSendFailed => 'Impossible d\'envoyer le retour.';

  @override
  String get editEstimateTitle => 'Modifier l\'estimation';

  @override
  String get foodNameLabel => 'Nom du plat';

  @override
  String get servingLabel => 'Portion';

  @override
  String get editValidationError =>
      'Vérifiez le nom, la portion et les valeurs nutritionnelles.';

  @override
  String get searchFoodOnline => 'Rechercher des aliments';

  @override
  String get foodsHeading => 'Aliments';

  @override
  String get onlineResults => 'Résultats en ligne';

  @override
  String get noFoodFound => 'Aucun aliment trouvé. Essayez un nom en anglais.';

  @override
  String get barcodeLookupTitle => 'Recherche code-barres';

  @override
  String get barcodeInputLabel => 'Entrez le code-barres';

  @override
  String get lookupAction => 'Rechercher';

  @override
  String get barcodeNotFound => 'Aucun produit trouvé pour ce code-barres.';

  @override
  String get nutritionPer100g => 'Valeurs estimées pour 100 g';

  @override
  String get servingRangeError => 'Entrez une portion entre 1 et 3000 g.';

  @override
  String get addToDiary => 'Ajouter au journal';

  @override
  String addedToMealToast(String food, String meal) {
    return '$food ajouté à $meal';
  }

  @override
  String get voiceInputTip =>
      'Touchez la barre de recherche et utilisez le micro du clavier.';

  @override
  String get fastingSubtitle => 'Suivez vos fenêtres de jeûne et de repas';

  @override
  String get fastingActiveBadge => 'JEÛNE EN COURS';

  @override
  String get fastingPlanBadge => 'PLAN DU JOUR';

  @override
  String get fastedLabel => 'jeûnés';

  @override
  String get fastingHoursLabel => 'heures de jeûne';

  @override
  String fastingWindowActive(String start, String end) {
    return 'Début $start  ·  Fin estimée $end';
  }

  @override
  String fastingScheduleInfo(int fast, int eat) {
    return 'Rythme $fast:$eat  ·  Jeûne $fast h, repas $eat h';
  }

  @override
  String fastingSavedToast(String duration) {
    return 'Séance de jeûne de $duration enregistrée';
  }

  @override
  String get endFasting => 'Terminer le jeûne';

  @override
  String get startFasting => 'Commencer le jeûne';

  @override
  String get chooseFastingSchedule => 'Choisissez un rythme de jeûne';

  @override
  String get fastingExampleHint =>
      'Par exemple, 16:8 signifie 16 h de jeûne et 8 h de fenêtre alimentaire.';

  @override
  String get fastingHistoryEmpty => 'Les séances terminées apparaîtront ici.';

  @override
  String get fastingTipTitle => 'Commencez en douceur';

  @override
  String get fastingTipBody =>
      'Choisissez un horaire adapté à votre rythme. Arrêtez si vous ne vous sentez pas bien.';

  @override
  String get chooseDate => 'Choisir une date';

  @override
  String get activeDaysLabel => 'Actif';

  @override
  String activeDaysCount(int count) {
    return '$count jours';
  }

  @override
  String get greenDaysLabel => 'Jours verts';

  @override
  String get shareSuccess => 'Partagez vos progrès';

  @override
  String get noMealsRecordedDay => 'Aucun repas enregistré ce jour-là.';

  @override
  String get viewDayDetails => 'Voir les détails du jour';

  @override
  String get noMealsForSlot => 'Aucun aliment enregistré pour ce repas.';

  @override
  String get trackNow => 'Suivre maintenant';

  @override
  String get addMore => 'Ajouter plus';

  @override
  String get shareToApps => 'Partager vers des apps';

  @override
  String get activityCaloriesBurned => 'Calories brûlées par activité';

  @override
  String get remainingCalories => 'Calories restantes';

  @override
  String get noNutritionDataDay => 'Aucune donnée nutritionnelle pour ce jour.';

  @override
  String get noFoodLoggedYet => 'Aucun aliment enregistré.';

  @override
  String get editServing => 'Modifier la portion';

  @override
  String get editServingHint =>
      'Modifiez la quantité : calories et macros seront recalculées.';

  @override
  String get approximateWeight => 'Poids approximatif';

  @override
  String get amount => 'Quantité';

  @override
  String get unit => 'Unité';

  @override
  String get servingSaveFailed => 'Impossible d’enregistrer la portion.';

  @override
  String get unitEggs => 'Œufs';

  @override
  String get unitPieces => 'Pièces';

  @override
  String get unitCup => 'Tasse';

  @override
  String get unitTbsp => 'Cuillères à soupe';

  @override
  String get unitTsp => 'Cuillères à café';

  @override
  String get streakAndDiamonds => 'Série et diamants';

  @override
  String get yourNextMilestone => 'Votre prochain objectif';

  @override
  String get thisWeek => 'Cette semaine';

  @override
  String get todaysDiamondChests => 'Coffres de diamants du jour';

  @override
  String get chestsHint =>
      'Enregistrez le petit-déjeuner, le déjeuner ou le dîner pour ouvrir un coffre. Réclamez-le pour conserver vos diamants.';

  @override
  String get chestClaimedToast => '5 diamants ont été ajoutés à votre solde !';

  @override
  String get streakShop => 'Boutique des séries';

  @override
  String get shieldAddedToast =>
      'Le bouclier de série a été ajouté à votre inventaire.';

  @override
  String get shieldLimitToast => 'Vous pouvez conserver jusqu’à 2 boucliers.';

  @override
  String get shieldNeedDiamondsToast =>
      'Il vous faut 60 diamants pour obtenir un bouclier.';

  @override
  String get rewardsSyncNote =>
      'Les récompenses sont synchronisées. Un bouclier protège automatiquement un jour manqué.';

  @override
  String get chestMorningTitle => 'Coffre énergie du matin';

  @override
  String get chestMorningSub =>
      'Enregistrez le petit-déjeuner pour le débloquer.';

  @override
  String get chestMiddayTitle => 'Coffre équilibre de midi';

  @override
  String get chestMiddaySub =>
      'Enregistrez le déjeuner ou une collation pour le débloquer.';

  @override
  String get chestEveningTitle => 'Coffre énergie du soir';

  @override
  String get chestEveningSub => 'Enregistrez le dîner pour le débloquer.';

  @override
  String get dayStreak => 'jours consécutifs';

  @override
  String get loggedTodayTitle =>
      'Vous avez enregistré un repas aujourd’hui. Continuez !';

  @override
  String get trackFoodStreakTitle =>
      'Enregistrez un aliment pour préserver votre série.';

  @override
  String get loggedTodaySub => 'Revenez demain pour ajouter un jour.';

  @override
  String get trackFoodStreakSub =>
      'Enregistrez un aliment par jour pour garder la flamme allumée.';

  @override
  String get longestStreak => 'Plus longue série';

  @override
  String milestoneDays(int target) {
    return 'Palier de $target jours';
  }

  @override
  String reachTargetEarn(int target, int reward) {
    return 'Atteignez $target jours pour gagner $reward diamants';
  }

  @override
  String get claimed5Diamonds => 'Récupéré · 5 diamants';

  @override
  String get claim5Diamonds => 'Récupérer 5 diamants';

  @override
  String get collected => 'Collecté';

  @override
  String get locked => 'Verrouillé';

  @override
  String get streakShield => 'Bouclier de série';

  @override
  String get streakShieldDesc =>
      'Protège votre série après une journée manquée.';

  @override
  String get owned => 'Possédés';

  @override
  String get getAction => 'Obtenir';

  @override
  String get accountAndGoals => 'Compte et objectifs';

  @override
  String get settings => 'Paramètres';

  @override
  String get weightProgress => 'Évolution du poids';

  @override
  String get addFirstWeight =>
      'Ajoutez votre premier poids pour suivre vos progrès';

  @override
  String get entries => 'entrées';

  @override
  String get previous => 'Précédent';

  @override
  String get weightSavedDevice => 'Le poids est enregistré sur cet appareil.';

  @override
  String get dailyGoal => 'Objectif quotidien';

  @override
  String get nutritionGoals => 'Objectifs nutritionnels';

  @override
  String get overview => 'Aperçu';

  @override
  String get aboutYakurtLife => 'À propos de YakurtLife';

  @override
  String get yourNutritionCompanion => 'Votre compagnon nutrition';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get signOutOnDevice => 'Se déconnecter de cet appareil';

  @override
  String get updateWeight => 'Mettre à jour le poids';

  @override
  String get calorieGoal => 'Objectif calorique';

  @override
  String get dailyCalories => 'Calories quotidiennes';

  @override
  String get signOutQuestion => 'Se déconnecter ?';

  @override
  String get signOutReenterHint =>
      'Vous pourrez vous reconnecter avec Google à tout moment.';

  @override
  String get stay => 'Rester';

  @override
  String get adminCenter => 'Centre d\'administration';

  @override
  String get adminCenterSubtitle =>
      'Gérer les utilisateurs et voir les métriques';

  @override
  String get buddyTitle => 'Créons ensemble de bonnes habitudes';

  @override
  String get buddySubtitle => 'Invitez un ami à suivre vos objectifs';

  @override
  String get inviteCopied => 'Invitation copiée';

  @override
  String get invite => 'Inviter';

  @override
  String get inviteShareMessage =>
      'Suis ta nutrition avec moi sur YakurtLife !';

  @override
  String get yakurtLifeAccount => 'Compte YakurtLife';

  @override
  String get googleConnected => 'Google connecté';

  @override
  String get energy => 'Énergie';

  @override
  String get foodsLogged => 'Aliments enregistrés';

  @override
  String get kcalToday => 'Kcal aujourd’hui';

  @override
  String get settingsAccount => 'Compte';

  @override
  String get settingsMyGoals => 'Mes objectifs';

  @override
  String get settingsDiaryWater => 'Journal et suivi d\'eau';

  @override
  String get settingsReminders => 'Rappels';

  @override
  String get settingsUnits => 'Unités';

  @override
  String get settingsFoodCountry => 'Pays des recettes';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get settingsHelpFaq => 'Aide et FAQ';

  @override
  String get needHelp => 'Besoin d\'aide ?';

  @override
  String get contactSupport => 'Contactez le support à support@yakurtlife.com.';

  @override
  String get friendlyCompanion => 'Votre compagnon nutrition au quotidien.';

  @override
  String get userId => 'Identifiant utilisateur';

  @override
  String get emailAddress => 'Adresse e-mail';

  @override
  String get subscription => 'Abonnement';

  @override
  String get manageProPlan => 'Gérez votre abonnement YakurtLife Pro';

  @override
  String get resetSubtitle => 'Supprime les données suivies et recommence';

  @override
  String get logOut => 'Se déconnecter';

  @override
  String get logOutSubtitle => 'Se déconnecter de ce compte sur cet appareil';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountSubtitle =>
      'Supprimer définitivement votre compte et vos données';

  @override
  String get resetAccountTitle => 'Réinitialiser les données du compte ?';

  @override
  String get resetAccountMessage =>
      'Cela supprime votre profil, journal, historique de poids et récompenses. Votre compte et abonnement restent actifs.';

  @override
  String get deleteAccountTitle => 'Supprimer votre compte ?';

  @override
  String get deleteAccountMessage =>
      'Cela supprime définitivement le compte et toutes ses données.';

  @override
  String get uploadProfilePhoto => 'Importer une photo de profil';

  @override
  String get firstName => 'Prénom';

  @override
  String get lastName => 'Nom';

  @override
  String get city => 'Ville';

  @override
  String get sex => 'Sexe';

  @override
  String get female => 'Femme';

  @override
  String get male => 'Homme';

  @override
  String get preferNotToSay => 'Préfère ne pas dire';

  @override
  String get dietaryPreference => 'Préférence alimentaire';

  @override
  String get noPreference => 'Aucune préférence';

  @override
  String get vegetarian => 'Végétarien';

  @override
  String get vegan => 'Végétalien';

  @override
  String get glutenFree => 'Sans gluten';

  @override
  String get dairyFree => 'Sans produits laitiers';

  @override
  String get dateOfBirth => 'Date de naissance';

  @override
  String get notSet => 'Non défini';

  @override
  String get height => 'Taille';

  @override
  String get loseWeight => 'Perdre du poids';

  @override
  String get eatHealthier => 'Manger plus sainement';

  @override
  String get gainWeight => 'Prendre du poids';

  @override
  String get buildMuscle => 'Prendre du muscle';

  @override
  String get startingWeight => 'Poids de départ';

  @override
  String get goalWeight => 'Poids cible';

  @override
  String get activityLevel => 'Niveau d\'activité';

  @override
  String get sedentary => 'Sédentaire';

  @override
  String get light => 'Léger';

  @override
  String get moderate => 'Modéré';

  @override
  String get active => 'Actif';

  @override
  String get veryActive => 'Très actif';

  @override
  String get weeklyGoal => 'Objectif hebdomadaire';

  @override
  String get slowAndSteady => 'Doucement et sûrement';

  @override
  String get balanced => 'Équilibré';

  @override
  String get ambitious => 'Ambitieux';

  @override
  String get stepsLabel => 'Pas';

  @override
  String get dailyCalorieGoal => 'Objectif calorique quotidien';

  @override
  String get waterGoal => 'Objectif d\'eau';

  @override
  String get waterGoalSub => 'Modifiez votre objectif quotidien d\'hydratation';

  @override
  String get diarySub => 'Historique des repas et totaux quotidiens';

  @override
  String get waterGoalMl => 'Objectif d\'eau (ml)';

  @override
  String get waterGoalOz => 'Objectif d\'eau (fl oz)';

  @override
  String get remindersEnabled => 'Rappels activés';

  @override
  String get remindersMealsHint => 'Choisissez les repas à rappeler';

  @override
  String get reminderSchedule => 'Calendrier des rappels';

  @override
  String get reminderNotEnabled =>
      'La planification des notifications n\'est pas encore activée dans cette version.';

  @override
  String get unitsMetric => 'Métrique · kg, cm, ml';

  @override
  String get unitsImperial => 'Impérial · lb, in, fl oz';

  @override
  String get chooseRecipeCountry =>
      'Choisissez le pays de la base de recettes pour Découvrir.';

  @override
  String get completeProfileFirst => 'Complétez d\'abord votre profil.';

  @override
  String get profileSaved => 'Profil enregistré.';

  @override
  String get welcomeToRecipes => 'Bienvenue dans les recettes !';

  @override
  String get recipesIntro1 =>
      'Transformez votre cuisine en une aventure agréable et enrichissante.';

  @override
  String get recipesIntro2 =>
      'Commençons par quelques questions sur vos habitudes et préférences culinaires.';

  @override
  String get showMeRecipes => 'Afficher les recettes';

  @override
  String get cookingLevelQuestion => 'Quel est votre niveau en cuisine ?';

  @override
  String get cookingTimeQuestion => 'De combien de temps disposez-vous ?';

  @override
  String get foodPrefQuestion => 'Quel type de cuisine préférez-vous ?';

  @override
  String get canChangePrefsAnytime =>
      'Vous pouvez modifier ces préférences à tout moment.';

  @override
  String get wizardBeginner => 'Débutant';

  @override
  String get wizardBeginnerSub => 'J’apprends les bases';

  @override
  String get wizardHomeCook => 'Cuisine familiale';

  @override
  String get wizardHomeCookSub => 'Je cuisine des plats familiers';

  @override
  String get wizardConfident => 'À l’aise';

  @override
  String get wizardConfidentSub => 'J’aime essayer de nouvelles techniques';

  @override
  String get wizardUnder20 => 'Moins de 20 min';

  @override
  String get wizardUnder20Sub => 'Recettes rapides';

  @override
  String get wizardUnder45 => 'Moins de 45 min';

  @override
  String get wizardUnder45Sub => 'Un peu plus de temps';

  @override
  String get wizardAnyTime => 'Sans limite';

  @override
  String get wizardAnyTimeSub => 'Sans limite de temps';

  @override
  String get wizardShowAllSub => 'Afficher toutes les recettes';

  @override
  String get wizardPlantForwardSub => 'Idées riches en végétaux';

  @override
  String get wizardPlantBasedSub => 'Recettes végétales';

  @override
  String get filterRecipes => 'Filtrer les recettes';

  @override
  String get filterMetadataNote =>
      'Les filtres portent sur les titres, catégories et ingrédients disponibles.';

  @override
  String seeRecipesCount(int count) {
    return 'Voir $count recettes';
  }

  @override
  String get groceryList => 'Liste de courses';

  @override
  String get clearAll => 'Tout effacer';

  @override
  String get emptyGroceryHint =>
      'Ajoutez des ingrédients depuis une recette pour les voir ici.';

  @override
  String itemsCheckedCount(int checked, int total) {
    return '$checked sur $total cochés';
  }

  @override
  String get removeItem => 'Supprimer l\'article';

  @override
  String get finishShopping => 'Terminer les courses · supprimer cochés';

  @override
  String get searchRecipesHint => 'Rechercher des recettes du monde entier';

  @override
  String get findRecipesFromPhoto =>
      'Trouver des recettes depuis une photo d\'ingrédients';

  @override
  String get discover => 'Découvrir';

  @override
  String get myFavorites => 'Mes favoris';

  @override
  String get popularCategories => 'Catégories populaires';

  @override
  String get exploreByCountry => 'Explorer par pays';

  @override
  String recipeDatabaseLabel(String country) {
    return 'Base de recettes : $country';
  }

  @override
  String recipesFromCountry(String country) {
    return 'Recettes de $country';
  }

  @override
  String get searchResults => 'Résultats de recherche';

  @override
  String get noFavoriteRecipes => 'Aucune recette favorite pour le moment.';

  @override
  String get noRecipesFound => 'Aucune recette trouvée.';

  @override
  String get themealdbFooter =>
      'Données TheMealDB · les valeurs nutritionnelles ne sont pas toujours disponibles.';

  @override
  String get recipeCatalogError =>
      'Impossible de joindre le catalogue. Vérifiez votre connexion Internet.';

  @override
  String get recipeLoadError =>
      'Impossible de charger ces recettes. Réessayez.';

  @override
  String get recipeCategoryError =>
      'Impossible de charger cette catégorie. Réessayez.';

  @override
  String get recipeSearchError =>
      'La recherche en ligne est temporairement indisponible.';

  @override
  String get recipeDetailsUnavailable =>
      'Les détails de la recette sont indisponibles.';

  @override
  String get translatingRecipe => 'Traduction de la recette…';

  @override
  String get translationUnavailable =>
      'Traduction indisponible ; affichage de l’original.';

  @override
  String get ingredients => 'Ingrédients';

  @override
  String get cookingSteps => 'Étapes de préparation';

  @override
  String get sourceLabel => 'Source';

  @override
  String get addIngredientsToBasket => 'Ajouter les ingrédients au panier';

  @override
  String get addIngredientsToGrocery => 'Ajouter les ingrédients à la liste';

  @override
  String get ingredientsAddedToast =>
      'Ingrédients ajoutés à votre liste de courses.';

  @override
  String get recipeDetailsAction => 'Détails de la recette';

  @override
  String get addFavoriteTooltip => 'Ajouter aux favoris';

  @override
  String get removeFavoriteTooltip => 'Retirer des favoris';

  @override
  String get themealdbDetailNote =>
      'Instructions de TheMealDB. Les informations nutritionnelles peuvent manquer.';

  @override
  String get takePhoto => 'Prendre une photo';

  @override
  String get chooseFromGallery => 'Choisir dans la galerie';

  @override
  String get recipesFromIngredients => 'Recettes avec vos ingrédients';

  @override
  String get iCanSee => 'Ingrédients détectés';

  @override
  String get aiRecipeDisclaimer =>
      'Les valeurs sont estimées par l\'IA. Vérifiez les ingrédients avant de cuisiner.';

  @override
  String get filterGroupPrep => 'Méthode de préparation';

  @override
  String get filterGroupDiets => 'Régimes';

  @override
  String get filterGroupOther => 'Autres';

  @override
  String get catChicken => 'Poulet';

  @override
  String get catSeafood => 'Fruits de mer';

  @override
  String get catSnack => 'Collation';

  @override
  String get catDessert => 'Dessert';

  @override
  String get catSalad => 'Salade';

  @override
  String get catShake => 'Milkshake';

  @override
  String get catSoup => 'Soupe';

  @override
  String get catSmoothie => 'Smoothie';

  @override
  String get prepQuick => 'Préparation rapide';

  @override
  String get prepOnTheGo => 'À emporter';

  @override
  String get prepFewIngredients => 'Peu d\'ingrédients';

  @override
  String get prepBaking => 'Cuisson au four';

  @override
  String get prepCasserole => 'Gratin';

  @override
  String get prepEasy => 'Facile';

  @override
  String get prepBasic => 'Basique';

  @override
  String get dietLowCarb => 'Faible en glucides';

  @override
  String get dietLowFat => 'Faible en matières grasses';

  @override
  String get dietHighProtein => 'Riche en protéines';

  @override
  String get dietHighFiber => 'Riche en fibres';

  @override
  String get dietCleanEating => 'Alimentation saine';

  @override
  String get dietKetogenic => 'Cétogène';

  @override
  String get dietPescatarian => 'Pescétarien';

  @override
  String get dietSugarFree => 'Sans sucre';

  @override
  String get dietLactoseFree => 'Sans lactose';

  @override
  String get dietGlutenFree => 'Sans gluten';

  @override
  String get dietDetox => 'Détox';

  @override
  String get ingVegetables => 'Légumes';

  @override
  String get ingFruits => 'Fruits';

  @override
  String get ingMeat => 'Viande';

  @override
  String get ingFish => 'Poisson';

  @override
  String get ingSweet => 'Sucré';

  @override
  String get otherChristmas => 'Noël';

  @override
  String get countryAmerican => 'Américaine';

  @override
  String get countryBritish => 'Britannique';

  @override
  String get countryCanadian => 'Canadienne';

  @override
  String get countryChinese => 'Chinoise';

  @override
  String get countryCroatian => 'Croate';

  @override
  String get countryDutch => 'Néerlandaise';

  @override
  String get countryEgyptian => 'Égyptienne';

  @override
  String get countryFilipino => 'Philippine';

  @override
  String get countryFrench => 'Française';

  @override
  String get countryGreek => 'Grecque';

  @override
  String get countryIndian => 'Indienne';

  @override
  String get countryIrish => 'Irlandaise';

  @override
  String get countryItalian => 'Italienne';

  @override
  String get countryJamaican => 'Jamaïcaine';

  @override
  String get countryJapanese => 'Japonaise';

  @override
  String get countryKenyan => 'Kényane';

  @override
  String get countryMalaysian => 'Malaisienne';

  @override
  String get countryMexican => 'Mexicaine';

  @override
  String get countryMoroccan => 'Marocaine';

  @override
  String get countryPolish => 'Polonaise';

  @override
  String get countryPortuguese => 'Portugaise';

  @override
  String get countryRussian => 'Russe';

  @override
  String get countrySpanish => 'Espagnole';

  @override
  String get countryThai => 'Thaïlandaise';

  @override
  String get countryTunisian => 'Tunisienne';

  @override
  String get countryTurkish => 'Turque';

  @override
  String get countryUkrainian => 'Ukrainienne';

  @override
  String get countryVietnamese => 'Vietnamienne';

  @override
  String get yakurtLifePro => 'YakurtLife Pro';

  @override
  String get proHeroTitle => 'Un peu plus de soutien pour vos objectifs';

  @override
  String get proHeroSubtitle =>
      'Un suivi nutritionnel simple pour progresser davantage.';

  @override
  String get monthlyPlan => 'Offre mensuelle';

  @override
  String get cancelAnytime => 'Résiliation à tout moment';

  @override
  String get perMonth => '/ mois';

  @override
  String get targetPriceNote =>
      'Prix indicatif. Google Play affichera votre prix local une fois le paiement configuré.';

  @override
  String get proFeatureScansTitle => '30 analyses de repas par IA par jour';

  @override
  String proFeatureScansSub(int count) {
    return 'La formule gratuite inclut $count scans par jour.';
  }

  @override
  String get proFeatureRecipesTitle => 'Recettes dans votre langue';

  @override
  String get proFeatureRecipesSub =>
      'Traductions et conseils nutritionnels réunis.';

  @override
  String get proFeatureRestoreTitle => 'Restaurer sur vos appareils';

  @override
  String get proFeatureRestoreSub =>
      'Pro est associé à votre compte YakurtLife.';

  @override
  String get proIsActive => 'Pro est actif';

  @override
  String get subscriptionVerified => 'Abonnement vérifié';

  @override
  String proAccessThrough(String date) {
    return 'Accès jusqu\'au $date';
  }

  @override
  String get playBillingUnavailable =>
      'Google Play Billing est indisponible sur cet appareil.';

  @override
  String get playSubUnavailable =>
      'L’abonnement n’est pas encore disponible. Créez-le dans Play Console et installez l’application depuis un canal de test Play.';

  @override
  String get restorePurchases => 'Restaurer les achats';

  @override
  String get playBillingFooter =>
      'Abonnement mensuel facturé par Google Play. Gérez ou annulez dans Google Play.';

  @override
  String get playCouldNotStart => 'Google Play n\'a pas pu démarrer l\'achat.';

  @override
  String get playPending => 'Achat en attente sur Google Play.';

  @override
  String get proActivated => 'YakurtLife Pro est activé.';

  @override
  String get purchaseFailed => 'Échec de l\'achat.';

  @override
  String get adminUnavailable =>
      'L\'accès administrateur n\'est pas disponible pour ce compte.';

  @override
  String get adminNoPermissions =>
      'Aucune autorisation d\'administration attribuée.';

  @override
  String get adminAiFeedback => 'Retours IA';

  @override
  String get adminUsers => 'Utilisateurs';

  @override
  String get adminAudit => 'Audit';

  @override
  String get adminLast30Days => '30 derniers jours';

  @override
  String get adminTotalUsers => 'Utilisateurs totaux';

  @override
  String get adminNewUsers => 'Nouveaux utilisateurs';

  @override
  String get adminAiScans => 'Scans IA';

  @override
  String get adminScansToday => 'Scans aujourd\'hui';

  @override
  String get adminFeedbackResponses => 'Réponses aux retours';

  @override
  String get adminAccuracyFeedback => 'Précision des retours';

  @override
  String get adminProSubscribers => 'Abonnés Pro';

  @override
  String get adminProConversion => 'Conversion Pro';

  @override
  String get adminAggregatedNote =>
      'Les métriques sont agrégées. Aucune donnée personnelle n\'est affichée.';

  @override
  String get adminResponses => 'Réponses';

  @override
  String get adminMarkedAccurate => 'Marqué comme précis';

  @override
  String get adminReportedIssue => 'Problème signalé';

  @override
  String get adminNoIssues => 'Aucun signalement sur cette période.';

  @override
  String get adminAggregateFeedbackNote =>
      'Seuls les retours agrégés sont affichés.';

  @override
  String get adminDisableAccount => 'Désactiver le compte';

  @override
  String get adminEnableAccount => 'Activer le compte';

  @override
  String get adminSearchHint => 'Rechercher un nom ou e-mail';

  @override
  String get adminLoadError =>
      'Impossible de charger cette vue d\'administration.';

  @override
  String get shareFreshStart => 'Un nouveau départ, un repas à la fois.';

  @override
  String get shareTrackedWith => 'Suivi avec YakurtLife';

  @override
  String get shareCelebrateHeading => 'Une journée à célébrer';

  @override
  String shareSuccessSub(String date, int activeDays) {
    return '$date · $activeDays jours actifs';
  }

  @override
  String shareSuccessFooter(int meals, int greenDays, String weightChange) {
    return '$meals repas · $greenDays jours verts · $weightChange kg · YakurtLife';
  }

  @override
  String get shareMyProgress => 'Mes progrès YakurtLife';

  @override
  String get shareDefaultQuote =>
      'Une belle journée commence par de petits choix';

  @override
  String shareKcalGoal(int goal) {
    return 'kcal / objectif $goal kcal';
  }

  @override
  String shareAboveGoal(int diff) {
    return '$diff kcal au-dessus';
  }

  @override
  String shareToGoal(int diff) {
    return '$diff kcal restants';
  }

  @override
  String get shareTodaysPlate => 'ASSIETTE DU JOUR';

  @override
  String get syncPendingBadge => 'En attente de synchro';

  @override
  String get syncFailedBadge => 'Échec de synchro';

  @override
  String syncBannerPending(int count) {
    return '$count modifications en attente de synchro';
  }

  @override
  String get syncBannerSyncing => 'Synchronisation en cours...';

  @override
  String syncBannerFailed(int count) {
    return '$count éléments n\'ont pas pu être synchronisés';
  }

  @override
  String get syncBannerPausedAuth =>
      'Reconnectez-vous pour reprendre la synchronisation';

  @override
  String get syncNowAction => 'Synchroniser';

  @override
  String get syncReviewAction => 'Voir';

  @override
  String get syncFailedSheetTitle => 'Éléments non synchronisés';

  @override
  String get syncDiscardAction => 'Ignorer';

  @override
  String get syncFailedItemHint =>
      'Le serveur a refusé cet élément. Vous pouvez réessayer ou l\'ignorer.';

  @override
  String get barcodeScannerTitle => 'Scanner le code-barres';

  @override
  String get barcodeScannerHint =>
      'Pointez votre caméra vers le code-barres du produit';

  @override
  String get barcodeEnterManually => 'Saisir le code manuellement';

  @override
  String get barcodeToggleFlash => 'Activer/désactiver le flash';

  @override
  String get barcodeCameraDenied =>
      'L\'autorisation de la caméra est requise pour scanner. Vous pouvez toujours saisir le code manuellement.';

  @override
  String get barcodeCameraPermanentlyDenied =>
      'L\'accès à la caméra a été refusé de façon permanente. Ouvrez les Réglages ou saisissez le code manuellement.';

  @override
  String get openSettingsAction => 'Ouvrir les Réglages';

  @override
  String get barcodeMissingNutrition =>
      'Produit trouvé, mais ses données nutritionnelles sont incomplètes sur OpenFoodFacts. Vous pouvez les saisir manuellement.';

  @override
  String barcodeNotFoundManualHint(String code) {
    return 'Aucun produit ne correspond au code $code. Vous pouvez saisir cet aliment manuellement.';
  }

  @override
  String get enterFoodManually => 'Saisir l\'aliment manuellement';

  @override
  String get manualFoodTitle => 'Ajouter un aliment manuellement';

  @override
  String nutritionPerServing(String serving) {
    return 'Par portion ($serving)';
  }

  @override
  String get nutritionUnitPer100g => 'Pour 100 g';

  @override
  String get nutritionUnitPerServing => 'Par portion';

  @override
  String get servingsCountLabel => 'Nombre de portions';

  @override
  String get nutritionMissingValue => 'Non renseigné';

  @override
  String get reminderPermissionDenied =>
      'Les notifications sont désactivées. Autorisez-les pour recevoir vos rappels de repas.';

  @override
  String get reminderPermissionPermanentlyDenied =>
      'Les notifications sont bloquées dans les réglages système. Ouvrez les Réglages pour les autoriser.';

  @override
  String get reminderActiveSummary =>
      'Rappels de repas quotidiens programmés (heure d\'envoi approximative).';

  @override
  String get reminderChannelName => 'Rappels de repas';

  @override
  String get reminderChannelDesc =>
      'Rappels quotidiens pour enregistrer vos repas dans YakurtLife';

  @override
  String get reminderBreakfastTitle => 'L\'heure du petit-déjeuner';

  @override
  String get reminderBreakfastBody =>
      'Enregistrez votre petit-déjeuner dans YakurtLife pour suivre vos objectifs.';

  @override
  String get reminderLunchTitle => 'L\'heure du déjeuner';

  @override
  String get reminderLunchBody =>
      'N\'oubliez pas d\'enregistrer votre déjeuner dans YakurtLife.';

  @override
  String get reminderDinnerTitle => 'L\'heure du dîner';

  @override
  String get reminderDinnerBody =>
      'Enregistrez votre dîner dans YakurtLife pour compléter votre journal du jour.';

  @override
  String reminderTimeLabel(String time) {
    return 'Chaque jour à $time';
  }

  @override
  String get voiceListening => 'Écoute en cours… dites le nom d\'un aliment';

  @override
  String get voiceStopAction => 'Arrêter';

  @override
  String get voiceUnavailable =>
      'La recherche vocale n\'est pas disponible pour cette langue sur cet appareil.';

  @override
  String get voiceMicDenied =>
      'L\'autorisation du microphone est requise pour la recherche vocale.';

  @override
  String get voiceMicPermanentlyDenied =>
      'L\'accès au microphone a été refusé de façon permanente. Ouvrez les Réglages pour l\'activer.';

  @override
  String get voiceTimeout =>
      'Aucune voix détectée. Essayez de parler plus près du microphone.';

  @override
  String get voiceError =>
      'La recherche vocale s\'est arrêtée brusquement. Veuillez réessayer.';

  @override
  String get chartsProgressTitle => 'Graphiques de progression';

  @override
  String get chartRange7Days => '7 jours';

  @override
  String get chartRange30Days => '30 jours';

  @override
  String get chartWeightTrendTitle => 'Évolution du poids';

  @override
  String get chartWeightEmptyTitle => 'Pas assez de pesées datées';

  @override
  String get chartWeightEmptyBody =>
      'Enregistrez au moins 2 pesées datées pour voir votre courbe. Les anciennes entrées sans date sont exclues.';

  @override
  String chartWeightSemantics(int count, String latest) {
    return 'Graphique de poids avec $count entrées datées, dernier poids $latest kg.';
  }

  @override
  String get chartCaloriesTitle => 'Calories et macros';

  @override
  String chartGoalLineLabel(String kcal) {
    return 'Objectif : $kcal kcal';
  }

  @override
  String get chartCaloriesEmptyTitle =>
      'Aucune donnée nutritionnelle sur cette période';

  @override
  String get chartCaloriesEmptyBody =>
      'Enregistrez vos repas pour voir vos calories quotidiennes et vos macros ici.';

  @override
  String chartCaloriesSemantics(int days, String avg, String goal) {
    return 'Graphique des calories sur les $days derniers jours. Moyenne $avg kcal par jour saisi pour un objectif de $goal kcal.';
  }

  @override
  String get chartMacrosBreakdown => 'Macros moyens (jours enregistrés)';

  @override
  String chartTargetWeightLabel(String weight) {
    return 'Objectif : $weight kg';
  }

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingSexAgeTitle => 'Sexe et âge';

  @override
  String get onboardingSexAgeSubtitle =>
      'Utilisé uniquement pour calculer un objectif calorique quotidien sûr.';

  @override
  String get onboardingHeightWeightTitle => 'Taille et poids actuel';

  @override
  String get onboardingHeightWeightSubtitle =>
      'Utilisé pour estimer vos besoins énergétiques. Modifiable dans les Paramètres.';

  @override
  String get onboardingPaceSectionTitle => 'Rythme hebdomadaire';

  @override
  String get onboardingNameSkipHint =>
      'Facultatif — vous pouvez passer ou modifier cela dans les Paramètres.';

  @override
  String get tryWithoutSignIn => 'Essayer sans connexion';

  @override
  String get guestModeBadge => 'Mode invité';

  @override
  String get guestDefaultName => 'Invité';

  @override
  String get guestLocalOnlyTitle => 'Stocké uniquement sur cet appareil';

  @override
  String get guestLocalOnlyNotice =>
      'Vos données invité sont enregistrées uniquement sur cet appareil et seront perdues si vous désinstallez l\'app. Connectez-vous avec Google pour les sauvegarder.';

  @override
  String get guestBannerCompact => 'Mode invité · Sur cet appareil uniquement';

  @override
  String get guestSignInToBackup => 'Se connecter pour sauvegarder';

  @override
  String get guestSignInAction => 'Se connecter avec Google';

  @override
  String guestFeatureRequiresAccountTitle(String feature) {
    return 'Connectez-vous pour utiliser $feature';
  }

  @override
  String get guestFeatureRequiresAccountBody =>
      'Cette fonctionnalité nécessite un compte YakurtLife. Connectez-vous avec Google pour la débloquer et sauvegarder votre journal.';

  @override
  String get guestFeatureAiScan => 'Analyse photo IA';

  @override
  String get guestFeatureRewards => 'Séries et récompenses';

  @override
  String get guestFeaturePro => 'YakurtLife Pro';

  @override
  String get guestFeatureRecipePhoto => 'Recettes IA depuis une photo';

  @override
  String get guestMergedServerProfileKept =>
      'Connecté ! Votre profil existant a été conservé au lieu du profil invité. Vous pouvez le modifier dans les Paramètres.';

  @override
  String get guestMergedSuccess =>
      'Connecté ! Vos données invité ont été transférées sur votre compte et mises en file de synchronisation.';

  @override
  String get guestMergeFailed =>
      'Impossible de transférer vos données invité pour le moment. Elles restent en sécurité sur cet appareil.';

  @override
  String get guestOpenProfileSettings => 'Ouvrir Paramètres';

  @override
  String get guestClearDataTitle => 'Effacer les données invité';

  @override
  String get guestClearDataSubtitle =>
      'Supprimer toutes les données locales invité sur cet appareil';

  @override
  String get guestClearDataMessage =>
      'Tous les repas, poids, verres d\'eau et activités enregistrés en mode invité seront définitivement supprimés.';
}
