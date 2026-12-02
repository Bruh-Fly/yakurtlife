import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/meal_entry.dart';
import '../../providers/app_provider.dart';
import '../../services/app_text.dart';
import '../../theme/app_theme.dart';
import 'serving_info.dart';

class MealServingEditorScreen extends StatefulWidget {
  const MealServingEditorScreen({super.key, required this.meal});
  final MealEntry meal;

  @override
  State<MealServingEditorScreen> createState() =>
      _MealServingEditorScreenState();
}

class _MealServingEditorScreenState extends State<MealServingEditorScreen> {
  late final ServingInfo _original = ServingInfo.parse(widget.meal);
  late final TextEditingController _quantity = TextEditingController(
    text: ServingInfo.formatQuantity(_original.quantity),
  );
  late String _unit = _original.unit;
  bool _saving = false;

  @override
  void dispose() {
    _quantity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final quantity = _readQuantity();
    final currentGrams = _original.baseGrams;
    final nextGrams = ServingInfo.isMassUnit(_unit) ? quantity : null;
    final previewRatio = _ratio(quantity);
    final units = _original.availableUnits(widget.meal.name);

    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(title: Text(context.tr('Edit serving', 'Sửa định lượng'))),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(22),
            children: [
              Text(
                widget.meal.name,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 6),
              Text(
                context.tr(
                  'Adjust the amount. Calories and macros scale with it.',
                  'Chỉnh lượng ăn; calo và dinh dưỡng sẽ được tính lại tương ứng.',
                ),
                style: TextStyle(color: palette.textSecondary),
              ),
              const SizedBox(height: 24),
              _buildAmountRow(context, units),
              if (currentGrams != null)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    '${context.tr('Approximate weight', 'Khối lượng ước tính')}: '
                    '${(nextGrams ?? quantity * _factor(_unit)).round()} ${ServingInfo.isVolumeUnit(_unit) ? 'mL' : 'g'}',
                    style: TextStyle(color: palette.textSecondary),
                  ),
                ),
              const SizedBox(height: 22),
              _buildNutrientsPreview(context, previewRatio),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _saving || quantity <= 0 ? null : _save,
                child: _saving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(context.tr('Save changes', 'Lưu thay đổi')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAmountRow(BuildContext context, List<String> units) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: TextField(
              controller: _quantity,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: context.tr('Amount', 'Số lượng'),
                border: const OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: DropdownButtonFormField<String>(
              initialValue: _unit,
              decoration: InputDecoration(
                labelText: context.tr('Unit', 'Đơn vị'),
                border: const OutlineInputBorder(),
              ),
              items: units
                  .map(
                    (unit) => DropdownMenuItem(
                      value: unit,
                      child: Text(_translatedUnit(context, unit)),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value == null) return;
                final amount = _readQuantity();
                final base = amount * _factor(_unit);
                setState(() {
                  _unit = value;
                  _quantity.text =
                      ServingInfo.formatQuantity(base / _factor(value));
                });
              },
            ),
          ),
        ],
      );

  Widget _buildNutrientsPreview(BuildContext context, double previewRatio) =>
      Column(
        children: [
          _nutrientLine(
            context.tr('Calories', 'Calo'),
            '${(widget.meal.calories * previewRatio).round()} kcal',
          ),
          _nutrientLine(
            context.tr('Protein', 'Đạm'),
            '${(widget.meal.protein * previewRatio).toStringAsFixed(1)} g',
          ),
          _nutrientLine(
            context.tr('Carbs', 'Tinh bột'),
            '${(widget.meal.carbs * previewRatio).toStringAsFixed(1)} g',
          ),
          _nutrientLine(
            context.tr('Fat', 'Chất béo'),
            '${(widget.meal.fat * previewRatio).toStringAsFixed(1)} g',
          ),
        ],
      );

  Widget _nutrientLine(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Expanded(child: Text(label)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
      );

  double _readQuantity() =>
      double.tryParse(_quantity.text.trim().replaceAll(',', '.')) ?? 0;

  double _factor(String unit) => _original.factorFor(unit, widget.meal.name);

  double _ratio(double quantity) {
    final amount = quantity * _factor(_unit);
    final originalBase =
        _original.baseGrams ?? _original.quantity * _factor(_original.unit);
    return originalBase <= 0 ? 1 : amount / originalBase;
  }

  Future<void> _save() async {
    final quantity = _readQuantity();
    if (quantity <= 0) return;
    final ratio = _ratio(quantity);
    final base = quantity * _factor(_unit);
    final volume = ServingInfo.isVolumeUnit(_unit);
    final unitLabel = _unit == 'egg'
        ? (quantity == 1 ? 'egg' : 'eggs')
        : _unit == 'piece'
            ? (quantity == 1 ? 'piece' : 'pieces')
            : _unit;
    final serving = ServingInfo.isMassUnit(_unit) || volume
        ? '${ServingInfo.formatQuantity(quantity)} $unitLabel'
        : '${ServingInfo.formatQuantity(quantity)} $unitLabel (${base.round()} ${volume ? 'mL' : 'g'})';
    final updated = MealEntry(
      id: widget.meal.id,
      itemId: widget.meal.itemId,
      mealId: widget.meal.mealId,
      name: widget.meal.name,
      calories: (widget.meal.calories * ratio).round(),
      protein: widget.meal.protein * ratio,
      carbs: widget.meal.carbs * ratio,
      fat: widget.meal.fat * ratio,
      serving: serving,
      servingGrams: volume ? null : base,
      timestamp: widget.meal.timestamp,
      imagePath: widget.meal.imagePath,
      mealType: widget.meal.mealType,
    );
    setState(() => _saving = true);
    try {
      await context.read<AppProvider>().updateMealEntry(updated);
      if (mounted) Navigator.pop(context);
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr(
              'Could not save the serving change.',
              'Không thể lưu thay đổi định lượng. Hãy kiểm tra kết nối rồi thử lại.',
            ),
          ),
        ),
      );
    }
  }
}

String _translatedUnit(BuildContext context, String unit) => switch (unit) {
      'egg' => context.tr('Eggs', 'Quả trứng'),
      'piece' => context.tr('Pieces', 'Quả/miếng'),
      'serving' => context.tr('Serving', 'Khẩu phần'),
      'cup' => context.tr('Cup', 'Cốc'),
      'tbsp' => context.tr('Tablespoons', 'Muỗng canh'),
      'tsp' => context.tr('Teaspoons', 'Muỗng cà phê'),
      _ => unit,
    };
