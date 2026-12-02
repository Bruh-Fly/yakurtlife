import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../services/analytics_service.dart';
import '../../theme/app_theme.dart';

class WeightTrendChartCard extends StatelessWidget {
  const WeightTrendChartCard({
    super.key,
    required this.points,
    this.targetWeightKg,
  });

  final List<WeightChartPoint> points;
  final double? targetWeightKg;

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
              Icon(Icons.show_chart_rounded, color: p.brand, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.chartWeightTrendTitle,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (targetWeightKg != null && targetWeightKg! > 0)
                Text(
                  l10n.chartTargetWeightLabel(
                    L10nHelpers.formatDecimal(context, targetWeightKg!),
                  ),
                  style: TextStyle(
                    color: p.success,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (points.length < 2)
            _buildEmptyState(context, p, l10n)
          else
            _buildChart(context, p, l10n),
        ],
      ),
    );
  }

  Widget _buildEmptyState(
    BuildContext context,
    AppPalette p,
    AppLocalizations l10n,
  ) =>
      Semantics(
        label: '${l10n.chartWeightEmptyTitle}. ${l10n.chartWeightEmptyBody}',
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              Icon(
                Icons.monitor_weight_outlined,
                color: p.textSecondary,
                size: 30,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.chartWeightEmptyTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: p.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.chartWeightEmptyBody,
                textAlign: TextAlign.center,
                style: TextStyle(color: p.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ),
      );

  Widget _buildChart(
    BuildContext context,
    AppPalette p,
    AppLocalizations l10n,
  ) {
    final weights = points.map((e) => e.weightKg).toList();
    if (targetWeightKg != null && targetWeightKg! > 0) {
      weights.add(targetWeightKg!);
    }
    final minVal = weights.reduce(math.min);
    final maxVal = weights.reduce(math.max);
    final pad = math.max(1.0, (maxVal - minVal) * 0.2);
    final minY = (minVal - pad).floorToDouble();
    final maxY = (maxVal + pad).ceilToDouble();
    final latestText = L10nHelpers.formatDecimal(context, points.last.weightKg);

    final spots = [
      for (var i = 0; i < points.length; i++)
        FlSpot(i.toDouble(), points[i].weightKg),
    ];

    final step = points.length <= 4 ? 1 : (points.length / 4).ceil();

    return Semantics(
      label: l10n.chartWeightSemantics(points.length, latestText),
      child: ExcludeSemantics(
        child: SizedBox(
          height: 190,
          child: LineChart(
            LineChartData(
              minY: minY,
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
                  if (targetWeightKg != null && targetWeightKg! > 0)
                    HorizontalLine(
                      y: targetWeightKg!,
                      color: p.success,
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
                    reservedSize: 42,
                    getTitlesWidget: (value, _) => Padding(
                      padding: const EdgeInsetsDirectional.only(end: 6),
                      child: Text(
                        L10nHelpers.formatDecimal(context, value),
                        style: TextStyle(color: p.textSecondary, fontSize: 10),
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 26,
                    interval: step.toDouble(),
                    getTitlesWidget: (value, _) {
                      final idx = value.round();
                      if (idx < 0 || idx >= points.length) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          L10nHelpers.formatDayMonth(context, points[idx].date),
                          style:
                              TextStyle(color: p.textSecondary, fontSize: 10),
                        ),
                      );
                    },
                  ),
                ),
              ),
              lineTouchData: LineTouchData(
                touchTooltipData: LineTouchTooltipData(
                  getTooltipColor: (_) => p.surfaceRaised,
                  getTooltipItems: (touchedSpots) => touchedSpots.map((spot) {
                    final idx = spot.x.round().clamp(0, points.length - 1);
                    final pt = points[idx];
                    return LineTooltipItem(
                      '${L10nHelpers.formatDayMonth(context, pt.date)}\n${L10nHelpers.formatDecimal(context, pt.weightKg)} kg',
                      TextStyle(
                        color: p.textPrimary,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  }).toList(),
                ),
              ),
              lineBarsData: [
                LineChartBarData(
                  spots: spots,
                  isCurved: true,
                  preventCurveOverShooting: true,
                  color: p.brand,
                  barWidth: 3,
                  dotData: FlDotData(
                    show: points.length <= 20,
                    getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(
                      radius: 3.5,
                      color: p.brand,
                      strokeWidth: 1.5,
                      strokeColor: p.surface,
                    ),
                  ),
                  belowBarData: BarAreaData(
                    show: true,
                    color: p.brand.withValues(alpha: 0.14),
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
