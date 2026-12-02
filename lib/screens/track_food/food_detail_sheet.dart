import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../models/food_result.dart';
import '../../services/open_food_facts_service.dart';
import '../../theme/app_theme.dart';
import 'track_food_widgets.dart';

enum _NutritionUnitMode { per100g, perServing }

Future<FoodResult?> showFoodDetailSheet(
  BuildContext context, {
  required OpenFoodProduct food,
}) {
  return showModalBottomSheet<FoodResult>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.palette.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => _FoodDetailSheet(food: food),
  );
}

class _FoodDetailSheet extends StatefulWidget {
  const _FoodDetailSheet({required this.food});

  final OpenFoodProduct food;

  @override
  State<_FoodDetailSheet> createState() => _FoodDetailSheetState();
}

class _FoodDetailSheetState extends State<_FoodDetailSheet> {
  late _NutritionUnitMode _mode = widget.food.hasPer100g
      ? _NutritionUnitMode.per100g
      : _NutritionUnitMode.perServing;
  late final TextEditingController _amount = TextEditingController(
    text: _mode == _NutritionUnitMode.per100g ? '100' : '1',
  );
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _switchMode(_NutritionUnitMode next) {
    if (_mode == next) {
      return;
    }
    setState(() {
      _mode = next;
      _error = null;
      _amount.text = next == _NutritionUnitMode.per100g ? '100' : '1';
    });
  }

  String _macroText(BuildContext context, double? value) {
    if (value == null) {
      return context.l10n.nutritionMissingValue;
    }
    return '${L10nHelpers.formatDecimal(context, value)} g';
  }

  void _submit() {
    final l10n = context.l10n;
    final parsed = double.tryParse(_amount.text.trim().replaceAll(',', '.'));
    if (_mode == _NutritionUnitMode.per100g) {
      if (parsed == null || parsed <= 0 || parsed > 3000) {
        setState(() => _error = l10n.servingRangeError);
        return;
      }
      Navigator.pop(context, widget.food.toFoodResult(parsed));
    } else {
      if (parsed == null || parsed <= 0 || parsed > 50) {
        setState(() => _error = l10n.servingRangeError);
        return;
      }
      Navigator.pop(context, widget.food.toServingFoodResult(parsed));
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final food = widget.food;
    final is100g = _mode == _NutritionUnitMode.per100g;
    final baseKcal = is100g ? food.effectiveKcalPer100g : food.kcalPerServing;
    final baseP = is100g ? food.proteinPer100g : food.proteinPerServing;
    final baseC = is100g ? food.carbsPer100g : food.carbsPerServing;
    final baseF = is100g ? food.fatPer100g : food.fatPerServing;
    final servingLabel = food.servingSizeLabel ?? food.serving;

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          22,
          20,
          22,
          MediaQuery.viewInsetsOf(context).bottom + 22,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${foodEmoji(food.name)}  ${food.name}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            if (food.hasPer100g && food.hasPerServing) ...[
              SizedBox(
                width: double.infinity,
                child: SegmentedButton<_NutritionUnitMode>(
                  segments: [
                    ButtonSegment(
                      value: _NutritionUnitMode.per100g,
                      label: Text(l10n.nutritionUnitPer100g),
                    ),
                    ButtonSegment(
                      value: _NutritionUnitMode.perServing,
                      label: Text(l10n.nutritionUnitPerServing),
                    ),
                  ],
                  selected: {_mode},
                  onSelectionChanged: (set) => _switchMode(set.first),
                ),
              ),
              const SizedBox(height: 12),
            ],
            Text(
              is100g
                  ? l10n.nutritionPer100g
                  : l10n.nutritionPerServing(servingLabel),
              style: TextStyle(
                color: p.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: p.surfaceRaised,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Wrap(
                spacing: 12,
                runSpacing: 6,
                children: [
                  Text(
                    baseKcal != null
                        ? '${L10nHelpers.formatInt(context, baseKcal)} ${l10n.kcal}'
                        : l10n.nutritionMissingValue,
                    style: TextStyle(
                      color: p.brand,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text('P: ${_macroText(context, baseP)}'),
                  Text('C: ${_macroText(context, baseC)}'),
                  Text('F: ${_macroText(context, baseF)}'),
                ],
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _amount,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              onChanged: (_) {
                if (_error != null) {
                  setState(() => _error = null);
                }
              },
              decoration: InputDecoration(
                labelText: is100g ? l10n.servingLabel : l10n.servingsCountLabel,
                suffixText: is100g ? 'g' : null,
                errorText: _error,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                child: Text(l10n.addToDiary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
