import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';

class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({
    super.key,
    required this.page,
    required this.total,
    required this.onBack,
    this.onSkip,
  });

  final int page;
  final int total;
  final VoidCallback onBack;
  final VoidCallback? onSkip;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final progress = total <= 0 ? 1.0 : ((page + 1) / total).clamp(0.0, 1.0);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(18, 8, 22, 0),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: Icon(Icons.arrow_back_rounded, color: p.textPrimary),
            tooltip: l10n.back,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.onboardingStepOf(page + 1, total),
                        style: TextStyle(color: p.textSecondary, fontSize: 11),
                      ),
                    ),
                    Text(
                      '${(progress * 100).round()}%',
                      style: TextStyle(
                        color: p.textSecondary,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 4,
                    backgroundColor: p.surfaceRaised,
                    color: p.brand,
                  ),
                ),
              ],
            ),
          ),
          if (onSkip != null) ...[
            const SizedBox(width: 6),
            TextButton(
              onPressed: onSkip,
              child: Text(l10n.onboardingSkip),
            ),
          ],
        ],
      ),
    );
  }
}

class OnboardingQuestionIntro extends StatelessWidget {
  const OnboardingQuestionIntro({
    super.key,
    required this.eyebrow,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final String eyebrow;
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 46,
          height: 46,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: p.brandSoft,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: p.brand, size: 23),
        ),
        const SizedBox(height: 22),
        Text(
          eyebrow,
          style: TextStyle(
            color: p.textSecondary,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: Theme.of(context)
              .textTheme
              .headlineMedium
              ?.copyWith(fontSize: 27, height: 1.13),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: TextStyle(color: p.textSecondary, fontSize: 13, height: 1.45),
        ),
      ],
    );
  }
}

class OnboardingBottomContinue extends StatelessWidget {
  const OnboardingBottomContinue({
    super.key,
    required this.onPressed,
    this.label,
  });

  final VoidCallback? onPressed;
  final String? label;

  @override
  Widget build(BuildContext context) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 9, 20, 12),
          child: SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: onPressed,
              child: Text(label ?? context.l10n.continueBtn),
            ),
          ),
        ),
      );
}
