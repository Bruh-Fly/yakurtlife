import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/l10n.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/guest_sign_in_dialog.dart';
import '../../widgets/motion_widgets.dart';
import '../history_screen.dart';
import '../nutrition_screens.dart';
import '../rewards_screen.dart';

class TodayHeader extends StatelessWidget {
  const TodayHeader({
    super.key,
    required this.dateLabel,
    required this.selectedDate,
    required this.currentStreak,
    required this.diamonds,
    required this.onPickDate,
  });

  final String dateLabel;
  final DateTime selectedDate;
  final int currentStreak;
  final int diamonds;
  final VoidCallback onPickDate;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dateLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(fontSize: 28),
                ),
                InkWell(
                  onTap: onPickDate,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            L10nHelpers.formatShortDate(context, selectedDate),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: p.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 2),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 16,
                          color: p.textSecondary,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          _HeaderBadge(
            icon: Icons.local_fire_department_rounded,
            color: p.streak,
            value: '$currentStreak',
            semanticLabel: '${l10n.dayStreak}: $currentStreak',
            onTap: () => _openRewards(context),
          ),
          const SizedBox(width: 4),
          _HeaderBadge(
            icon: Icons.diamond_rounded,
            color: p.diamond,
            value: '$diamonds',
            valueColor: p.diamond,
            semanticLabel: '${l10n.streakAndDiamonds}: $diamonds',
            onTap: () => _openRewards(context),
          ),
          IconButton(
            tooltip: l10n.history,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const HistoryScreen()),
            ),
            icon: Icon(Icons.calendar_month_outlined, color: p.textPrimary),
          ),
        ],
      ),
    );
  }

  void _openRewards(BuildContext context) {
    if (context.read<AppProvider>().isGuestMode) {
      showGuestSignInDialog(
        context,
        featureName: context.l10n.guestFeatureRewards,
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => const RewardsScreen()),
    );
  }
}

class _HeaderBadge extends StatelessWidget {
  const _HeaderBadge({
    required this.icon,
    required this.color,
    required this.value,
    required this.semanticLabel,
    required this.onTap,
    this.valueColor,
  });

  final IconData icon;
  final Color color;
  final String value;
  final String semanticLabel;
  final Color? valueColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label: semanticLabel,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: color, size: 20),
                  const SizedBox(width: 2),
                  Text(
                    value,
                    style: TextStyle(
                      color: valueColor,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}

class TodaySummaryCard extends StatelessWidget {
  const TodaySummaryCard({
    super.key,
    required this.selectedDate,
    required this.calories,
    required this.calorieGoal,
    required this.remaining,
    required this.burned,
    required this.carbs,
    required this.carbsGoal,
    required this.protein,
    required this.proteinGoal,
    required this.fat,
    required this.fatGoal,
    required this.onOpenSummary,
  });

  final DateTime selectedDate;
  final int calories;
  final int calorieGoal;
  final int remaining;
  final int burned;
  final double carbs;
  final double carbsGoal;
  final double protein;
  final double proteinGoal;
  final double fat;
  final double fatGoal;
  final VoidCallback onOpenSummary;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: onOpenSummary,
                  child: Text(
                    l10n.summary,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => NutritionDetailsScreen(date: selectedDate),
                  ),
                ),
                child: Text(l10n.details),
              ),
            ],
          ),
          InkWell(
            onTap: onOpenSummary,
            borderRadius: BorderRadius.circular(22),
            child: Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: p.surface,
                border: Border.all(color: p.outline),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  _buildCalorieRow(context, p),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _SummaryMacro(
                          label: l10n.carbs,
                          value: carbs,
                          goal: carbsGoal,
                          color: p.carbs,
                        ),
                      ),
                      Expanded(
                        child: _SummaryMacro(
                          label: l10n.protein,
                          value: protein,
                          goal: proteinGoal,
                          color: p.protein,
                        ),
                      ),
                      Expanded(
                        child: _SummaryMacro(
                          label: l10n.fat,
                          value: fat,
                          goal: fatGoal,
                          color: p.fat,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalorieRow(BuildContext context, AppPalette p) {
    final l10n = context.l10n;
    final progress =
        calorieGoal <= 0 ? 0.0 : (calories / calorieGoal).clamp(0.0, 1.0);
    return Row(
      children: [
        Expanded(
          child: _CalorieStat(
            label: l10n.eaten,
            value: L10nHelpers.formatInt(context, calories),
            color: p.textPrimary,
          ),
        ),
        Semantics(
          label:
              '${l10n.remaining}: $remaining ${l10n.kcal}, ${l10n.eaten}: $calories / $calorieGoal ${l10n.kcal}',
          child: SizedBox(
            width: 125,
            height: 125,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 112,
                  height: 112,
                  child: AnimatedProgressRing(
                    value: progress,
                    strokeWidth: 9,
                    backgroundColor: p.surfaceRaised,
                    color: p.brand,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          L10nHelpers.formatInt(context, remaining),
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: p.textPrimary,
                          ),
                        ),
                      ),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          l10n.remaining,
                          maxLines: 1,
                          style: TextStyle(
                            color: p.textSecondary,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: _CalorieStat(
            label: l10n.burned,
            value: L10nHelpers.formatInt(context, burned),
            color: p.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _CalorieStat extends StatelessWidget {
  const _CalorieStat({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) => Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 17,
                fontWeight: FontWeight.w700,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: context.palette.textSecondary,
              fontSize: 10,
            ),
          ),
        ],
      );
}

class _SummaryMacro extends StatelessWidget {
  const _SummaryMacro({
    required this.label,
    required this.value,
    required this.goal,
    required this.color,
  });

  final String label;
  final double value;
  final double goal;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final progress = goal <= 0 ? 0.0 : (value / goal).clamp(0.0, 1.0);
    return Semantics(
      label: '$label: ${value.round()} / ${goal.round()} g',
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: p.textSecondary, fontSize: 11),
            ),
            const SizedBox(height: 7),
            AnimatedProgressBar(
              value: progress,
              minHeight: 7,
              borderRadius: 8,
              color: color,
              backgroundColor: p.surfaceRaised,
            ),
            const SizedBox(height: 5),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                '${value.round()} / ${goal.round()} g',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
