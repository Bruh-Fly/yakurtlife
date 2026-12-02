import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../constants/onboarding_constants.dart';
import '../../l10n/l10n.dart';
import '../../models/user_profile.dart';
import '../../providers/app_provider.dart';
import '../../providers/lifestyle_provider.dart';
import '../../services/auth_service.dart';
import '../../services/sync_queue_service.dart';
import '../../theme/app_theme.dart';
import '../main_screen.dart';
import 'onboarding_header.dart';
import 'onboarding_plan_result.dart';
import 'onboarding_questions.dart';

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final _pageController = PageController();
  final _nameController = TextEditingController();
  int _page = 0;

  String _goal = '';
  String _rate = '';
  String _sex = '';
  String _name = '';
  int _age = 25;
  double _height = 165;
  double _weight = 65;
  double _target = 60;
  String _activity = '';
  String _diet = '';
  int _meals = 3;
  String _exercise = '';
  String _sleep = '';
  int _calories = 0;
  CalorieTargetResult? _calorieTarget;
  double _protein = 0;
  double _carbs = 0;
  double _fat = 0;

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _next() {
    if (_page < OnboardingConstants.totalPages - 1) {
      HapticFeedback.selectionClick();
      _pageController.nextPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _back() {
    if (_page > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
      );
    } else {
      Navigator.maybePop(context);
    }
  }

  void _computeCalories() {
    final target = UserProfile.calculateCalorieTarget(
      sex: _sex,
      weight: _weight,
      height: _height,
      age: _age,
      activity: _activity,
      goal: _goal,
      rate: _rate,
    );
    _calorieTarget = target;
    _calories = target.calories;
    final macros = UserProfile.calculateMacros(_calories, _goal);
    _protein = macros['protein']!;
    _carbs = macros['carbs']!;
    _fat = macros['fat']!;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final pages = _buildPages(context.l10n);
    return Scaffold(
      backgroundColor: p.background,
      body: SafeArea(
        child: Column(
          children: [
            if (_page < OnboardingConstants.totalPages - 1)
              OnboardingHeader(
                page: _page,
                total: OnboardingConstants.totalPages - 1,
                onBack: _back,
              ),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (value) => setState(() => _page = value),
                children: pages,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildPages(AppLocalizations l10n) => [
        OnboardingChoiceQuestion(
          eyebrow: l10n.onboardingEyebrowGoal,
          icon: Icons.flag_outlined,
          title: l10n.onboardingGoalTitle,
          subtitle: l10n.onboardingGoalSubtitle,
          selected: _goal,
          options: OnboardingConstants.goalOptions(l10n),
          onSelect: (value) => setState(() => _goal = value),
          onNext: _next,
        ),
        OnboardingChoiceQuestion(
          eyebrow: l10n.onboardingEyebrowRate,
          icon: Icons.speed_outlined,
          title: l10n.onboardingRateTitle,
          subtitle: l10n.onboardingRateSubtitle,
          selected: _rate,
          options: OnboardingConstants.rateOptions(l10n),
          onSelect: (value) => setState(() => _rate = value),
          onNext: _next,
        ),
        OnboardingChoiceQuestion(
          eyebrow: l10n.onboardingEyebrowBody,
          icon: Icons.person_outline_rounded,
          title: l10n.onboardingSexTitle,
          subtitle: l10n.onboardingSexSubtitle,
          selected: _sex,
          options: OnboardingConstants.sexOptions(l10n),
          onSelect: (value) => setState(() => _sex = value),
          onNext: _next,
        ),
        OnboardingNameQuestion(
          controller: _nameController,
          onChanged: (value) => setState(() => _name = value),
          onNext: _next,
        ),
        OnboardingWelcomeStep(name: _name, onNext: _next),
        OnboardingSliderQuestion(
          eyebrow: l10n.onboardingEyebrowBody,
          icon: Icons.cake_outlined,
          title: l10n.onboardingAgeTitle,
          subtitle: l10n.onboardingAgeSubtitle,
          value: _age.toDouble(),
          min: 10,
          max: 80,
          divisions: 70,
          unit: l10n.onboardingAgeUnit,
          format: (value) => value.toInt().toString(),
          onChanged: (value) => setState(() => _age = value.toInt()),
          onNext: _next,
        ),
        OnboardingSliderQuestion(
          eyebrow: l10n.onboardingEyebrowBody,
          icon: Icons.height_rounded,
          title: l10n.onboardingHeightTitle,
          subtitle: l10n.onboardingHeightSubtitle,
          value: _height,
          min: 140,
          max: 220,
          divisions: 80,
          unit: 'cm',
          format: (value) => value.toInt().toString(),
          onChanged: (value) => setState(() => _height = value),
          onNext: _next,
        ),
        OnboardingSliderQuestion(
          eyebrow: l10n.onboardingEyebrowBody,
          icon: Icons.monitor_weight_outlined,
          title: l10n.onboardingWeightTitle,
          subtitle: l10n.onboardingWeightSubtitle,
          value: _weight,
          min: 30,
          max: 200,
          divisions: 170,
          unit: 'kg',
          format: (value) => value.toStringAsFixed(1),
          onChanged: (value) => setState(() => _weight = value),
          onNext: _next,
        ),
        OnboardingSliderQuestion(
          eyebrow: l10n.onboardingEyebrowTarget,
          icon: Icons.flag_circle_outlined,
          title: l10n.onboardingTargetWeightTitle,
          subtitle: l10n.onboardingTargetWeightSubtitle,
          value: _target,
          min: 30,
          max: 200,
          divisions: 170,
          unit: 'kg',
          format: (value) => value.toStringAsFixed(1),
          onChanged: (value) => setState(() => _target = value),
          onNext: _next,
        ),
        OnboardingChoiceQuestion(
          eyebrow: l10n.onboardingEyebrowActivity,
          icon: Icons.directions_run_outlined,
          title: l10n.onboardingActivityTitle,
          subtitle: l10n.onboardingActivitySubtitle,
          selected: _activity,
          options: OnboardingConstants.activityOptions(l10n),
          onSelect: (value) => setState(() => _activity = value),
          onNext: _next,
        ),
        OnboardingChoiceQuestion(
          eyebrow: l10n.onboardingEyebrowDiet,
          icon: Icons.restaurant_outlined,
          title: l10n.onboardingDietTitle,
          subtitle: l10n.onboardingDietSubtitle,
          selected: _diet,
          options: OnboardingConstants.dietOptions(l10n),
          onSelect: (value) => setState(() => _diet = value),
          onNext: _next,
        ),
        OnboardingChoiceQuestion(
          eyebrow: l10n.onboardingEyebrowMeals,
          icon: Icons.restaurant_menu_outlined,
          title: l10n.onboardingMealsTitle,
          subtitle: l10n.onboardingMealsSubtitle,
          selected: '$_meals',
          options: OnboardingConstants.mealsOptions(l10n),
          onSelect: (value) => setState(() => _meals = int.parse(value)),
          onNext: _next,
        ),
        OnboardingChoiceQuestion(
          eyebrow: l10n.onboardingEyebrowActivity,
          icon: Icons.fitness_center_outlined,
          title: l10n.onboardingExerciseTitle,
          subtitle: l10n.onboardingExerciseSubtitle,
          selected: _exercise,
          options: OnboardingConstants.exerciseOptions(l10n),
          onSelect: (value) => setState(() => _exercise = value),
          onNext: _next,
        ),
        OnboardingChoiceQuestion(
          eyebrow: l10n.onboardingEyebrowRecovery,
          icon: Icons.bedtime_outlined,
          title: l10n.onboardingSleepTitle,
          subtitle: l10n.onboardingSleepSubtitle,
          selected: _sleep,
          options: OnboardingConstants.sleepOptions(l10n),
          onSelect: (value) {
            setState(() => _sleep = value);
            _computeCalories();
          },
          onNext: _next,
        ),
        OnboardingPlanResult(
          name: _name,
          goal: _goal,
          rate: _rate,
          calories: _calories,
          hitSafetyFloor: _calorieTarget?.hitSafetyFloor ?? false,
          clampedToMaintenance: _calorieTarget?.clampedToMaintenance ?? false,
          floorCalories: _calorieTarget?.floorCalories ?? 1200,
          protein: _protein,
          carbs: _carbs,
          fat: _fat,
          meals: _meals,
          onSignIn: _onSignIn,
        ),
      ];

  Future<void> _onSignIn() async {
    final auth = context.read<AuthService>();
    final provider = context.read<AppProvider>();
    final lifestyle = context.read<LifestyleProvider>();
    final syncQueue = context.read<SyncQueueService?>();
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final account = await auth.signInWithGoogle();
    if (!mounted) {
      return;
    }
    if (account == null) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.signInFailed),
          duration: const Duration(seconds: 6),
        ),
      );
      return;
    }

    try {
      final existing = await auth.loadProfile();
      if (existing != null) {
        await _applyProfile(existing, provider, lifestyle, syncQueue);
      } else {
        final profile = UserProfile(
          uid: account.id,
          name: _name,
          goal: _goal,
          rate: _rate,
          sex: _sex,
          age: _age,
          height: _height,
          weight: _weight,
          targetWeight: _target,
          activity: _activity,
          diet: _diet,
          mealsPerDay: _meals,
          exercise: _exercise,
          sleep: _sleep,
          dailyCalories: _calories,
          proteinGoal: _protein,
          carbsGoal: _carbs,
          fatGoal: _fat,
          email: account.email,
          photoUrl: account.photoUrl,
          createdAt: DateTime.now(),
        );
        await auth.saveProfile(profile);
        await _applyProfile(profile, provider, lifestyle, syncQueue);
      }
      if (!mounted) {
        return;
      }
      navigator.pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => const MainScreen()),
        (_) => false,
      );
    } catch (error) {
      if (!mounted) {
        return;
      }
      messenger.showSnackBar(
        SnackBar(content: Text(L10nHelpers.apiError(l10n, error))),
      );
    }
  }

  Future<void> _applyProfile(
    UserProfile profile,
    AppProvider provider,
    LifestyleProvider lifestyle,
    SyncQueueService? syncQueue,
  ) async {
    await provider.setAccountUid(profile.uid);
    await lifestyle.setAccountUid(profile.uid);
    await syncQueue?.setActiveAccount(profile.uid);
    await lifestyle.configureMeasurements(
      weight: profile.weight,
      targetWeight: profile.targetWeight,
      height: profile.height,
      age: profile.age,
      sex: profile.sex,
      activity: profile.activity,
      goal: profile.goal,
      rate: profile.rate,
    );
    await provider.updateCalorieGoal(
      profile.dailyCalories,
      syncToBackend: false,
    );
    await provider.updateMacroGoals(
      protein: profile.proteinGoal,
      carbs: profile.carbsGoal,
      fat: profile.fatGoal,
      syncToBackend: false,
    );
    await provider.loadAccountDataFromBackend();
    await lifestyle.refreshWeightsFromBackend();
  }
}
