import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../constants/onboarding_constants.dart';
import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';
import 'onboarding_header.dart';

export 'onboarding_slider_question.dart';

class OnboardingChoiceQuestion extends StatelessWidget {
  const OnboardingChoiceQuestion({
    super.key,
    required this.eyebrow,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.options,
    required this.selected,
    required this.onSelect,
    required this.onNext,
  });

  final String eyebrow;
  final IconData icon;
  final String title;
  final String subtitle;
  final List<OnboardingChoiceOption> options;
  final String selected;
  final ValueChanged<String> onSelect;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 28, 22, 18),
            children: [
              OnboardingQuestionIntro(
                eyebrow: eyebrow,
                icon: icon,
                title: title,
                subtitle: subtitle,
              ),
              const SizedBox(height: 23),
              for (final option in options)
                _ChoiceOptionTile(
                  option: option,
                  isSelected: selected == option.value,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onSelect(option.value);
                  },
                ),
              const SizedBox(height: 8),
              Text(
                context.l10n.onboardingPrivacyHint,
                style: TextStyle(
                  color: p.textSecondary,
                  fontSize: 10,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        OnboardingBottomContinue(onPressed: selected.isEmpty ? null : onNext),
      ],
    );
  }
}

class _ChoiceOptionTile extends StatelessWidget {
  const _ChoiceOptionTile({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final OnboardingChoiceOption option;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Semantics(
        button: true,
        selected: isSelected,
        label: '${option.title}. ${option.detail}',
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.md),
          onTap: onTap,
          child: AnimatedContainer(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 170),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: isSelected ? p.brandSoft : p.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(
                color: isSelected ? p.brand.withValues(alpha: .65) : p.outline,
                width: isSelected ? 1.4 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? p.brand.withValues(alpha: .12)
                        : p.surfaceRaised,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(
                    option.icon,
                    color: isSelected ? p.brand : p.textSecondary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        option.title,
                        style: TextStyle(
                          color: p.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        option.detail,
                        style: TextStyle(color: p.textSecondary, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                AnimatedContainer(
                  duration: disableAnimations
                      ? Duration.zero
                      : const Duration(milliseconds: 160),
                  width: 21,
                  height: 21,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? p.brand : p.outline,
                      width: isSelected ? 6 : 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OnboardingNameQuestion extends StatelessWidget {
  const OnboardingNameQuestion({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onNext,
    this.onSkip,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onNext;
  final VoidCallback? onSkip;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 18),
            children: [
              OnboardingQuestionIntro(
                eyebrow: l10n.onboardingEyebrowPersonal,
                icon: Icons.waving_hand_outlined,
                title: l10n.onboardingNameTitle,
                subtitle: l10n.onboardingNameSubtitle,
              ),
              const SizedBox(height: 22),
              TextField(
                controller: controller,
                onChanged: onChanged,
                textCapitalization: TextCapitalization.words,
                maxLength: 40,
                decoration: InputDecoration(
                  labelText: l10n.onboardingNameLabel,
                  hintText: l10n.onboardingNameHint,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.onboardingNameSkipHint,
                style: TextStyle(color: p.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ),
        OnboardingBottomContinue(
          onPressed:
              controller.text.trim().isEmpty ? (onSkip ?? onNext) : onNext,
        ),
      ],
    );
  }
}

class OnboardingWelcomeStep extends StatelessWidget {
  const OnboardingWelcomeStep({
    super.key,
    required this.name,
    required this.onNext,
  });

  final String name;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Column(
      children: [
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 92,
                    height: 92,
                    decoration:
                        BoxDecoration(color: p.brand, shape: BoxShape.circle),
                    child: Icon(
                      Icons.waving_hand_outlined,
                      color: p.onBrand,
                      size: 38,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    name.isEmpty
                        ? l10n.onboardingWelcomePlain
                        : l10n.onboardingWelcomeGreeting,
                    style: TextStyle(color: p.textSecondary, fontSize: 16),
                  ),
                  if (name.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      name,
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .headlineLarge
                          ?.copyWith(fontSize: 36),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Text(
                    l10n.onboardingWelcomeMessage,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: p.textSecondary,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        OnboardingBottomContinue(onPressed: onNext),
      ],
    );
  }
}
