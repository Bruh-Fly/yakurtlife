import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';
import 'onboarding_plan_cards.dart';

class OnboardingPlanResult extends StatefulWidget {
  const OnboardingPlanResult({
    super.key,
    required this.name,
    required this.goal,
    required this.rate,
    required this.calories,
    required this.hitSafetyFloor,
    required this.clampedToMaintenance,
    required this.floorCalories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.meals,
    required this.onSignIn,
    this.onContinueAsGuest,
    this.onBack,
  });

  final String name;
  final String goal;
  final String rate;
  final int calories;
  final bool hitSafetyFloor;
  final bool clampedToMaintenance;
  final int floorCalories;
  final double protein;
  final double carbs;
  final double fat;
  final int meals;
  final Future<void> Function() onSignIn;
  final Future<void> Function()? onContinueAsGuest;
  final VoidCallback? onBack;

  @override
  State<OnboardingPlanResult> createState() => _OnboardingPlanResultState();
}

class _OnboardingPlanResultState extends State<OnboardingPlanResult>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  late Animation<int> _count = IntTween(begin: 0, end: widget.calories).animate(
    CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
  );
  bool _signingIn = false;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_started) {
      _started = true;
      if (MediaQuery.disableAnimationsOf(context)) {
        _controller.value = 1.0;
      } else {
        _controller.forward();
      }
    }
  }

  @override
  void didUpdateWidget(covariant OnboardingPlanResult oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.calories != widget.calories) {
      _count =
          IntTween(begin: oldWidget.calories, end: widget.calories).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
      );
      if (MediaQuery.disableAnimationsOf(context)) {
        _controller.value = 1.0;
      } else {
        _controller
          ..reset()
          ..forward();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final meals = _mealLabels(l10n, widget.meals);
    final displayName =
        widget.name.trim().isEmpty ? l10n.guestDefaultName : widget.name.trim();
    return Column(
      children: [
        if (widget.onBack != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(14, 6, 14, 0),
              child: IconButton(
                onPressed: widget.onBack,
                tooltip: l10n.back,
                icon: Icon(Icons.arrow_back_rounded, color: p.textPrimary),
              ),
            ),
          ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 16, 22, 20),
            children: [
              Text(
                l10n.planEyebrow,
                style: TextStyle(
                  color: p.textSecondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.planReadyTitle(displayName),
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontSize: 25),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.planGoalPaceSubtitle(
                  L10nHelpers.goalName(l10n, widget.goal),
                  L10nHelpers.rateName(l10n, widget.rate).toLowerCase(),
                ),
                style: TextStyle(color: p.textSecondary, fontSize: 12),
              ),
              const SizedBox(height: 23),
              OnboardingCalorieHeroCard(count: _count),
              const SizedBox(height: 18),
              Text(
                l10n.planNutritionTarget,
                style: TextStyle(
                  color: p.textSecondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 9),
              Row(
                children: [
                  Expanded(
                    child: OnboardingMacroTarget(
                      name: l10n.protein,
                      value: widget.protein,
                      color: p.protein,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OnboardingMacroTarget(
                      name: l10n.carbs,
                      value: widget.carbs,
                      color: p.carbs,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OnboardingMacroTarget(
                      name: l10n.fat,
                      value: widget.fat,
                      color: p.fat,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              OnboardingMealSplitCard(
                meals: meals,
                totalCalories: widget.calories,
              ),
              const SizedBox(height: 12),
              if (widget.hitSafetyFloor) ...[
                OnboardingSafetyNotice(
                  clampedToMaintenance: widget.clampedToMaintenance,
                  floorCalories: widget.floorCalories,
                ),
                const SizedBox(height: 12),
              ],
              Text(
                l10n.planDisclaimer,
                style: TextStyle(
                  color: p.textSecondary,
                  fontSize: 10,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        OnboardingSignInFooter(
          signingIn: _signingIn,
          onTap: _signIn,
          onContinueAsGuest:
              widget.onContinueAsGuest == null ? null : _continueAsGuest,
        ),
      ],
    );
  }

  Future<void> _signIn() async {
    setState(() => _signingIn = true);
    try {
      await widget.onSignIn();
    } finally {
      if (mounted) {
        setState(() => _signingIn = false);
      }
    }
  }

  Future<void> _continueAsGuest() async {
    final callback = widget.onContinueAsGuest;
    if (callback == null) {
      return;
    }
    setState(() => _signingIn = true);
    try {
      await callback();
    } finally {
      if (mounted) {
        setState(() => _signingIn = false);
      }
    }
  }

  List<String> _mealLabels(AppLocalizations l10n, int count) => switch (count) {
        2 => [l10n.breakfast, l10n.dinner],
        4 => [l10n.breakfast, l10n.lunch, l10n.snacks, l10n.dinner],
        5 => [
            l10n.breakfast,
            l10n.morningSnack,
            l10n.lunch,
            l10n.afternoonSnack,
            l10n.dinner,
          ],
        _ => [l10n.breakfast, l10n.lunch, l10n.dinner],
      };
}
