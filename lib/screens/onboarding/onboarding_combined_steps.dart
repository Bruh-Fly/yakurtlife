import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../constants/onboarding_constants.dart';
import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';
import 'onboarding_header.dart';
import 'onboarding_step_controls.dart';

/// Step 1: Goal choice + inline Weekly Pace selector (shown only for lose/gain).
class OnboardingGoalPaceStep extends StatelessWidget {
  const OnboardingGoalPaceStep({
    super.key,
    required this.goal,
    required this.rate,
    required this.onSelectGoal,
    required this.onSelectRate,
    required this.onNext,
  });

  final String goal;
  final String rate;
  final ValueChanged<String> onSelectGoal;
  final ValueChanged<String> onSelectRate;
  final VoidCallback onNext;

  bool get _needsPace => goal == 'lose_weight' || goal == 'gain_weight';

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final goals = OnboardingConstants.goalOptions(l10n);
    final rates = OnboardingConstants.rateOptions(l10n);
    final canContinue = goal.isNotEmpty && (!_needsPace || rate.isNotEmpty);

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 20, 22, 18),
            children: [
              OnboardingQuestionIntro(
                eyebrow: l10n.onboardingEyebrowGoal,
                icon: Icons.flag_outlined,
                title: l10n.onboardingGoalTitle,
                subtitle: l10n.onboardingGoalSubtitle,
              ),
              const SizedBox(height: 18),
              for (final option in goals)
                OnboardingSelectableCard(
                  option: option,
                  selected: goal == option.value,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onSelectGoal(option.value);
                  },
                ),
              if (_needsPace) ...[
                const SizedBox(height: 14),
                Text(
                  l10n.onboardingPaceSectionTitle,
                  style: TextStyle(
                    color: p.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final option in rates)
                      ChoiceChip(
                        selected: rate == option.value,
                        showCheckmark: false,
                        onSelected: (_) {
                          HapticFeedback.selectionClick();
                          onSelectRate(option.value);
                        },
                        label: Text(option.title),
                        selectedColor: p.brandSoft,
                        side: BorderSide(
                          color: rate == option.value ? p.brand : p.outline,
                          width: rate == option.value ? 1.5 : 1,
                        ),
                        labelStyle: TextStyle(
                          color: rate == option.value ? p.brand : p.textPrimary,
                          fontWeight: rate == option.value
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
        OnboardingBottomContinue(onPressed: canContinue ? onNext : null),
      ],
    );
  }
}

/// Step 2: Sex choice + Age slider combined cleanly.
class OnboardingSexAgeStep extends StatelessWidget {
  const OnboardingSexAgeStep({
    super.key,
    required this.sex,
    required this.age,
    required this.onSelectSex,
    required this.onAgeChanged,
    required this.onNext,
  });

  final String sex;
  final int age;
  final ValueChanged<String> onSelectSex;
  final ValueChanged<int> onAgeChanged;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final options = OnboardingConstants.sexOptions(l10n);

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 20, 22, 18),
            children: [
              OnboardingQuestionIntro(
                eyebrow: l10n.onboardingEyebrowBody,
                icon: Icons.person_outline_rounded,
                title: l10n.onboardingSexAgeTitle,
                subtitle: l10n.onboardingSexAgeSubtitle,
              ),
              const SizedBox(height: 18),
              for (final option in options)
                OnboardingSelectableCard(
                  option: option,
                  selected: sex == option.value,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onSelectSex(option.value);
                  },
                ),
              const SizedBox(height: 14),
              OnboardingCompactSliderCard(
                label: l10n.onboardingAgeTitle,
                valueLabel: '$age ${l10n.onboardingAgeUnit}',
                value: age.toDouble(),
                min: 10,
                max: 80,
                divisions: 70,
                minLabel: '10',
                maxLabel: '80',
                onChanged: (v) => onAgeChanged(v.round()),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.onboardingPrivacyHint,
                style: TextStyle(
                  color: p.textSecondary,
                  fontSize: 10,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        OnboardingBottomContinue(onPressed: sex.isEmpty ? null : onNext),
      ],
    );
  }
}

/// Step 3: Height + Current Weight sliders combined cleanly.
class OnboardingHeightWeightStep extends StatelessWidget {
  const OnboardingHeightWeightStep({
    super.key,
    required this.height,
    required this.weight,
    required this.onHeightChanged,
    required this.onWeightChanged,
    required this.onNext,
  });

  final double height;
  final double weight;
  final ValueChanged<double> onHeightChanged;
  final ValueChanged<double> onWeightChanged;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 20, 22, 18),
            children: [
              OnboardingQuestionIntro(
                eyebrow: l10n.onboardingEyebrowBody,
                icon: Icons.straighten_rounded,
                title: l10n.onboardingHeightWeightTitle,
                subtitle: l10n.onboardingHeightWeightSubtitle,
              ),
              const SizedBox(height: 18),
              OnboardingCompactSliderCard(
                label: l10n.height,
                valueLabel: '${height.round()} cm',
                value: height,
                min: 140,
                max: 220,
                divisions: 80,
                minLabel: '140 cm',
                maxLabel: '220 cm',
                onChanged: onHeightChanged,
              ),
              const SizedBox(height: 12),
              OnboardingCompactSliderCard(
                label: l10n.weight,
                valueLabel: '${weight.toStringAsFixed(1)} kg',
                value: weight,
                min: 30,
                max: 200,
                divisions: 170,
                minLabel: '30 kg',
                maxLabel: '200 kg',
                onChanged: onWeightChanged,
              ),
            ],
          ),
        ),
        OnboardingBottomContinue(onPressed: onNext),
      ],
    );
  }
}
