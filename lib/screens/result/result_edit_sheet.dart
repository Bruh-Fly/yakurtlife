import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/l10n.dart';
import '../../models/food_result.dart';
import '../../theme/app_theme.dart';

Future<FoodResult?> showResultEditSheet(
  BuildContext context, {
  required FoodResult current,
}) async {
  final l10n = context.l10n;
  final name = TextEditingController(text: current.name);
  final serving = TextEditingController(text: current.serving);
  final calories = TextEditingController(text: '${current.calories}');
  final protein =
      TextEditingController(text: current.protein.toStringAsFixed(1));
  final carbs = TextEditingController(text: current.carbs.toStringAsFixed(1));
  final fat = TextEditingController(text: current.fat.toStringAsFixed(1));
  final p = context.palette;
  String? validationError;

  try {
    return await showModalBottomSheet<FoodResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: p.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            22,
            14,
            22,
            MediaQuery.viewInsetsOf(sheetContext).bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 35,
                  height: 4,
                  decoration: BoxDecoration(
                    color: p.outline,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                l10n.editEstimateTitle,
                style: Theme.of(sheetContext).textTheme.titleLarge,
              ),
              const SizedBox(height: 15),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _field(name, l10n.foodNameLabel),
                      _field(serving, l10n.servingLabel),
                      Row(
                        children: [
                          Expanded(
                            child: _field(
                              calories,
                              l10n.calories,
                              numeric: true,
                              integerOnly: true,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _field(
                              protein,
                              '${l10n.protein} (g)',
                              numeric: true,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: _field(
                              carbs,
                              '${l10n.carbs} (g)',
                              numeric: true,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _field(
                              fat,
                              '${l10n.fat} (g)',
                              numeric: true,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (validationError != null) ...[
                const SizedBox(height: 6),
                Text(
                  validationError!,
                  style: TextStyle(color: p.error, fontSize: 12),
                ),
              ],
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    final c = int.tryParse(calories.text.trim());
                    final pr = double.tryParse(
                      protein.text.trim().replaceAll(',', '.'),
                    );
                    final cb = double.tryParse(
                      carbs.text.trim().replaceAll(',', '.'),
                    );
                    final ft = double.tryParse(
                      fat.text.trim().replaceAll(',', '.'),
                    );
                    if (name.text.trim().isEmpty ||
                        serving.text.trim().isEmpty ||
                        c == null ||
                        pr == null ||
                        cb == null ||
                        ft == null ||
                        c < 0 ||
                        pr < 0 ||
                        cb < 0 ||
                        ft < 0) {
                      setSheetState(() {
                        validationError = l10n.editValidationError;
                      });
                      return;
                    }
                    Navigator.pop(
                      sheetContext,
                      current.copyWith(
                        name: name.text.trim(),
                        serving: serving.text.trim(),
                        calories: c,
                        protein: pr,
                        carbs: cb,
                        fat: ft,
                      ),
                    );
                  },
                  child: Text(l10n.apply),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  } finally {
    name.dispose();
    serving.dispose();
    calories.dispose();
    protein.dispose();
    carbs.dispose();
    fat.dispose();
  }
}

Widget _field(
  TextEditingController controller,
  String label, {
  bool numeric = false,
  bool integerOnly = false,
}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        keyboardType: numeric
            ? TextInputType.numberWithOptions(decimal: !integerOnly)
            : TextInputType.text,
        inputFormatters: numeric
            ? [
                FilteringTextInputFormatter.allow(
                  integerOnly ? RegExp(r'^\d*') : RegExp(r'^\d*[.,]?\d*'),
                ),
              ]
            : null,
        decoration: InputDecoration(labelText: label),
      ),
    );
