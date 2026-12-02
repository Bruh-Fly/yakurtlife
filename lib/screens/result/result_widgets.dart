import 'dart:io';

import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../models/food_result.dart';
import '../../theme/app_theme.dart';

class ResultSliverAppBar extends StatelessWidget {
  const ResultSliverAppBar({super.key, required this.imageFile});

  final File imageFile;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return SliverAppBar(
      expandedHeight: 300,
      pinned: false,
      leading: Padding(
        padding: const EdgeInsets.all(4),
        child: Tooltip(
          message: l10n.back,
          child: Material(
            color: p.surface.withValues(alpha: .94),
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => Navigator.pop(context),
              child: SizedBox(
                width: 48,
                height: 48,
                child: Icon(
                  Icons.arrow_back_rounded,
                  color: p.textPrimary,
                  size: 20,
                ),
              ),
            ),
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.file(
              imageFile,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: p.surfaceRaised,
                child: Icon(
                  Icons.restaurant_outlined,
                  color: p.textSecondary,
                  size: 42,
                ),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    p.scrim.withValues(alpha: .12),
                    Colors.transparent,
                    p.background.withValues(alpha: .97),
                  ],
                  stops: const [0, .48, 1],
                ),
              ),
            ),
            PositionedDirectional(
              start: 22,
              bottom: 24,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                decoration: BoxDecoration(
                  color: p.surface.withValues(alpha: .92),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.auto_awesome_outlined,
                      size: 14,
                      color: p.brand,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      l10n.analysisBadge,
                      style: TextStyle(
                        color: p.textPrimary,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultMealTypeSelector extends StatelessWidget {
  const ResultMealTypeSelector({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  final String selected;
  final ValueChanged<String> onSelect;

  static const _keys = [
    ('breakfast', Icons.wb_sunny_outlined),
    ('lunch', Icons.light_mode_outlined),
    ('dinner', Icons.nightlight_outlined),
    ('snack', Icons.cookie_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Wrap(
      spacing: 7,
      runSpacing: 7,
      children: _keys.map((option) {
        final active = selected == option.$1;
        return ChoiceChip(
          selected: active,
          showCheckmark: false,
          onSelected: (_) => onSelect(option.$1),
          avatar: Icon(
            option.$2,
            size: 15,
            color: active ? p.onBrand : p.textSecondary,
          ),
          label: Text(L10nHelpers.mealType(l10n, option.$1)),
          labelStyle: TextStyle(
            color: active ? p.onBrand : p.textSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
          backgroundColor: p.surface,
          selectedColor: p.brand,
          side: BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
        );
      }).toList(),
    );
  }
}

class ResultNutritionGrid extends StatelessWidget {
  const ResultNutritionGrid({
    super.key,
    required this.result,
    required this.calorieCount,
  });

  final FoodResult result;
  final Animation<int> calorieCount;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final items = [
      (l10n.calories, '${result.calories}', l10n.kcal, p.brand),
      (l10n.protein, result.protein.toStringAsFixed(0), 'g', p.protein),
      (l10n.carbs, result.carbs.toStringAsFixed(0), 'g', p.carbs),
      (l10n.fat, result.fat.toStringAsFixed(0), 'g', p.fat),
    ];
    return Row(
      children: List.generate(items.length, (index) {
        final item = items[index];
        return Expanded(
          child: Container(
            margin: EdgeInsetsDirectional.only(
              end: index == items.length - 1 ? 0 : 7,
            ),
            padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 7),
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Column(
              children: [
                if (index == 0)
                  AnimatedBuilder(
                    animation: calorieCount,
                    builder: (_, __) => FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        L10nHelpers.formatInt(context, calorieCount.value),
                        style: TextStyle(
                          color: item.$4,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          height: 1.2,
                        ),
                      ),
                    ),
                  )
                else
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      item.$2,
                      style: TextStyle(
                        color: item.$4,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                      ),
                    ),
                  ),
                const SizedBox(height: 5),
                Text(
                  '${item.$1} · ${item.$3}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: p.textSecondary, fontSize: 9),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class ResultFeedbackCard extends StatelessWidget {
  const ResultFeedbackCard({
    super.key,
    required this.submitted,
    required this.saving,
    required this.onFeedback,
  });

  final bool submitted;
  final bool saving;
  final ValueChanged<bool> onFeedback;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: palette.surface,
        border: Border.all(color: palette.outline),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: submitted
          ? Row(
              children: [
                Icon(Icons.favorite_rounded, color: palette.brand, size: 19),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    l10n.feedbackThanks,
                    style: TextStyle(color: palette.textPrimary, fontSize: 12),
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.feedbackQuestion,
                  style: TextStyle(
                    color: palette.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: saving ? null : () => onFeedback(true),
                      icon: const Icon(Icons.thumb_up_alt_outlined, size: 17),
                      label: Text(l10n.yes),
                    ),
                    OutlinedButton.icon(
                      onPressed: saving ? null : () => onFeedback(false),
                      icon: const Icon(Icons.thumb_down_alt_outlined, size: 17),
                      label: Text(l10n.needsCorrection),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}
