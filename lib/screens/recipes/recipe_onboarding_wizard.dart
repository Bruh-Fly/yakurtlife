import 'package:flutter/material.dart';

import '../../constants/recipe_constants.dart';
import '../../services/app_text.dart';
import '../../theme/app_theme.dart';

class RecipeOnboardingWizard extends StatelessWidget {
  const RecipeOnboardingWizard({
    super.key,
    required this.step,
    required this.level,
    required this.time,
    required this.diet,
    required this.onSelect,
    required this.onContinue,
  });

  final int step;
  final String level;
  final String time;
  final String diet;
  final ValueChanged<String> onSelect;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(26, 18, 26, 18),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (step + 1) / 4,
              minHeight: 6,
              borderRadius: BorderRadius.circular(9),
              backgroundColor: p.surfaceRaised,
              color: p.brand,
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: (constraints.maxHeight - 32)
                          .clamp(0.0, double.infinity),
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 600),
                        child: step == 0
                            ? _WelcomePanel(
                                imageSize: (constraints.maxWidth * .62)
                                    .clamp(150.0, 230.0)
                                    .toDouble(),
                              )
                            : _QuestionPanel(
                                step: step,
                                selectedValue: _selectedValue,
                                onSelect: onSelect,
                              ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 58,
              child: ElevatedButton(
                onPressed: onContinue,
                child: Text(
                  step == 0
                      ? context.tr('Get Started', 'Bắt đầu')
                      : step == 3
                          ? context.tr('Show me recipes', 'Xem công thức')
                          : context.tr('Continue', 'Tiếp tục'),
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String get _selectedValue => switch (step) {
        1 => level,
        2 => time,
        _ => diet,
      };
}

class _WelcomePanel extends StatelessWidget {
  const _WelcomePanel({required this.imageSize});

  final double imageSize;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: imageSize,
          width: imageSize,
          decoration: BoxDecoration(
            color: p.brandSoft,
            borderRadius: BorderRadius.circular(34),
          ),
          child: Center(
            child: Text(
              '🥗\n🍲\n🥕',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: imageSize * .24, height: 1.28),
            ),
          ),
        ),
        const SizedBox(height: 32),
        Text(
          context.tr('Welcome to recipes!', 'Chào mừng đến với công thức!'),
          textAlign: TextAlign.center,
          style: Theme.of(context)
              .textTheme
              .headlineMedium
              ?.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 15),
        Text(
          context.tr(
            'Transform your cooking experience into a delightful and rewarding adventure.',
            'Biến việc nấu ăn thành một hành trình thú vị và bổ ích.',
          ),
          textAlign: TextAlign.center,
          style: TextStyle(color: p.textSecondary, fontSize: 17, height: 1.35),
        ),
        const SizedBox(height: 25),
        Text(
          context.tr(
            'Let’s start by answering a few quick questions about your cooking habits and preferences.',
            'Hãy trả lời vài câu hỏi ngắn về thói quen và sở thích nấu ăn của bạn.',
          ),
          textAlign: TextAlign.center,
          style: TextStyle(color: p.textSecondary, fontSize: 15, height: 1.4),
        ),
      ],
    );
  }
}

class _QuestionPanel extends StatelessWidget {
  const _QuestionPanel({
    required this.step,
    required this.selectedValue,
    required this.onSelect,
  });

  final int step;
  final String selectedValue;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final options = switch (step) {
      1 => const [
          ('🥄', 'Beginner', 'I am learning the basics'),
          ('🍳', 'Home cook', 'I cook familiar meals'),
          ('👩‍🍳', 'Confident', 'I enjoy trying new techniques'),
        ],
      2 => const [
          ('⚡', 'Under 20 min', 'Quick recipes'),
          ('⏱️', 'Under 45 min', 'A little more time'),
          ('🧑‍🍳', 'Any time', 'No time limit'),
        ],
      _ => const [
          ('🥗', 'No preference', 'Show all recipes'),
          ('🌱', 'Vegetarian', 'Plant-forward ideas'),
          ('🌿', 'Vegan', 'Plant-based recipes'),
        ],
    };
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          switch (step) {
            1 => context.tr(
                'What is your cooking level?',
                'Trình độ nấu ăn của bạn?',
              ),
            2 => context.tr(
                'How much time do you have?',
                'Bạn có bao nhiêu thời gian?',
              ),
            _ => context.tr(
                'What kind of food do you prefer?',
                'Bạn thích loại món ăn nào?',
              ),
          },
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        Text(
          context.tr(
            'You can change these preferences any time.',
            'Bạn có thể thay đổi lựa chọn này bất cứ lúc nào.',
          ),
          style: TextStyle(color: p.textSecondary),
        ),
        const SizedBox(height: 22),
        for (final option in options)
          _WizardOptionTile(
            emoji: option.$1,
            title: context.tr(
              option.$2,
              RecipeConstants.recipeVietnamese(option.$2),
            ),
            subtitle: context.tr(
              option.$3,
              RecipeConstants.recipeVietnamese(option.$3),
            ),
            selected: selectedValue == option.$2,
            onTap: () => onSelect(option.$2),
          ),
      ],
    );
  }
}

class _WizardOptionTile extends StatelessWidget {
  const _WizardOptionTile({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String emoji;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Material(
        color: p.surface,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: selected ? p.brand : p.outline,
                width: selected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 30)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(color: p.textSecondary, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Icon(
                  selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                  color: selected ? p.brand : p.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
