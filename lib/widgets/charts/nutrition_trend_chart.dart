import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../services/analytics_service.dart';
import '../../theme/app_theme.dart';

class NutritionTrendChartCard extends StatelessWidget {
  const NutritionTrendChartCard({
    super.key,
    required this.summary,
    required this.calorieGoal,
    required this.selectedDays,
    required this.onRangeChanged,
  });

  final NutritionSeriesSummary summary;
  final int calorieGoal;
  final int selectedDays;
  final ValueChanged<int> onRangeChanged;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: p.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.bar_chart_rounded, color: p.brand, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.chartCaloriesTitle,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<int>(
              segments: [
                ButtonSegment(value: 7, label: Text(l10n.chartRange7Days)),
                ButtonSegment(value: 30, label: Text(l10n.chartRange30Days)),
              ],
              selected: {selectedDays},
              onSelectionChanged: (set) => onRangeChanged(set.first),
            ),
          ),
          const SizedBox(height: 12),
          if (summary.loggedDayCount == 0)
            _buildEmpty(p, l10n)
          else ...[
            _buildCalorieChart(context, p, l10n),
            const SizedBox(height: 16),
            _buildMacroSummary(context, p, l10n),
          ],
        ],
      ),
    );
  }

  Widget _buildEmpty(AppPalette p, AppLocalizations l10n) => Semantics(
        label:
            '${l10n.chartCaloriesEmptyTitle}. ${l10n.chartCaloriesEmptyBody}',
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              Icon(
                Icons.restaurant_outlined,
                color: p.textSecondary,
                size: 30,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.chartCaloriesEmptyTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: p.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.chartCaloriesEmptyBody,
                textAlign: TextAlign.center,
                style: TextStyle(color: p.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ),
      );

  Widget _buildCalorieChart(
    BuildContext context,
    AppPalette p,
    AppLocalizations l10n,
  ) {
    final points = summary.points;
    final safeGoal = calorieGoal > 0 ? calorieGoal : 2000;
    final topRaw = math.max(summary.maxCalories, safeGoal);
    final maxY = ((topRaw * 1.18) / 100).ceil() * 100.0;
    final barWidth = points.length <= 7 ? 18.0 : 5.5;
    final labelStep = points.length <= 7 ? 1 : 6;
    final avgText = L10nHelpers.formatInt(context, summary.avgCalories.round());
    final goalText = L10nHelpers.formatInt(context, safeGoal);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.chartGoalLineLabel(goalText),
          style: TextStyle(
            color: p.brand,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Semantics(
          label: l10n.chartCaloriesSemantics(summary.days, avgText, goalText),
          child: ExcludeSemantics(
            child: SizedBox(
              height: 195,
              child: BarChart(
                BarChartData(
                  maxY: maxY,
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (_) => FlLine(
                      color: p.outline.withValues(alpha: 0.6),
                      strokeWidth: 1,
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  extraLinesData: ExtraLinesData(
                    horizontalLines: [
                      HorizontalLine(
                        y: safeGoal.toDouble(),
                        color: p.brand,
                        strokeWidth: 1.5,
                        dashArray: const [6, 4],
                      ),
                    ],
                  ),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 44,
                        getTitlesWidget: (value, _) => Padding(
                          padding: const EdgeInsetsDirectional.only(end: 6),
                          child: Text(
                            L10nHelpers.formatInt(context, value.round()),
                            style: TextStyle(
                              color: p.textSecondary,
                              fontSize: 10,
                            ),
                            textAlign: TextAlign.end,
                          ),
                        ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 26,
                        getTitlesWidget: (value, _) {
                          final idx = value.round();
                          if (idx < 0 ||
                              idx >= points.length ||
                              idx % labelStep != 0) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              L10nHelpers.formatDayMonth(
                                context,
                                points[idx].date,
                              ),
                              style: TextStyle(
                                color: p.textSecondary,
                                fontSize: 10,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (_) => p.surfaceRaised,
                      getTooltipItem: (group, _, rod, __) {
                        final pt = points[group.x];
                        return BarTooltipItem(
                          '${L10nHelpers.formatDayMonth(context, pt.date)}\n${L10nHelpers.formatInt(context, pt.calories)} ${l10n.kcal}',
                          TextStyle(
                            color: p.textPrimary,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      },
                    ),
                  ),
                  barGroups: [
                    for (var i = 0; i < points.length; i++)
                      BarChartGroupData(
                        x: i,
                        barRods: [
                          BarChartRodData(
                            toY: points[i].calories.toDouble(),
                            width: barWidth,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(4),
                            ),
                            color: points[i].calories > safeGoal
                                ? p.error
                                : p.brand,
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMacroSummary(
    BuildContext context,
    AppPalette p,
    AppLocalizations l10n,
  ) {
    final totalG = summary.avgProtein + summary.avgCarbs + summary.avgFat;
    final pFlex =
        totalG <= 0 ? 1 : math.max(1, (summary.avgProtein * 10).round());
    final cFlex =
        totalG <= 0 ? 1 : math.max(1, (summary.avgCarbs * 10).round());
    final fFlex = totalG <= 0 ? 1 : math.max(1, (summary.avgFat * 10).round());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.chartMacrosBreakdown,
          style: TextStyle(
            color: p.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: SizedBox(
            height: 10,
            child: Row(
              children: [
                Expanded(flex: pFlex, child: ColoredBox(color: p.protein)),
                Expanded(flex: cFlex, child: ColoredBox(color: p.carbs)),
                Expanded(flex: fFlex, child: ColoredBox(color: p.fat)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 14,
          runSpacing: 6,
          children: [
            _MacroLegend(
              color: p.protein,
              label: l10n.protein,
              grams: L10nHelpers.formatDecimal(context, summary.avgProtein),
            ),
            _MacroLegend(
              color: p.carbs,
              label: l10n.carbs,
              grams: L10nHelpers.formatDecimal(context, summary.avgCarbs),
            ),
            _MacroLegend(
              color: p.fat,
              label: l10n.fat,
              grams: L10nHelpers.formatDecimal(context, summary.avgFat),
            ),
          ],
        ),
      ],
    );
  }
}

class _MacroLegend extends StatelessWidget {
  const _MacroLegend({
    required this.color,
    required this.label,
    required this.grams,
  });

  final Color color;
  final String label;
  final String grams;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          '$label $grams g',
          style: TextStyle(color: p.textSecondary, fontSize: 12),
        ),
      ],
    );
  }
}
