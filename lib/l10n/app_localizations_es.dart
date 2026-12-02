// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'YakurtLife';

  @override
  String get navDiary => 'Diario';

  @override
  String get navRecipes => 'Recetas';

  @override
  String get navProfile => 'Perfil';

  @override
  String get navPro => 'Pro';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get summary => 'Resumen';

  @override
  String get details => 'Detalles';

  @override
  String get eaten => 'Consumido';

  @override
  String get remaining => 'Restante';

  @override
  String get burned => 'Quemado';

  @override
  String get nutrition => 'Nutrición';

  @override
  String get more => 'Más';

  @override
  String get breakfast => 'Desayuno';

  @override
  String get lunch => 'Almuerzo';

  @override
  String get dinner => 'Cena';

  @override
  String get snacks => 'Tentempiés';

  @override
  String get calories => 'Calorías';

  @override
  String get protein => 'Proteína';

  @override
  String get carbs => 'Carbohidratos';

  @override
  String get carbohydrates => 'Carbohidratos';

  @override
  String get fat => 'Grasa';

  @override
  String get totalFat => 'Grasa total';

  @override
  String get kcal => 'kcal';

  @override
  String get kcalPerDay => 'kcal / día';

  @override
  String get goal => 'Objetivo';

  @override
  String get meals => 'Comidas';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get confirm => 'Confirmar';

  @override
  String get close => 'Cerrar';

  @override
  String get retry => 'Reintentar';

  @override
  String get edit => 'Editar';

  @override
  String get delete => 'Eliminar';

  @override
  String get add => 'Añadir';

  @override
  String get apply => 'Aplicar';

  @override
  String get done => 'Listo';

  @override
  String doneCount(int count) {
    return 'Listo · $count añadidos';
  }

  @override
  String get back => 'Atrás';

  @override
  String get continueBtn => 'Continuar';

  @override
  String get getStarted => 'Empezar';

  @override
  String get reset => 'Restablecer';

  @override
  String get update => 'Actualizar';

  @override
  String get search => 'Buscar';

  @override
  String get camera => 'Cámara';

  @override
  String get barcode => 'Código de barras';

  @override
  String get voiceText => 'Voz/Texto';

  @override
  String get share => 'Compartir';

  @override
  String get preparingShare => 'Preparando para compartir…';

  @override
  String get errorTitle => 'Error';

  @override
  String get loadingEllipsis => 'Cargando…';

  @override
  String get notSignedIn => 'Sesión no iniciada';

  @override
  String get yes => 'Sí';

  @override
  String get other => 'Otro';

  @override
  String get stepsUnit => 'pasos';

  @override
  String get daysUnit => 'días';

  @override
  String get minUnit => 'min';

  @override
  String get cupsUnit => 'vasos';

  @override
  String get activeStatus => 'Activo';

  @override
  String get disabledStatus => 'Desactivado';

  @override
  String get errorDefault =>
      'Hubo un problema de conexión. Inténtalo de nuevo.';

  @override
  String get errorTimeout =>
      'El servidor tarda demasiado en responder. Inténtalo de nuevo en un momento.';

  @override
  String get errorNetwork =>
      'No se puede conectar al servidor. Comprueba tu conexión a internet.';

  @override
  String get errorUnauthorized =>
      'Tu sesión ha expirado. Inicia sesión de nuevo.';

  @override
  String get errorRateLimited =>
      'Has usado el límite diario de análisis de comida. Habrá nuevos escaneos a medianoche.';

  @override
  String get errorImageTooLarge => 'La imagen debe pesar menos de 150 KB.';

  @override
  String get errorProfileUnavailable => 'Perfil no disponible.';

  @override
  String get signInFailed => 'Error al iniciar sesión. Inténtalo de nuevo.';

  @override
  String get noSavedProfileFound =>
      'No se encontró un perfil guardado para esta cuenta. Verifica tu cuenta de Google o tu conexión.';

  @override
  String get welcomeHeadline =>
      'Alimentación equilibrada,\nalineada con tu objetivo.';

  @override
  String get welcomeSubtitle =>
      'Registra tus comidas y controla tu nutrición cada día.';

  @override
  String get welcomeBenefitPhoto => 'Analiza comidas desde fotos';

  @override
  String get welcomeBenefitMacros => 'Controla calorías y macros';

  @override
  String get welcomeBenefitGoals => 'Objetivos adaptados a ti';

  @override
  String get welcomeHaveAccount => 'Ya tengo una cuenta';

  @override
  String onboardingStepOf(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get onboardingPrivacyHint =>
      'Esta información solo se usa para personalizar tus objetivos.';

  @override
  String get onboardingEyebrowGoal => 'OBJETIVO';

  @override
  String get onboardingEyebrowRate => 'RITMO';

  @override
  String get onboardingEyebrowBody => 'DATOS CORPORALES';

  @override
  String get onboardingEyebrowTarget => 'TU OBJETIVO';

  @override
  String get onboardingEyebrowActivity => 'ACTIVIDAD';

  @override
  String get onboardingEyebrowDiet => 'HÁBITOS ALIMENTARIOS';

  @override
  String get onboardingEyebrowMeals => 'HORARIO DE COMIDAS';

  @override
  String get onboardingEyebrowRecovery => 'RECUPERACIÓN';

  @override
  String get onboardingEyebrowPersonal => 'PERSONALIZAR';

  @override
  String get onboardingGoalTitle => '¿Qué te gustaría lograr?';

  @override
  String get onboardingGoalSubtitle =>
      'Personalizaremos tu plan según tu objetivo.';

  @override
  String get onboardingRateTitle => '¿A qué ritmo quieres avanzar?';

  @override
  String get onboardingRateSubtitle =>
      'Esta estimación es solo un punto de partida; podrás ajustarla después.';

  @override
  String get onboardingSexTitle => '¿Cuál es tu sexo biológico?';

  @override
  String get onboardingSexSubtitle =>
      'Esto ayuda a estimar mejor tus necesidades diarias de energía.';

  @override
  String get onboardingNameTitle => '¿Cómo quieres que te llamemos?';

  @override
  String get onboardingNameSubtitle =>
      'Tu nombre aparecerá en los saludos y en tu plan.';

  @override
  String get onboardingNameLabel => 'Tu nombre';

  @override
  String get onboardingNameHint => 'Escribe tu nombre';

  @override
  String get onboardingWelcomeGreeting => 'Bienvenido/a,';

  @override
  String get onboardingWelcomePlain => 'Bienvenido/a';

  @override
  String get onboardingWelcomeMessage =>
      'Completemos unos pocos datos para crear tu plan personalizado.';

  @override
  String get onboardingAgeTitle => '¿Cuántos años tienes?';

  @override
  String get onboardingAgeSubtitle =>
      'La edad influye en la energía que usa tu cuerpo.';

  @override
  String get onboardingAgeUnit => 'años';

  @override
  String get onboardingHeightTitle => '¿Cuál es tu estatura?';

  @override
  String get onboardingHeightSubtitle =>
      'Ajusta el control a la medida más cercana.';

  @override
  String get onboardingWeightTitle => '¿Cuál es tu peso actual?';

  @override
  String get onboardingWeightSubtitle =>
      'Se usa como punto de partida para seguir tu progreso.';

  @override
  String get onboardingTargetWeightTitle => '¿Cuál es tu peso objetivo?';

  @override
  String get onboardingTargetWeightSubtitle =>
      'Puedes cambiar tu objetivo en cualquier momento.';

  @override
  String get onboardingActivityTitle =>
      '¿Cuál es tu nivel de actividad diaria?';

  @override
  String get onboardingActivitySubtitle =>
      'Elige la opción más cercana a tu semana habitual.';

  @override
  String get onboardingDietTitle => '¿Sigues alguna dieta especial?';

  @override
  String get onboardingDietSubtitle => 'Elige lo que mejor se adapte a ti.';

  @override
  String get onboardingMealsTitle => '¿Cuántas comidas sueles hacer al día?';

  @override
  String get onboardingMealsSubtitle =>
      'Tu plan repartirá las calorías diarias entre estas comidas.';

  @override
  String get onboardingExerciseTitle => '¿Con qué frecuencia haces ejercicio?';

  @override
  String get onboardingExerciseSubtitle => 'Promedio de sesiones por semana.';

  @override
  String get onboardingSleepTitle => '¿Cuántas horas sueles dormir?';

  @override
  String get onboardingSleepSubtitle =>
      'El sueño favorece la energía y la recuperación.';

  @override
  String get optGoalLoseDetail => 'Reduce grasa a un ritmo sostenible';

  @override
  String get optGoalMaintain => 'Mantener peso';

  @override
  String get optGoalMaintainDetail => 'Come de forma equilibrada cada día';

  @override
  String get optGoalGainDetail => 'Gana peso de forma saludable';

  @override
  String get optRateSlow => 'Lento';

  @override
  String get optRateSlowDetail => 'Cambios pequeños y fáciles de mantener';

  @override
  String get optRateModerate => 'Constante';

  @override
  String get optRateModerateDetail => 'Equilibrio entre progreso y hábitos';

  @override
  String get optRateFast => 'Más rápido';

  @override
  String get optRateFastDetail => 'Ajuste diario mayor';

  @override
  String get optSexFemaleDetail => 'Usa fórmula fisiológica femenina';

  @override
  String get optSexMaleDetail => 'Usa fórmula fisiológica masculina';

  @override
  String get optActSedentaryDetail => 'Principalmente sentado, poco ejercicio';

  @override
  String get optActLightDetail => 'Ejercicio 1–3 días por semana';

  @override
  String get optActModerateDetail => 'Ejercicio 3–5 días por semana';

  @override
  String get optActActiveDetail => 'Ejercicio intenso 6–7 días por semana';

  @override
  String get optActVeryActiveDetail =>
      'Trabajo físico y entrenamiento frecuente';

  @override
  String get optDietNoneDetail => 'Como de todo';

  @override
  String get optDietVegetarianDetail => 'Sin carne';

  @override
  String get optDietVeganDetail => 'Sin productos animales';

  @override
  String get optDietGlutenFreeDetail => 'Limitar trigo y gluten';

  @override
  String get optDietDairyFreeDetail => 'Evitar leche y lácteos';

  @override
  String get optMeals2 => '2 comidas';

  @override
  String get optMeals2Detail => 'Comidas más grandes';

  @override
  String get optMeals3 => '3 comidas';

  @override
  String get optMeals3Detail => 'Desayuno, almuerzo y cena';

  @override
  String get optMeals4 => '4 comidas';

  @override
  String get optMeals4Detail => 'Repartidas durante el día';

  @override
  String get optMeals5 => '5 o más comidas';

  @override
  String get optMeals5Detail => 'Varias comidas pequeñas';

  @override
  String get optExNever => 'Rara vez';

  @override
  String get optExNeverDetail => 'Sin rutina fija todavía';

  @override
  String get optEx12 => '1–2 sesiones';

  @override
  String get optEx12Detail => 'Entrenamientos ocasionales';

  @override
  String get optEx34 => '3–4 sesiones';

  @override
  String get optEx34Detail => 'Rutina constante';

  @override
  String get optEx5Plus => '5 o más sesiones';

  @override
  String get optEx5PlusDetail => 'Entrenamiento frecuente';

  @override
  String get optSleepLess6 => 'Menos de 6 horas';

  @override
  String get optSleepLess6Detail => 'Suelo dormir tarde o poco';

  @override
  String get optSleep67 => '6–7 horas';

  @override
  String get optSleep67Detail => 'Duración moderada';

  @override
  String get optSleep78 => '7–8 horas';

  @override
  String get optSleep78Detail => 'Rango habitual';

  @override
  String get optSleep8Plus => 'Más de 8 horas';

  @override
  String get optSleep8PlusDetail => 'Mayor descanso';

  @override
  String get planEyebrow => 'TU PLAN';

  @override
  String planReadyTitle(String name) {
    return '$name, tu plan está listo';
  }

  @override
  String planGoalPaceSubtitle(String goal, String rate) {
    return '$goal · Ritmo $rate';
  }

  @override
  String get planEnergyTarget => 'OBJETIVO ENERGÉTICO';

  @override
  String get planNutritionTarget => 'OBJETIVO NUTRICIONAL';

  @override
  String get planMealSplitTitle => 'Reparto sugerido de comidas';

  @override
  String get morningSnack => 'Merienda de mañana';

  @override
  String get afternoonSnack => 'Merienda de tarde';

  @override
  String get planSafetyMaintenance =>
      'Tu objetivo se mantuvo en calorías de mantenimiento para cuidar tu salud.';

  @override
  String planSafetyFloor(int calories) {
    return 'Tu objetivo se mantuvo en el mínimo seguro ($calories kcal/día) para evitar un déficit excesivo.';
  }

  @override
  String get planDisclaimer =>
      'Esta es una estimación inicial. Ajústala según cómo te sientas y el consejo profesional.';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get signInSaveHint =>
      'Inicia sesión para guardar tu perfil y sincronizar tu diario.';

  @override
  String get history => 'Historial';

  @override
  String get foodDiary => 'Diario de alimentos';

  @override
  String foodsCount(int count) {
    return '$count alimentos';
  }

  @override
  String get noFoodToday => 'Aún no has registrado alimentos hoy';

  @override
  String get noFoodThisDay => 'No hay alimentos registrados este día';

  @override
  String get tapPlusFirstMeal =>
      'Toca + en Nutrición para registrar tu primera comida.';

  @override
  String get couldNotDeleteMeal =>
      'No se pudo eliminar la comida. Comprueba tu conexión.';

  @override
  String get chooseDiaryDate => 'Elegir fecha del diario';

  @override
  String openMealTooltip(String meal) {
    return 'Abrir $meal';
  }

  @override
  String addMealTooltip(String meal) {
    return 'Añadir a $meal';
  }

  @override
  String get measurements => 'Medidas';

  @override
  String get weight => 'Peso';

  @override
  String get weightGoal => 'Objetivo de peso';

  @override
  String get dailyTargetAdjustsWeight =>
      'El objetivo diario se ajusta con tu peso';

  @override
  String get decreaseWeightTooltip => 'Reducir 0,1 kg';

  @override
  String get increaseWeightTooltip => 'Aumentar 0,1 kg';

  @override
  String get fasting => 'Ayuno';

  @override
  String get fastingPromoDesc =>
      'Gestiona tu rutina de ayuno · planifica y registra tus ayunos.';

  @override
  String get goToFasting => 'Ir al ayuno';

  @override
  String get water => 'Agua';

  @override
  String waterCupSemantic(int index, int total) {
    return 'Vaso de agua $index de $total';
  }

  @override
  String get activities => 'Actividades';

  @override
  String get kcalBurned => 'kcal quemadas';

  @override
  String get connect => 'Conectar';

  @override
  String get trackStepsManually => 'Registrar pasos manualmente';

  @override
  String get healthConnectDenied => 'No se concedió permiso a Health Connect.';

  @override
  String healthConnectSynced(int steps) {
    return 'Se sincronizaron $steps pasos desde Health Connect.';
  }

  @override
  String get healthConnectSetupHint =>
      'Instala y configura Health Connect y conecta apps como Samsung Health.';

  @override
  String get addActivity => 'Añadir actividad';

  @override
  String get custom => 'Personalizar';

  @override
  String get searchActivities => 'Buscar actividades';

  @override
  String get addPersonalActivity => 'Añadir actividad personal';

  @override
  String get activityName => 'Nombre de la actividad';

  @override
  String get duration => 'Duración';

  @override
  String get distance => 'Distancia';

  @override
  String get note => 'Nota';

  @override
  String get howWasYourDay => '¿Cómo estuvo tu día?';

  @override
  String get addNote => 'Añadir nota';

  @override
  String get addANote => 'Escribe una nota';

  @override
  String get saveNote => 'Guardar nota';

  @override
  String get trackFeelings => 'Registra tu salud y estado de ánimo';

  @override
  String get mood1 => 'No muy bien';

  @override
  String get mood2 => 'Regular';

  @override
  String get mood3 => 'Bien';

  @override
  String get mood4 => 'Muy bien';

  @override
  String get mood5 => 'Excelente';

  @override
  String get deleteMealTitle => '¿Eliminar comida?';

  @override
  String deleteMealConfirm(String name) {
    return '¿Eliminar “$name” de tu diario?';
  }

  @override
  String get cameraTitle => 'Escáner de comida';

  @override
  String get cameraNoDevice => 'No se encontró cámara en este dispositivo.';

  @override
  String get cameraPermissionDenied =>
      'YakurtLife necesita permiso de cámara. Actívalo en Ajustes.';

  @override
  String get cameraOpenFailed =>
      'No se pudo abrir la cámara en este dispositivo.';

  @override
  String get cameraOpening => 'Abriendo cámara…';

  @override
  String get cameraNotReady =>
      'La cámara aún no está lista. Inténtalo de nuevo.';

  @override
  String get cameraCaptureFailed =>
      'No se pudo tomar la foto. Inténtalo de nuevo.';

  @override
  String get cameraGalleryFailed =>
      'No se pudo abrir la galería. Revisa los permisos en Ajustes.';

  @override
  String get cameraEmptyConverted =>
      'La imagen procesada está vacía. Elige otra foto.';

  @override
  String get cameraUnsupportedImage =>
      'No se pudo procesar esta imagen. Usa JPEG, PNG o WebP.';

  @override
  String get cameraFrameHint => 'Coloca tu comida en el marco y pulsa capturar';

  @override
  String get cameraAiNote =>
      'Las fotos se envían a la IA para estimar la nutrición';

  @override
  String get cameraGallery => 'Galería';

  @override
  String get cameraTips => 'Consejos';

  @override
  String get cameraAnalyzing => 'Analizando…';

  @override
  String get cameraPreparingImage => 'Preparando imagen…';

  @override
  String get cameraCalculating => 'Estimando calorías y nutrición…';

  @override
  String get upgradePro => 'Obtener Pro';

  @override
  String get cameraTipsTitle => 'Consejos para mejores resultados';

  @override
  String get cameraTip1 => 'Fotografía desde arriba para ver todo el plato';

  @override
  String get cameraTip2 => 'Usa buena luz y evita el contraluz';

  @override
  String get cameraTip3 =>
      'Incluye una referencia de tamaño para estimar la porción';

  @override
  String get cameraTip4 => 'Enfócate en un plato principal por foto';

  @override
  String get cameraTip5 => 'Evita fotografiar a través de vidrio o envases';

  @override
  String get cameraTip6 =>
      'Acércate más en porciones pequeñas para mayor precisión';

  @override
  String get analysisBadge => 'RESULTADO DEL ANÁLISIS';

  @override
  String get editResultTooltip => 'Editar resultado';

  @override
  String get mealSectionLabel => 'COMIDA';

  @override
  String get nutritionInfo => 'Datos nutricionales';

  @override
  String get resultDisclaimer =>
      'Las estimaciones pueden variar. Puedes editar los valores antes de guardar.';

  @override
  String get savedToDiary => 'Guardado en el diario';

  @override
  String get savingEllipsis => 'Guardando…';

  @override
  String get saveToDiary => 'Guardar en el diario';

  @override
  String mealSavedToast(String name) {
    return 'Se guardó $name en el diario.';
  }

  @override
  String get shareAnalysisFooter => 'Estimación nutricional · YakurtLife';

  @override
  String get sharePrepareFailed =>
      'No se pudo preparar la imagen para compartir.';

  @override
  String get feedbackThanks =>
      'Gracias: tus comentarios ayudan a mejorar las estimaciones.';

  @override
  String get feedbackQuestion => '¿Fue precisa esta estimación?';

  @override
  String get needsCorrection => 'Necesita corrección';

  @override
  String get whatWasWrong => '¿Qué estuvo mal?';

  @override
  String get reasonWrongFood => 'Alimento incorrecto';

  @override
  String get reasonPortion => 'Tamaño de porción';

  @override
  String get reasonNutrition => 'Valores nutricionales';

  @override
  String get feedbackSendFailed => 'No se pudo enviar el feedback.';

  @override
  String get editEstimateTitle => 'Editar estimación';

  @override
  String get foodNameLabel => 'Nombre del alimento';

  @override
  String get servingLabel => 'Porción';

  @override
  String get editValidationError =>
      'Revisa el nombre, la porción y los valores nutricionales.';

  @override
  String get searchFoodOnline => 'Buscar alimentos en línea';

  @override
  String get foodsHeading => 'Alimentos';

  @override
  String get onlineResults => 'Resultados en línea';

  @override
  String get noFoodFound =>
      'No se encontraron alimentos. Prueba en inglés o añade manualmente.';

  @override
  String get barcodeLookupTitle => 'Buscar código de barras';

  @override
  String get barcodeInputLabel => 'Introduce el código de barras';

  @override
  String get lookupAction => 'Buscar';

  @override
  String get barcodeNotFound =>
      'No se encontró ningún producto con este código.';

  @override
  String get nutritionPer100g => 'Nutrición estimada por 100 g';

  @override
  String get servingRangeError => 'Introduce una porción entre 1 y 3000 g.';

  @override
  String get addToDiary => 'Añadir al diario';

  @override
  String addedToMealToast(String food, String meal) {
    return 'Se añadió $food a $meal';
  }

  @override
  String get voiceInputTip =>
      'Toca la barra de búsqueda y usa el micrófono del teclado.';

  @override
  String get fastingSubtitle => 'Controla tus ventanas de ayuno y comida';

  @override
  String get fastingActiveBadge => 'EN AYUNO';

  @override
  String get fastingPlanBadge => 'PLAN DE HOY';

  @override
  String get fastedLabel => 'en ayuno';

  @override
  String get fastingHoursLabel => 'horas de ayuno';

  @override
  String fastingWindowActive(String start, String end) {
    return 'Inicio $start  ·  Fin estimado $end';
  }

  @override
  String fastingScheduleInfo(int fast, int eat) {
    return 'Horario $fast:$eat  ·  Ayuna $fast h, come $eat h';
  }

  @override
  String fastingSavedToast(String duration) {
    return 'Sesión de ayuno de $duration guardada';
  }

  @override
  String get endFasting => 'Terminar ayuno';

  @override
  String get startFasting => 'Iniciar ayuno';

  @override
  String get chooseFastingSchedule => 'Elige tu horario de ayuno';

  @override
  String get fastingExampleHint =>
      'Por ejemplo, 16:8 significa ayunar 16 horas y comer en una ventana de 8 horas.';

  @override
  String get fastingHistoryEmpty => 'Las sesiones completadas aparecerán aquí.';

  @override
  String get fastingTipTitle => 'Empieza con calma';

  @override
  String get fastingTipBody =>
      'Elige un horario adaptado a tu rutina. Detente si no te sientes bien.';

  @override
  String get chooseDate => 'Elegir fecha';

  @override
  String get activeDaysLabel => 'Activo';

  @override
  String activeDaysCount(int count) {
    return '$count días';
  }

  @override
  String get greenDaysLabel => 'Días verdes';

  @override
  String get shareSuccess => 'Comparte tu progreso';

  @override
  String get noMealsRecordedDay => 'No hay comidas registradas este día.';

  @override
  String get viewDayDetails => 'Ver detalles del día';

  @override
  String get noMealsForSlot => 'Aún no hay alimentos para esta comida.';

  @override
  String get trackNow => 'Registrar ahora';

  @override
  String get addMore => 'Añadir más';

  @override
  String get shareToApps => 'Compartir en apps';

  @override
  String get activityCaloriesBurned => 'Calorías quemadas por actividad';

  @override
  String get remainingCalories => 'Calorías restantes';

  @override
  String get noNutritionDataDay =>
      'Aún no hay datos nutricionales para este día.';

  @override
  String get noFoodLoggedYet => 'Aún no hay alimentos registrados.';

  @override
  String get editServing => 'Editar porción';

  @override
  String get editServingHint =>
      'Ajusta la cantidad; las calorías y macros se recalculan.';

  @override
  String get approximateWeight => 'Peso aproximado';

  @override
  String get amount => 'Cantidad';

  @override
  String get unit => 'Unidad';

  @override
  String get servingSaveFailed => 'No se pudo guardar la porción.';

  @override
  String get unitEggs => 'Huevos';

  @override
  String get unitPieces => 'Unidades';

  @override
  String get unitCup => 'Taza';

  @override
  String get unitTbsp => 'Cucharadas';

  @override
  String get unitTsp => 'Cucharaditas';

  @override
  String get streakAndDiamonds => 'Racha y diamantes';

  @override
  String get yourNextMilestone => 'Tu próximo hito';

  @override
  String get thisWeek => 'Esta semana';

  @override
  String get todaysDiamondChests => 'Cofres de diamantes de hoy';

  @override
  String get chestsHint =>
      'Registra el desayuno, almuerzo o cena para abrir un cofre. Reclámalo para guardar tus diamantes.';

  @override
  String get chestClaimedToast => '¡Se añadieron 5 diamantes a tu saldo!';

  @override
  String get streakShop => 'Tienda de rachas';

  @override
  String get shieldAddedToast =>
      'El escudo de racha se añadió a tu inventario.';

  @override
  String get shieldLimitToast => 'Puedes tener hasta 2 escudos.';

  @override
  String get shieldNeedDiamondsToast =>
      'Necesitas 60 diamantes para obtener un escudo.';

  @override
  String get rewardsSyncNote =>
      'Las recompensas se sincronizan con tu cuenta. Un escudo protege un día perdido automáticamente.';

  @override
  String get chestMorningTitle => 'Cofre de energía matutina';

  @override
  String get chestMorningSub => 'Registra el desayuno para desbloquearlo.';

  @override
  String get chestMiddayTitle => 'Cofre de equilibrio del mediodía';

  @override
  String get chestMiddaySub =>
      'Registra el almuerzo o un tentempié para desbloquearlo.';

  @override
  String get chestEveningTitle => 'Cofre de energía nocturna';

  @override
  String get chestEveningSub => 'Registra la cena para desbloquearlo.';

  @override
  String get dayStreak => 'días seguidos';

  @override
  String get loggedTodayTitle => 'Ya registraste comida hoy. ¡Sigue así!';

  @override
  String get trackFoodStreakTitle =>
      'Registra un alimento para mantener tu racha.';

  @override
  String get loggedTodaySub => 'Vuelve mañana para sumar otro día.';

  @override
  String get trackFoodStreakSub =>
      'Registra un alimento al día para mantener viva la llama.';

  @override
  String get longestStreak => 'Racha más larga';

  @override
  String milestoneDays(int target) {
    return 'Hito de $target días';
  }

  @override
  String reachTargetEarn(int target, int reward) {
    return 'Llega a $target días para ganar $reward diamantes';
  }

  @override
  String get claimed5Diamonds => 'Reclamado · 5 diamantes';

  @override
  String get claim5Diamonds => 'Reclamar 5 diamantes';

  @override
  String get collected => 'Recogido';

  @override
  String get locked => 'Bloqueado';

  @override
  String get streakShield => 'Escudo de racha';

  @override
  String get streakShieldDesc => 'Protege tu racha si te saltas un día.';

  @override
  String get owned => 'En posesión';

  @override
  String get getAction => 'Obtener';

  @override
  String get accountAndGoals => 'Cuenta y objetivos';

  @override
  String get settings => 'Ajustes';

  @override
  String get weightProgress => 'Progreso del peso';

  @override
  String get addFirstWeight => 'Añade tu primer peso para seguir tu progreso';

  @override
  String get entries => 'registros';

  @override
  String get previous => 'Anterior';

  @override
  String get weightSavedDevice => 'El peso se guarda en este dispositivo.';

  @override
  String get dailyGoal => 'Objetivo diario';

  @override
  String get nutritionGoals => 'Objetivos nutricionales';

  @override
  String get overview => 'Resumen';

  @override
  String get aboutYakurtLife => 'Acerca de YakurtLife';

  @override
  String get yourNutritionCompanion => 'Tu compañero de nutrición';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get signOutOnDevice => 'Cerrar sesión en este dispositivo';

  @override
  String get updateWeight => 'Actualizar peso';

  @override
  String get calorieGoal => 'Objetivo de calorías';

  @override
  String get dailyCalories => 'Calorías diarias';

  @override
  String get signOutQuestion => '¿Cerrar sesión?';

  @override
  String get signOutReenterHint =>
      'Puedes volver a iniciar sesión con Google cuando quieras.';

  @override
  String get stay => 'Quedarme';

  @override
  String get adminCenter => 'Centro de administración';

  @override
  String get adminCenterSubtitle => 'Gestiona usuarios y revisa métricas';

  @override
  String get buddyTitle => 'Creemos hábitos saludables juntos';

  @override
  String get buddySubtitle => 'Invita a un amigo a seguir tus objetivos';

  @override
  String get inviteCopied => 'Invitación copiada';

  @override
  String get invite => 'Invitar';

  @override
  String get inviteShareMessage => '¡Sigue tu nutrición conmigo en YakurtLife!';

  @override
  String get yakurtLifeAccount => 'Cuenta de YakurtLife';

  @override
  String get googleConnected => 'Google conectado';

  @override
  String get energy => 'Energía';

  @override
  String get foodsLogged => 'Alimentos registrados';

  @override
  String get kcalToday => 'Kcal hoy';

  @override
  String get settingsAccount => 'Cuenta';

  @override
  String get settingsMyGoals => 'Mis objetivos';

  @override
  String get settingsDiaryWater => 'Diario e hidratación';

  @override
  String get settingsReminders => 'Recordatorios';

  @override
  String get settingsUnits => 'Unidades';

  @override
  String get settingsFoodCountry => 'País de recetas';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get themeSystem => 'Predeterminado del sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get settingsHelpFaq => 'Ayuda y preguntas frecuentes';

  @override
  String get needHelp => '¿Necesitas ayuda?';

  @override
  String get contactSupport => 'Contacta soporte en support@yakurtlife.com.';

  @override
  String get friendlyCompanion => 'Tu compañero de nutrición.';

  @override
  String get userId => 'ID de usuario';

  @override
  String get emailAddress => 'Correo electrónico';

  @override
  String get subscription => 'Suscripción';

  @override
  String get manageProPlan => 'Gestiona tu plan YakurtLife Pro';

  @override
  String get resetSubtitle =>
      'Elimina los datos registrados y vuelve a empezar';

  @override
  String get logOut => 'Cerrar sesión';

  @override
  String get logOutSubtitle =>
      'Cierra sesión de esta cuenta en este dispositivo';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountSubtitle =>
      'Elimina permanentemente tu cuenta y datos';

  @override
  String get resetAccountTitle => '¿Restablecer datos de la cuenta?';

  @override
  String get resetAccountMessage =>
      'Esto elimina tu perfil, diario, historial de peso, recompensas y uso de escaneo. Tu cuenta y suscripción siguen activas.';

  @override
  String get deleteAccountTitle => '¿Eliminar tu cuenta?';

  @override
  String get deleteAccountMessage =>
      'Esto elimina permanentemente la cuenta y todos sus datos.';

  @override
  String get uploadProfilePhoto => 'Subir foto de perfil';

  @override
  String get firstName => 'Nombre';

  @override
  String get lastName => 'Apellido';

  @override
  String get city => 'Ciudad';

  @override
  String get sex => 'Sexo';

  @override
  String get female => 'Mujer';

  @override
  String get male => 'Hombre';

  @override
  String get preferNotToSay => 'Prefiero no decirlo';

  @override
  String get dietaryPreference => 'Preferencia alimentaria';

  @override
  String get noPreference => 'Sin preferencias';

  @override
  String get vegetarian => 'Vegetariano';

  @override
  String get vegan => 'Vegano';

  @override
  String get glutenFree => 'Sin gluten';

  @override
  String get dairyFree => 'Sin lácteos';

  @override
  String get dateOfBirth => 'Fecha de nacimiento';

  @override
  String get notSet => 'Sin definir';

  @override
  String get height => 'Estatura';

  @override
  String get loseWeight => 'Perder peso';

  @override
  String get eatHealthier => 'Comer más sano';

  @override
  String get gainWeight => 'Ganar peso';

  @override
  String get buildMuscle => 'Ganar músculo';

  @override
  String get startingWeight => 'Peso inicial';

  @override
  String get goalWeight => 'Peso objetivo';

  @override
  String get activityLevel => 'Nivel de actividad';

  @override
  String get sedentary => 'Sedentario';

  @override
  String get light => 'Ligero';

  @override
  String get moderate => 'Moderado';

  @override
  String get active => 'Activo';

  @override
  String get veryActive => 'Muy activo';

  @override
  String get weeklyGoal => 'Objetivo semanal';

  @override
  String get slowAndSteady => 'Lento y constante';

  @override
  String get balanced => 'Equilibrado';

  @override
  String get ambitious => 'Ambicioso';

  @override
  String get stepsLabel => 'Pasos';

  @override
  String get dailyCalorieGoal => 'Objetivo diario de calorías';

  @override
  String get waterGoal => 'Objetivo de agua';

  @override
  String get waterGoalSub => 'Cambia tu objetivo diario de hidratación';

  @override
  String get diarySub => 'Historial de comidas y totales diarios';

  @override
  String get waterGoalMl => 'Objetivo de agua (ml)';

  @override
  String get waterGoalOz => 'Objetivo de agua (fl oz)';

  @override
  String get remindersEnabled => 'Recordatorios activados';

  @override
  String get remindersMealsHint => 'Elige las comidas que quieres recordar';

  @override
  String get reminderSchedule => 'Horario de recordatorios';

  @override
  String get reminderNotEnabled =>
      'La programación de notificaciones aún no está habilitada en esta versión.';

  @override
  String get unitsMetric => 'Métrico · kg, cm, ml';

  @override
  String get unitsImperial => 'Imperial · lb, in, fl oz';

  @override
  String get chooseRecipeCountry =>
      'Elige el país de la base de recetas usada en Descubrir.';

  @override
  String get completeProfileFirst => 'Completa tu perfil primero.';

  @override
  String get profileSaved => 'Perfil guardado.';

  @override
  String get welcomeToRecipes => '¡Bienvenido a las recetas!';

  @override
  String get recipesIntro1 =>
      'Convierte tu experiencia culinaria en una aventura divertida y gratificante.';

  @override
  String get recipesIntro2 =>
      'Empecemos con unas preguntas sobre tus hábitos y preferencias al cocinar.';

  @override
  String get showMeRecipes => 'Ver recetas';

  @override
  String get cookingLevelQuestion => '¿Cuál es tu nivel de cocina?';

  @override
  String get cookingTimeQuestion => '¿Cuánto tiempo tienes?';

  @override
  String get foodPrefQuestion => '¿Qué tipo de comida prefieres?';

  @override
  String get canChangePrefsAnytime =>
      'Puedes cambiar estas preferencias cuando quieras.';

  @override
  String get wizardBeginner => 'Principiante';

  @override
  String get wizardBeginnerSub => 'Estoy aprendiendo lo básico';

  @override
  String get wizardHomeCook => 'Cocinero aficionado';

  @override
  String get wizardHomeCookSub => 'Cocino platos que ya conozco';

  @override
  String get wizardConfident => 'Avanzado';

  @override
  String get wizardConfidentSub => 'Me gusta probar técnicas nuevas';

  @override
  String get wizardUnder20 => 'Menos de 20 min';

  @override
  String get wizardUnder20Sub => 'Recetas rápidas';

  @override
  String get wizardUnder45 => 'Menos de 45 min';

  @override
  String get wizardUnder45Sub => 'Un poco más de tiempo';

  @override
  String get wizardAnyTime => 'Cualquier duración';

  @override
  String get wizardAnyTimeSub => 'Sin límite de tiempo';

  @override
  String get wizardShowAllSub => 'Mostrar todas las recetas';

  @override
  String get wizardPlantForwardSub => 'Ideas con más vegetales';

  @override
  String get wizardPlantBasedSub => 'Recetas vegetales';

  @override
  String get filterRecipes => 'Filtrar recetas';

  @override
  String get filterMetadataNote =>
      'Los filtros buscan en títulos, categorías e ingredientes disponibles.';

  @override
  String seeRecipesCount(int count) {
    return 'Ver $count recetas';
  }

  @override
  String get groceryList => 'Lista de compras';

  @override
  String get clearAll => 'Borrar todo';

  @override
  String get emptyGroceryHint =>
      'Añade ingredientes de una receta para verlos aquí.';

  @override
  String itemsCheckedCount(int checked, int total) {
    return '$checked de $total marcados';
  }

  @override
  String get removeItem => 'Quitar elemento';

  @override
  String get finishShopping => 'Terminar compra · eliminar marcados';

  @override
  String get searchRecipesHint => 'Buscar recetas de todo el mundo';

  @override
  String get findRecipesFromPhoto =>
      'Buscar recetas desde una foto de ingredientes';

  @override
  String get discover => 'Descubrir';

  @override
  String get myFavorites => 'Mis favoritos';

  @override
  String get popularCategories => 'Categorías populares';

  @override
  String get exploreByCountry => 'Explorar por país';

  @override
  String recipeDatabaseLabel(String country) {
    return 'Base de recetas: $country';
  }

  @override
  String recipesFromCountry(String country) {
    return 'Recetas de $country';
  }

  @override
  String get searchResults => 'Resultados de búsqueda';

  @override
  String get noFavoriteRecipes => 'Aún no tienes recetas favoritas.';

  @override
  String get noRecipesFound => 'No se encontraron recetas.';

  @override
  String get themealdbFooter =>
      'Datos de TheMealDB · algunas recetas no incluyen valores nutricionales.';

  @override
  String get recipeCatalogError =>
      'No se pudo conectar al catálogo. Comprueba tu conexión a Internet.';

  @override
  String get recipeLoadError =>
      'No se pudieron cargar estas recetas. Inténtalo de nuevo.';

  @override
  String get recipeCategoryError =>
      'No se pudo cargar esta categoría. Inténtalo de nuevo.';

  @override
  String get recipeSearchError =>
      'La búsqueda en línea no está disponible temporalmente.';

  @override
  String get recipeDetailsUnavailable => 'Los detalles no están disponibles.';

  @override
  String get translatingRecipe => 'Traduciendo receta…';

  @override
  String get translationUnavailable =>
      'Traducción no disponible; se muestra el original.';

  @override
  String get ingredients => 'Ingredientes';

  @override
  String get cookingSteps => 'Pasos de preparación';

  @override
  String get sourceLabel => 'Fuente';

  @override
  String get addIngredientsToBasket => 'Añadir ingredientes a la cesta';

  @override
  String get addIngredientsToGrocery => 'Añadir ingredientes a la lista';

  @override
  String get ingredientsAddedToast =>
      'Ingredientes añadidos a tu lista de compras.';

  @override
  String get recipeDetailsAction => 'Detalles de la receta';

  @override
  String get addFavoriteTooltip => 'Añadir a favoritos';

  @override
  String get removeFavoriteTooltip => 'Quitar de favoritos';

  @override
  String get themealdbDetailNote =>
      'Instrucciones de TheMealDB. Puede que no haya información nutricional.';

  @override
  String get takePhoto => 'Tomar una foto';

  @override
  String get chooseFromGallery => 'Elegir de la galería';

  @override
  String get recipesFromIngredients => 'Recetas con tus ingredientes';

  @override
  String get iCanSee => 'Puedo ver';

  @override
  String get aiRecipeDisclaimer =>
      'La nutrición es una estimación de IA. Revisa los ingredientes e instrucciones antes de cocinar.';

  @override
  String get filterGroupPrep => 'Preparación';

  @override
  String get filterGroupDiets => 'Dietas';

  @override
  String get filterGroupOther => 'Otros';

  @override
  String get catChicken => 'Pollo';

  @override
  String get catSeafood => 'Mariscos';

  @override
  String get catSnack => 'Snack';

  @override
  String get catDessert => 'Postre';

  @override
  String get catSalad => 'Ensalada';

  @override
  String get catShake => 'Batido';

  @override
  String get catSoup => 'Sopa';

  @override
  String get catSmoothie => 'Smoothie';

  @override
  String get prepQuick => 'Preparación rápida';

  @override
  String get prepOnTheGo => 'Para llevar';

  @override
  String get prepFewIngredients => 'Pocos ingredientes';

  @override
  String get prepBaking => 'Horneado';

  @override
  String get prepCasserole => 'Cazuela';

  @override
  String get prepEasy => 'Fácil';

  @override
  String get prepBasic => 'Básico';

  @override
  String get dietLowCarb => 'Bajo en carbohidratos';

  @override
  String get dietLowFat => 'Bajo en grasa';

  @override
  String get dietHighProtein => 'Alto en proteína';

  @override
  String get dietHighFiber => 'Alto en fibra';

  @override
  String get dietCleanEating => 'Alimentación limpia';

  @override
  String get dietKetogenic => 'Cetogénica';

  @override
  String get dietPescatarian => 'Pescetariana';

  @override
  String get dietSugarFree => 'Sin azúcar';

  @override
  String get dietLactoseFree => 'Sin lactosa';

  @override
  String get dietGlutenFree => 'Sin gluten';

  @override
  String get dietDetox => 'Détox';

  @override
  String get ingVegetables => 'Verduras';

  @override
  String get ingFruits => 'Frutas';

  @override
  String get ingMeat => 'Carne';

  @override
  String get ingFish => 'Pescado';

  @override
  String get ingSweet => 'Dulce';

  @override
  String get otherChristmas => 'Navidad';

  @override
  String get countryAmerican => 'Estadounidense';

  @override
  String get countryBritish => 'Británica';

  @override
  String get countryCanadian => 'Canadiense';

  @override
  String get countryChinese => 'China';

  @override
  String get countryCroatian => 'Croata';

  @override
  String get countryDutch => 'Holandesa';

  @override
  String get countryEgyptian => 'Egipcia';

  @override
  String get countryFilipino => 'Filipina';

  @override
  String get countryFrench => 'Francesa';

  @override
  String get countryGreek => 'Griega';

  @override
  String get countryIndian => 'India';

  @override
  String get countryIrish => 'Irlandesa';

  @override
  String get countryItalian => 'Italiana';

  @override
  String get countryJamaican => 'Jamaicana';

  @override
  String get countryJapanese => 'Japonesa';

  @override
  String get countryKenyan => 'Keniana';

  @override
  String get countryMalaysian => 'Malasia';

  @override
  String get countryMexican => 'Mexicana';

  @override
  String get countryMoroccan => 'Marroquí';

  @override
  String get countryPolish => 'Polaca';

  @override
  String get countryPortuguese => 'Portuguesa';

  @override
  String get countryRussian => 'Rusa';

  @override
  String get countrySpanish => 'Española';

  @override
  String get countryThai => 'Tailandesa';

  @override
  String get countryTunisian => 'Tunecina';

  @override
  String get countryTurkish => 'Turca';

  @override
  String get countryUkrainian => 'Ucraniana';

  @override
  String get countryVietnamese => 'Vietnamita';

  @override
  String get yakurtLifePro => 'YakurtLife Pro';

  @override
  String get proHeroTitle => 'Un poco más de apoyo para tus objetivos';

  @override
  String get proHeroSubtitle =>
      'Control nutricional sencillo y más espacio para avanzar.';

  @override
  String get monthlyPlan => 'Plan mensual';

  @override
  String get cancelAnytime => 'Cancela cuando quieras';

  @override
  String get perMonth => '/ mes';

  @override
  String get targetPriceNote =>
      'Precio previsto. Google Play mostrará el precio local al configurar los pagos.';

  @override
  String get proFeatureScansTitle => '30 análisis de comida con IA al día';

  @override
  String proFeatureScansSub(int count) {
    return 'El plan gratuito incluye $count escaneos al día.';
  }

  @override
  String get proFeatureRecipesTitle => 'Recetas en tu idioma';

  @override
  String get proFeatureRecipesSub =>
      'Traducciones y consejos nutricionales en un solo lugar.';

  @override
  String get proFeatureRestoreTitle => 'Restaurar en otros dispositivos';

  @override
  String get proFeatureRestoreSub =>
      'Pro está vinculado a tu cuenta de YakurtLife.';

  @override
  String get proIsActive => 'Pro está activo';

  @override
  String get subscriptionVerified => 'Suscripción verificada';

  @override
  String proAccessThrough(String date) {
    return 'Acceso hasta $date';
  }

  @override
  String get playBillingUnavailable =>
      'Google Play Billing no está disponible en este dispositivo.';

  @override
  String get playSubUnavailable =>
      'La suscripción aún no está disponible. Créala en Play Console e instala la app desde una pista de prueba de Play.';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get playBillingFooter =>
      'Suscripción mensual facturada por Google Play. Se aplica el precio mostrado al pagar. Puedes gestionarla o cancelarla en Google Play.';

  @override
  String get playCouldNotStart => 'Google Play no pudo iniciar la compra.';

  @override
  String get playPending => 'Compra pendiente en Google Play.';

  @override
  String get proActivated => 'YakurtLife Pro está activo.';

  @override
  String get purchaseFailed => 'La compra falló.';

  @override
  String get adminUnavailable =>
      'El acceso de administrador no está disponible para esta cuenta.';

  @override
  String get adminNoPermissions =>
      'No hay permisos de administración asignados.';

  @override
  String get adminAiFeedback => 'Feedback de IA';

  @override
  String get adminUsers => 'Usuarios';

  @override
  String get adminAudit => 'Auditoría';

  @override
  String get adminLast30Days => 'Últimos 30 días';

  @override
  String get adminTotalUsers => 'Usuarios totales';

  @override
  String get adminNewUsers => 'Nuevos usuarios';

  @override
  String get adminAiScans => 'Escaneos IA';

  @override
  String get adminScansToday => 'Escaneos hoy';

  @override
  String get adminFeedbackResponses => 'Respuestas de feedback';

  @override
  String get adminAccuracyFeedback => 'Precisión del feedback';

  @override
  String get adminProSubscribers => 'Suscriptores Pro';

  @override
  String get adminProConversion => 'Conversión a Pro';

  @override
  String get adminAggregatedNote =>
      'Las métricas están agregadas. Los registros personales no se muestran.';

  @override
  String get adminResponses => 'Respuestas';

  @override
  String get adminMarkedAccurate => 'Marcado como preciso';

  @override
  String get adminReportedIssue => 'Problema reportado';

  @override
  String get adminNoIssues => 'No hay reportes en este período.';

  @override
  String get adminAggregateFeedbackNote =>
      'Solo se muestra feedback agregado; no se exponen usuarios ni comidas.';

  @override
  String get adminDisableAccount => 'Desactivar cuenta';

  @override
  String get adminEnableAccount => 'Activar cuenta';

  @override
  String get adminSearchHint => 'Buscar nombre o correo';

  @override
  String get adminLoadError =>
      'No se pudo cargar esta vista de administración.';

  @override
  String get shareFreshStart => 'Un nuevo comienzo, comida a comida.';

  @override
  String get shareTrackedWith => 'Registrado con YakurtLife';

  @override
  String get shareCelebrateHeading => 'Un día para celebrar';

  @override
  String shareSuccessSub(String date, int activeDays) {
    return '$date · $activeDays días activos';
  }

  @override
  String shareSuccessFooter(int meals, int greenDays, String weightChange) {
    return '$meals comidas · $greenDays días verdes · $weightChange kg · YakurtLife';
  }

  @override
  String get shareMyProgress => 'Mi progreso en YakurtLife';

  @override
  String get shareDefaultQuote =>
      'Un día delicioso comienza con pequeñas elecciones';

  @override
  String shareKcalGoal(int goal) {
    return 'kcal / objetivo $goal kcal';
  }

  @override
  String shareAboveGoal(int diff) {
    return '$diff kcal por encima';
  }

  @override
  String shareToGoal(int diff) {
    return '$diff kcal para el objetivo';
  }

  @override
  String get shareTodaysPlate => 'PLATO DE HOY';

  @override
  String get syncPendingBadge => 'Pendiente de sincronizar';

  @override
  String get syncFailedBadge => 'Error al sincronizar';

  @override
  String syncBannerPending(int count) {
    return '$count cambios pendientes de sincronizar';
  }

  @override
  String get syncBannerSyncing => 'Sincronizando cambios...';

  @override
  String syncBannerFailed(int count) {
    return '$count elementos no se pudieron sincronizar';
  }

  @override
  String get syncBannerPausedAuth =>
      'Inicia sesión de nuevo para reanudar la sincronización';

  @override
  String get syncNowAction => 'Sincronizar ahora';

  @override
  String get syncReviewAction => 'Revisar';

  @override
  String get syncFailedSheetTitle => 'Elementos que no se sincronizaron';

  @override
  String get syncDiscardAction => 'Descartar';

  @override
  String get syncFailedItemHint =>
      'El servidor rechazó este elemento. Puedes reintentarlo o descartarlo.';

  @override
  String get barcodeScannerTitle => 'Escanear código';

  @override
  String get barcodeScannerHint =>
      'Apunta la cámara al código de barras del alimento';

  @override
  String get barcodeEnterManually => 'Ingresar código manualmente';

  @override
  String get barcodeToggleFlash => 'Alternar flash';

  @override
  String get barcodeCameraDenied =>
      'Se necesita permiso de cámara para escanear códigos. Aún puedes ingresar el código manualmente.';

  @override
  String get barcodeCameraPermanentlyDenied =>
      'El permiso de cámara fue denegado permanentemente. Abre Ajustes para activarlo o ingresa el código manualmente.';

  @override
  String get openSettingsAction => 'Abrir Ajustes';

  @override
  String get barcodeMissingNutrition =>
      'Se encontró el producto, pero faltan datos nutricionales en OpenFoodFacts. Puedes ingresarlos manualmente.';

  @override
  String barcodeNotFoundManualHint(String code) {
    return 'No se encontró ningún producto para el código $code. Puedes ingresarlo manualmente.';
  }

  @override
  String get enterFoodManually => 'Ingresar alimento manualmente';

  @override
  String get manualFoodTitle => 'Añadir alimento manualmente';

  @override
  String nutritionPerServing(String serving) {
    return 'Por porción ($serving)';
  }

  @override
  String get nutritionUnitPer100g => 'Por 100 g';

  @override
  String get nutritionUnitPerServing => 'Por porción';

  @override
  String get servingsCountLabel => 'Número de porciones';

  @override
  String get nutritionMissingValue => 'No indicado';

  @override
  String get reminderPermissionDenied =>
      'El permiso de notificaciones está desactivado. Actívalo para recibir recordatorios diarios.';

  @override
  String get reminderPermissionPermanentlyDenied =>
      'Las notificaciones están bloqueadas en Ajustes del sistema. Ábrelos para permitir recordatorios.';

  @override
  String get reminderActiveSummary =>
      'Recordatorios diarios programados (hora de entrega aproximada).';

  @override
  String get reminderChannelName => 'Recordatorios de comidas';

  @override
  String get reminderChannelDesc =>
      'Recordatorios diarios para registrar tus comidas en YakurtLife';

  @override
  String get reminderBreakfastTitle => 'Hora del desayuno';

  @override
  String get reminderBreakfastBody =>
      'Registra tu desayuno en YakurtLife para mantener tus objetivos nutricionales.';

  @override
  String get reminderLunchTitle => 'Hora del almuerzo';

  @override
  String get reminderLunchBody =>
      'No olvides registrar tu almuerzo en YakurtLife.';

  @override
  String get reminderDinnerTitle => 'Hora de la cena';

  @override
  String get reminderDinnerBody =>
      'Registra tu cena en YakurtLife para completar tu diario de hoy.';

  @override
  String reminderTimeLabel(String time) {
    return 'Diariamente a las $time';
  }

  @override
  String get voiceListening => 'Escuchando… di el nombre de un alimento';

  @override
  String get voiceStopAction => 'Detener';

  @override
  String get voiceUnavailable =>
      'La búsqueda por voz no está disponible para este idioma en tu dispositivo.';

  @override
  String get voiceMicDenied =>
      'Se requiere permiso de micrófono para la búsqueda por voz.';

  @override
  String get voiceMicPermanentlyDenied =>
      'El permiso de micrófono fue denegado permanentemente. Abre Ajustes para activarlo.';

  @override
  String get voiceTimeout =>
      'No se detectó voz. Intenta hablar más cerca del micrófono.';

  @override
  String get voiceError =>
      'La búsqueda por voz se detuvo inesperadamente. Inténtalo de nuevo.';

  @override
  String get chartsProgressTitle => 'Gráficos de progreso';

  @override
  String get chartRange7Days => '7 días';

  @override
  String get chartRange30Days => '30 días';

  @override
  String get chartWeightTrendTitle => 'Tendencia de peso';

  @override
  String get chartWeightEmptyTitle =>
      'No hay suficientes registros de peso con fecha';

  @override
  String get chartWeightEmptyBody =>
      'Registra al menos 2 pesos con fecha para ver tu tendencia. Se excluyen registros antiguos sin fecha.';

  @override
  String chartWeightSemantics(int count, String latest) {
    return 'Gráfico de tendencia de peso con $count registros con fecha, último $latest kg.';
  }

  @override
  String get chartCaloriesTitle => 'Calorías y macros';

  @override
  String chartGoalLineLabel(String kcal) {
    return 'Meta: $kcal kcal';
  }

  @override
  String get chartCaloriesEmptyTitle =>
      'Sin datos nutricionales en este período';

  @override
  String get chartCaloriesEmptyBody =>
      'Registra comidas para ver tus calorías diarias y desglose de macros aquí.';

  @override
  String chartCaloriesSemantics(int days, String avg, String goal) {
    return 'Gráfico de calorías de los últimos $days días. Promedio $avg kcal por día registrado frente a tu meta de $goal kcal.';
  }

  @override
  String get chartMacrosBreakdown => 'Macros promedio (días registrados)';

  @override
  String chartTargetWeightLabel(String weight) {
    return 'Meta: $weight kg';
  }

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingSexAgeTitle => 'Sexo y edad';

  @override
  String get onboardingSexAgeSubtitle =>
      'Se usa solo para calcular un objetivo diario seguro de calorías.';

  @override
  String get onboardingHeightWeightTitle => 'Altura y peso actual';

  @override
  String get onboardingHeightWeightSubtitle =>
      'Se usa para estimar tu energía diaria. Puedes editarlo en Ajustes.';

  @override
  String get onboardingPaceSectionTitle => 'Ritmo semanal';

  @override
  String get onboardingNameSkipHint =>
      'Opcional: puedes omitirlo o cambiarlo después en Ajustes.';

  @override
  String get tryWithoutSignIn => 'Probar sin iniciar sesión';

  @override
  String get guestModeBadge => 'Modo invitado';

  @override
  String get guestDefaultName => 'Invitado';

  @override
  String get guestLocalOnlyTitle => 'Guardado solo en este dispositivo';

  @override
  String get guestLocalOnlyNotice =>
      'Tus datos de invitado se guardan solo en este dispositivo y se perderán si desinstalas la app. Inicia sesión con Google para respaldarlos.';

  @override
  String get guestBannerCompact => 'Modo invitado · Solo en este dispositivo';

  @override
  String get guestSignInToBackup => 'Iniciar sesión para respaldar';

  @override
  String get guestSignInAction => 'Iniciar sesión con Google';

  @override
  String guestFeatureRequiresAccountTitle(String feature) {
    return 'Inicia sesión para usar $feature';
  }

  @override
  String get guestFeatureRequiresAccountBody =>
      'Esta función requiere una cuenta YakurtLife. Inicia sesión con Google para desbloquearla y respaldar tu diario local.';

  @override
  String get guestFeatureAiScan => 'Escaneo de fotos con IA';

  @override
  String get guestFeatureRewards => 'Rachas y recompensas';

  @override
  String get guestFeaturePro => 'YakurtLife Pro';

  @override
  String get guestFeatureRecipePhoto => 'Recetas IA desde foto';

  @override
  String get guestMergedServerProfileKept =>
      '¡Sesión iniciada! Se conservó el perfil existente de tu cuenta en lugar del perfil de invitado. Puedes editarlo en Ajustes.';

  @override
  String get guestMergedSuccess =>
      '¡Sesión iniciada! Tus datos de invitado se vincularon a tu cuenta y se sincronizarán.';

  @override
  String get guestMergeFailed =>
      'No se pudieron vincular tus datos de invitado ahora. Siguen a salvo en este dispositivo.';

  @override
  String get guestOpenProfileSettings => 'Abrir Ajustes';

  @override
  String get guestClearDataTitle => 'Borrar datos de invitado';

  @override
  String get guestClearDataSubtitle =>
      'Eliminar todos los datos locales de invitado en este dispositivo';

  @override
  String get guestClearDataMessage =>
      'Se eliminarán permanentemente todas las comidas, pesos, agua y actividades guardados en modo invitado.';
}
