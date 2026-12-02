import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/l10n.dart';
import '../../models/food_result.dart';
import '../../theme/app_theme.dart';

Future<FoodResult?> showManualFoodSheet(
  BuildContext context, {
  String initialName = '',
  String? hintMessage,
}) {
  return showModalBottomSheet<FoodResult>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.palette.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => _ManualFoodSheet(
      initialName: initialName,
      hintMessage: hintMessage,
    ),
  );
}

class _ManualFoodSheet extends StatefulWidget {
  const _ManualFoodSheet({required this.initialName, this.hintMessage});

  final String initialName;
  final String? hintMessage;

  @override
  State<_ManualFoodSheet> createState() => _ManualFoodSheetState();
}

class _ManualFoodSheetState extends State<_ManualFoodSheet> {
  late final _name = TextEditingController(text: widget.initialName);
  final _serving = TextEditingController(text: '100 g');
  final _calories = TextEditingController();
  final _protein = TextEditingController(text: '0');
  final _carbs = TextEditingController(text: '0');
  final _fat = TextEditingController(text: '0');
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _serving.dispose();
    _calories.dispose();
    _protein.dispose();
    _carbs.dispose();
    _fat.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = context.l10n;
    final name = _name.text.trim();
    final serving = _serving.text.trim();
    final cal = int.tryParse(_calories.text.trim());
    final p = double.tryParse(_protein.text.trim().replaceAll(',', '.'));
    final c = double.tryParse(_carbs.text.trim().replaceAll(',', '.'));
    final f = double.tryParse(_fat.text.trim().replaceAll(',', '.'));
    if (name.isEmpty ||
        serving.isEmpty ||
        cal == null ||
        p == null ||
        c == null ||
        f == null ||
        cal < 0 ||
        cal > 10000 ||
        p < 0 ||
        c < 0 ||
        f < 0) {
      setState(() => _error = l10n.editValidationError);
      return;
    }
    Navigator.pop(
      context,
      FoodResult(
        name: name,
        serving: serving,
        calories: cal,
        protein: p,
        carbs: c,
        fat: f,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          22,
          18,
          22,
          MediaQuery.viewInsetsOf(context).bottom + 22,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.manualFoodTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            if (widget.hintMessage != null) ...[
              const SizedBox(height: 6),
              Text(
                widget.hintMessage!,
                style: TextStyle(color: p.textSecondary, fontSize: 12),
              ),
            ],
            const SizedBox(height: 14),
            TextField(
              controller: _name,
              decoration: InputDecoration(labelText: l10n.foodNameLabel),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _serving,
              decoration: InputDecoration(labelText: l10n.servingLabel),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _calories,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: l10n.calories,
                      suffixText: l10n.kcal,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _protein,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: l10n.protein,
                      suffixText: 'g',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _carbs,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: l10n.carbs,
                      suffixText: 'g',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _fat,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: l10n.fat,
                      suffixText: 'g',
                    ),
                  ),
                ),
              ],
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(_error!, style: TextStyle(color: p.error, fontSize: 12)),
            ],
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
