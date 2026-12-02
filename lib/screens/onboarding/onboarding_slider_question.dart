import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import 'onboarding_header.dart';

class OnboardingSliderQuestion extends StatelessWidget {
  const OnboardingSliderQuestion({
    super.key,
    required this.eyebrow,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.unit,
    required this.format,
    required this.onChanged,
    required this.onNext,
  });

  final String eyebrow;
  final IconData icon;
  final String title;
  final String subtitle;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final String unit;
  final String Function(double) format;
  final ValueChanged<double> onChanged;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 28, 22, 18),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight:
                      (constraints.maxHeight - 46).clamp(0.0, double.infinity),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    OnboardingQuestionIntro(
                      eyebrow: eyebrow,
                      icon: icon,
                      title: title,
                      subtitle: subtitle,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Column(
                        children: [
                          Center(
                            child: Column(
                              children: [
                                Text(
                                  format(value),
                                  style: TextStyle(
                                    color: p.textPrimary,
                                    fontSize: 52,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -1.5,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                                Text(
                                  unit,
                                  style: TextStyle(
                                    color: p.textSecondary,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 22),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: p.brand,
                              inactiveTrackColor: p.surfaceRaised,
                              thumbColor: p.brand,
                              overlayColor: p.brand.withValues(alpha: .14),
                              trackHeight: 5,
                              thumbShape: const RoundSliderThumbShape(
                                enabledThumbRadius: 12,
                              ),
                            ),
                            child: Slider(
                              value: value.clamp(min, max),
                              min: min,
                              max: max,
                              divisions: divisions,
                              onChanged: onChanged,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${min.toInt()} $unit',
                                style: TextStyle(
                                  color: p.textSecondary,
                                  fontSize: 10,
                                ),
                              ),
                              Text(
                                '${max.toInt()} $unit',
                                style: TextStyle(
                                  color: p.textSecondary,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox.shrink(),
                  ],
                ),
              ),
            ),
          ),
        ),
        OnboardingBottomContinue(onPressed: onNext),
      ],
    );
  }
}
