import 'package:flutter/material.dart';

import '../../providers/lifestyle_provider.dart';
import '../../services/app_text.dart';
import '../../theme/app_theme.dart';

export 'today_mood_card.dart';
import '../fasting_screen.dart';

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
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Measurements',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              TextButton(onPressed: onGoal, child: const Text('More')),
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
                  context.tr('Weight', 'Cân nặng'),
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${context.tr('Goal', 'Mục tiêu')}: ${life.goalWeightKg.toStringAsFixed(1)} kg',
                  style: TextStyle(color: p.textSecondary),
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    IconButton(
                      onPressed: () => onAdjust(-.1),
                      icon: const Icon(Icons.remove_circle_outline, size: 39),
                    ),
                    Text(
                      '${life.currentWeightKg.toStringAsFixed(1)} kg',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    IconButton(
                      onPressed: () => onAdjust(.1),
                      icon: const Icon(Icons.add_circle_outline, size: 39),
                    ),
                  ],
                ),
                Text(
                  context.tr(
                    'Daily target adjusts with weight',
                    'Mục tiêu hằng ngày tự điều chỉnh theo cân nặng',
                  ),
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
              context.tr('Fasting', 'Nhịn ăn'),
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              'Manage your fasting routine · plan and track your fasts.',
              style: TextStyle(color: p.textSecondary),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FastingScreen()),
              ),
              child: Text(context.tr('Go to Fasting', 'Mở nhịn ăn')),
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 23, 20, 0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.tr('Water', 'Nước'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Text(
                '${(life.waterMl / 1000).toStringAsFixed(1)} / ${(life.waterGoalMl / 1000).toStringAsFixed(1)} L',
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
                LinearProgressIndicator(
                  value: life.waterProgress,
                  minHeight: 7,
                  borderRadius: BorderRadius.circular(8),
                  backgroundColor: p.surfaceRaised,
                  color: p.brand,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (var i = 0; i < life.waterCupsGoal; i++)
                      InkWell(
                        onTap: () => i < life.waterCups
                            ? life.undoWater()
                            : life.addWater(),
                        child: Container(
                          width: 34,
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
                            color:
                                i < life.waterCups ? p.brand : p.textSecondary,
                          ),
                        ),
                      ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerRight,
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.tr('Activities', 'Hoạt động'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              TextButton(onPressed: onAddActivity, child: const Text('More')),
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
                            '${life.steps} ${context.tr('steps', 'bước')}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 17,
                            ),
                          ),
                          Text(
                            '${context.tr('Goal', 'Mục tiêu')} ${life.stepGoal}',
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
                LinearProgressIndicator(
                  value: life.stepProgress,
                  minHeight: 7,
                  borderRadius: BorderRadius.circular(8),
                  backgroundColor: p.surfaceRaised,
                  color: p.brand,
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    Text(
                      '${life.activityCaloriesToday} ${context.tr('kcal burned', 'kcal đã đốt')}',
                      style: TextStyle(color: p.textSecondary, fontSize: 12),
                    ),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: onConnectHealth,
                      icon: const Icon(Icons.link, size: 17),
                      label: const Text('Connect'),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: onEditSteps,
                  child: const Text('Track steps manually'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
