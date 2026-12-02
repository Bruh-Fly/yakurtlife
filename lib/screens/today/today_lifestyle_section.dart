import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../providers/lifestyle_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/motion_widgets.dart';
import '../fasting_screen.dart';

export 'today_mood_card.dart';

class MeasurementsCard extends StatelessWidget {
  const MeasurementsCard({
    super.key,
    required this.life,
    required this.onAdjust,
    required this.onGoal,
  });

  final LifestyleProvider life;
  final ValueChanged<double> onAdjust;
  final VoidCallback onGoal;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.measurements,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              TextButton(onPressed: onGoal, child: Text(l10n.more)),
            ],
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
            decoration: BoxDecoration(
              color: p.surface,
              border: Border.all(color: p.outline, width: 1.5),
              borderRadius: BorderRadius.circular(23),
            ),
            child: Column(
              children: [
                Text(
                  l10n.weight,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${l10n.goal}: ${L10nHelpers.formatDecimal(context, life.goalWeightKg)} kg',
                  style: TextStyle(color: p.textSecondary),
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    IconButton(
                      tooltip: l10n.decreaseWeightTooltip,
                      onPressed: () => onAdjust(-.1),
                      icon: const Icon(Icons.remove_circle_outline, size: 36),
                    ),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '${L10nHelpers.formatDecimal(context, life.currentWeightKg)} kg',
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.increaseWeightTooltip,
                      onPressed: () => onAdjust(.1),
                      icon: const Icon(Icons.add_circle_outline, size: 36),
                    ),
                  ],
                ),
                Text(
                  l10n.dailyTargetAdjustsWeight,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: p.textSecondary, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FastingPromoCard extends StatelessWidget {
  const FastingPromoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(19),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          children: [
            Text(
              l10n.fasting,
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.fastingPromoDesc,
              textAlign: TextAlign.center,
              style: TextStyle(color: p.textSecondary),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (_) => const FastingScreen()),
              ),
              child: Text(l10n.goToFasting),
            ),
          ],
        ),
      ),
    );
  }
}

class WaterCard extends StatelessWidget {
  const WaterCard({super.key, required this.life});

  final LifestyleProvider life;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 23, 20, 0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.water,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Text(
                '${L10nHelpers.formatDecimal(context, life.waterMl / 1000)} / ${L10nHelpers.formatDecimal(context, life.waterGoalMl / 1000)} L',
                style: TextStyle(color: p.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedProgressBar(
                  value: life.waterProgress,
                  minHeight: 7,
                  borderRadius: 8,
                  backgroundColor: p.surfaceRaised,
                  color: p.brand,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: [
                    for (var i = 0; i < life.waterCupsGoal; i++)
                      Semantics(
                        button: true,
                        selected: i < life.waterCups,
                        label: l10n.waterCupSemantic(i + 1, life.waterCupsGoal),
                        child: BounceTapScale(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () => i < life.waterCups
                              ? life.undoWater()
                              : life.addWater(),
                          child: SizedBox(
                            width: 48,
                            height: 48,
                            child: Center(
                              child: AnimatedContainer(
                                duration: motionDuration(
                                  context,
                                  const Duration(milliseconds: 180),
                                ),
                                width: 38,
                                height: 38,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: i < life.waterCups
                                      ? p.brandSoft
                                      : p.surfaceRaised,
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: Icon(
                                  Icons.water_drop_outlined,
                                  size: 18,
                                  color: i < life.waterCups
                                      ? p.brand
                                      : p.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton.icon(
                    onPressed: () => life.addWater(),
                    icon: const Icon(Icons.add),
                    label: const Text('250 ml'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ActivityCard extends StatelessWidget {
  const ActivityCard({
    super.key,
    required this.life,
    required this.onAddActivity,
    required this.onConnectHealth,
    required this.onEditSteps,
  });

  final LifestyleProvider life;
  final VoidCallback onAddActivity;
  final VoidCallback onConnectHealth;
  final VoidCallback onEditSteps;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.activities,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              TextButton(onPressed: onAddActivity, child: Text(l10n.more)),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.directions_walk, color: p.brand, size: 25),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${L10nHelpers.formatInt(context, life.steps)} ${l10n.stepsUnit}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 17,
                            ),
                          ),
                          Text(
                            '${l10n.goal} ${L10nHelpers.formatInt(context, life.stepGoal)}',
                            style:
                                TextStyle(color: p.textSecondary, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${(life.stepProgress * 100).round()}%',
                      style: TextStyle(
                        color: p.brand,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 11),
                AnimatedProgressBar(
                  value: life.stepProgress,
                  minHeight: 7,
                  borderRadius: 8,
                  backgroundColor: p.surfaceRaised,
                  color: p.brand,
                ),
                const SizedBox(height: 7),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  children: [
                    Text(
                      '${L10nHelpers.formatInt(context, life.activityCaloriesToday)} ${l10n.kcalBurned}',
                      style: TextStyle(color: p.textSecondary, fontSize: 12),
                    ),
                    TextButton.icon(
                      onPressed: onConnectHealth,
                      icon: const Icon(Icons.link, size: 17),
                      label: Text(l10n.connect),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: onEditSteps,
                  child: Text(l10n.trackStepsManually),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
