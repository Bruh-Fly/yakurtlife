import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../constants/onboarding_constants.dart';
import '../../l10n/l10n.dart';
import '../../models/user_profile.dart';
import '../../providers/app_provider.dart';
import '../../providers/lifestyle_provider.dart';
import '../../services/auth_service.dart';
import '../../services/guest_upgrade_helper.dart';
import '../../services/sync_queue_service.dart';
import '../../theme/app_theme.dart';
import '../main_screen.dart';
import 'onboarding_combined_steps.dart';
import 'onboarding_header.dart';
import 'onboarding_plan_result.dart';
import 'onboarding_questions.dart';

enum _OnboardingStep {
  goalPace,
  sexAge,
  heightWeight,
  targetWeight,
  activity,
  name,
  result,
}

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
  String _rate = OnboardingConstants.defaultRate;
  String _sex = '';
  String _name = '';
  int _age = 25;
  double _height = 165;
  double _weight = 65;
  double _target = 60;
  String _activity = '';

  int _calories = 0;
  CalorieTargetResult? _calorieTarget;
  double _protein = 0;
  double _carbs = 0;
  double _fat = 0;

  List<_OnboardingStep> get _steps => [
        _OnboardingStep.goalPace,
        _OnboardingStep.sexAge,
        _OnboardingStep.heightWeight,
        if (_goal != 'eat_healthier') _OnboardingStep.targetWeight,
        _OnboardingStep.activity,
        _OnboardingStep.name,
        _OnboardingStep.result,
      ];

  int get _questionCount => _steps.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _goToPage(int targetPage) {
    final clamped = targetPage.clamp(0, _steps.length - 1);
    if (_steps[clamped] == _OnboardingStep.result) {
      _computeCalories();
    }
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    if (disableAnimations) {
      _pageController.jumpToPage(clamped);
    } else {
      _pageController.animateToPage(
        clamped,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _next() {
    if (_page < _steps.length - 1) {
      HapticFeedback.selectionClick();
      _goToPage(_page + 1);
    }
  }

  void _back() {
    if (_page > 0) {
      _goToPage(_page - 1);
    } else {
      Navigator.maybePop(context);
    }
  }

  void _skipName() {
    HapticFeedback.selectionClick();
    _name = '';
    _nameController.clear();
    _goToPage(_page + 1);
  }

  void _computeCalories() {
    final effectiveRate = _goal == 'eat_healthier'
        ? OnboardingConstants.defaultRate
        : (_rate.isEmpty ? OnboardingConstants.defaultRate : _rate);
    final effectiveSex = _sex.isEmpty ? 'female' : _sex;
    final effectiveActivity = _activity.isEmpty ? 'light' : _activity;
    final effectiveGoal = _goal.isEmpty ? 'eat_healthier' : _goal;
    if (effectiveGoal == 'eat_healthier') {
      _target = _weight;
    }
    final target = UserProfile.calculateCalorieTarget(
      sex: effectiveSex,
      weight: _weight,
      height: _height,
      age: _age,
      activity: effectiveActivity,
      goal: effectiveGoal,
      rate: effectiveRate,
    );
    _calorieTarget = target;
    _calories = target.calories;
    final macros = UserProfile.calculateMacros(_calories, effectiveGoal);
    _protein = macros['protein']!;
    _carbs = macros['carbs']!;
    _fat = macros['fat']!;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final steps = _steps;
    final safePage = _page.clamp(0, steps.length - 1);
    final currentStep = steps[safePage];

    return Scaffold(
      backgroundColor: p.background,
      body: SafeArea(
        child: Column(
          children: [
            if (currentStep != _OnboardingStep.result)
              OnboardingHeader(
                page: safePage,
                total: _questionCount,
                onBack: _back,
                onSkip: currentStep == _OnboardingStep.name ? _skipName : null,
              ),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (value) => setState(() => _page = value),
                children: [
                  for (final step in steps) _buildStep(step, l10n),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(_OnboardingStep step, AppLocalizations l10n) =>
      switch (step) {
        _OnboardingStep.goalPace => OnboardingGoalPaceStep(
            goal: _goal,
            rate: _rate,
            onSelectGoal: (value) => setState(() {
              _goal = value;
              if (value == 'eat_healthier') {
                _rate = OnboardingConstants.defaultRate;
                _target = _weight;
              } else if (_rate.isEmpty) {
                _rate = OnboardingConstants.defaultRate;
              }
            }),
            onSelectRate: (value) => setState(() => _rate = value),
            onNext: _next,
          ),
        _OnboardingStep.sexAge => OnboardingSexAgeStep(
            sex: _sex,
            age: _age,
            onSelectSex: (value) => setState(() => _sex = value),
            onAgeChanged: (value) => setState(() => _age = value),
            onNext: _next,
          ),
        _OnboardingStep.heightWeight => OnboardingHeightWeightStep(
            height: _height,
            weight: _weight,
            onHeightChanged: (value) => setState(() => _height = value),
            onWeightChanged: (value) => setState(() {
              _weight = value;
              if (_goal == 'eat_healthier') {
                _target = value;
              }
            }),
            onNext: _next,
          ),
        _OnboardingStep.targetWeight => OnboardingSliderQuestion(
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
        _OnboardingStep.activity => OnboardingChoiceQuestion(
            eyebrow: l10n.onboardingEyebrowActivity,
            icon: Icons.directions_run_outlined,
            title: l10n.onboardingActivityTitle,
            subtitle: l10n.onboardingActivitySubtitle,
            selected: _activity,
            options: OnboardingConstants.activityOptions(l10n),
            onSelect: (value) => setState(() => _activity = value),
            onNext: _next,
          ),
        _OnboardingStep.name => OnboardingNameQuestion(
            controller: _nameController,
            onChanged: (value) => setState(() => _name = value),
            onNext: _next,
            onSkip: _skipName,
          ),
        _OnboardingStep.result => OnboardingPlanResult(
            name: _name,
            goal: _goal.isEmpty ? 'eat_healthier' : _goal,
            rate: _rate,
            calories: _calories,
            hitSafetyFloor: _calorieTarget?.hitSafetyFloor ?? false,
            clampedToMaintenance: _calorieTarget?.clampedToMaintenance ?? false,
            floorCalories: _calorieTarget?.floorCalories ?? 1200,
            protein: _protein,
            carbs: _carbs,
            fat: _fat,
            meals: OnboardingConstants.defaultMealsPerDay,
            onBack: _back,
            onSignIn: _onSignIn,
            onContinueAsGuest: _onContinueAsGuest,
          ),
      };

  UserProfile _buildProfile({
    required String uid,
    required String fallbackName,
    String? email,
    String? photoUrl,
  }) {
    _computeCalories();
    final trimmedName = _name.trim();
    return UserProfile(
      uid: uid,
      name: trimmedName.isEmpty ? fallbackName : trimmedName,
      goal: _goal.isEmpty ? 'eat_healthier' : _goal,
      rate: _rate,
      sex: _sex.isEmpty ? 'female' : _sex,
      age: _age,
      height: _height,
      weight: _weight,
      targetWeight: _goal == 'eat_healthier' ? _weight : _target,
      activity: _activity.isEmpty ? 'light' : _activity,
      diet: OnboardingConstants.defaultDiet,
      mealsPerDay: OnboardingConstants.defaultMealsPerDay,
      exercise: OnboardingConstants.defaultExercise,
      sleep: OnboardingConstants.defaultSleep,
      dailyCalories: _calories,
      proteinGoal: _protein,
      carbsGoal: _carbs,
      fatGoal: _fat,
      email: email ?? '',
      photoUrl: photoUrl,
      createdAt: DateTime.now(),
    );
  }

  Future<void> _onContinueAsGuest() async {
    final auth = context.read<AuthService>();
    final provider = context.read<AppProvider>();
    final lifestyle = context.read<LifestyleProvider>();
    final syncQueue = context.read<SyncQueueService?>();
    final l10n = context.l10n;
    final navigator = Navigator.of(context);

    final profile = _buildProfile(
      uid: AuthService.guestUid,
      fallbackName: l10n.guestDefaultName,
    );
    await GuestUpgradeHelper.enterGuestSession(
      profile: profile,
      auth: auth,
      app: provider,
      life: lifestyle,
      syncQueue: syncQueue,
    );
    if (!mounted) {
      return;
    }
    navigator.pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const MainScreen()),
      (_) => false,
    );
  }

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
      final activeProfile = existing ??
          _buildProfile(
            uid: account.id,
            fallbackName: account.displayName ?? l10n.guestDefaultName,
            email: account.email,
            photoUrl: account.photoUrl,
          );
      if (existing == null) {
        await auth.saveProfile(activeProfile);
      }
      await GuestUpgradeHelper.applySignedInProfile(
        profile: activeProfile,
        auth: auth,
        app: provider,
        life: lifestyle,
        syncQueue: syncQueue,
      );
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
}
