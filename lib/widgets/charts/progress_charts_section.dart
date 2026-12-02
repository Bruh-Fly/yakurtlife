import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/l10n.dart';
import '../../providers/app_provider.dart';
import '../../providers/lifestyle_provider.dart';
import '../../services/analytics_service.dart';
import '../../services/app_database.dart';
import 'nutrition_trend_chart.dart';
import 'weight_trend_chart.dart';

class ProgressChartsSection extends StatefulWidget {
  const ProgressChartsSection({super.key});

  @override
  State<ProgressChartsSection> createState() => _ProgressChartsSectionState();
}

class _ProgressChartsSectionState extends State<ProgressChartsSection> {
  static const _analytics = AnalyticsService();

  int _selectedDays = 7;
  ProgressChartSnapshot? _snapshot;
  int _lastMealsRev = -1;
  int _lastWeightsCount = -1;
  String _lastAccountUid = '';
  bool _loading = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final app = context.watch<AppProvider>();
    final life = context.watch<LifestyleProvider>();
    if (_lastMealsRev != app.mealsRevision ||
        _lastWeightsCount != life.weightEntries.length ||
        _lastAccountUid != app.accountUid) {
      _lastMealsRev = app.mealsRevision;
      _lastWeightsCount = life.weightEntries.length;
      _lastAccountUid = app.accountUid;
      unawaited(_reload(app, life));
    }
  }

  Future<void> _reload(AppProvider app, LifestyleProvider life) async {
    final db = context.read<AppDatabase?>();
    if (mounted && _snapshot == null) {
      setState(() => _loading = true);
    }
    final next = await _analytics.loadSnapshot(
      db: db,
      accountUid: app.accountUid,
      fallbackMeals: app.allMeals,
      fallbackWeights: life.weightEntries,
    );
    if (!mounted) {
      return;
    }
    setState(() {
      _snapshot = next;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final app = context.watch<AppProvider>();
    final life = context.watch<LifestyleProvider>();
    final snap = _snapshot;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.chartsProgressTitle,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        if (_loading && snap == null)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (snap != null) ...[
          NutritionTrendChartCard(
            summary: _selectedDays == 7 ? snap.nutrition7d : snap.nutrition30d,
            calorieGoal: app.calorieGoal,
            selectedDays: _selectedDays,
            onRangeChanged: (days) => setState(() => _selectedDays = days),
          ),
          const SizedBox(height: 14),
          WeightTrendChartCard(
            points: snap.weightPoints,
            targetWeightKg: life.goalWeightKg,
          ),
        ],
      ],
    );
  }
}
