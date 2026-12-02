import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../providers/app_provider.dart';
import '../providers/language_provider.dart';
import '../services/open_food_facts_service.dart';
import '../theme/app_theme.dart';
import 'camera_screen.dart';

class TrackFoodScreen extends StatefulWidget {
  const TrackFoodScreen({super.key, required this.mealType});

  final String mealType;

  @override
  State<TrackFoodScreen> createState() => _TrackFoodScreenState();
}

class _TrackFoodScreenState extends State<TrackFoodScreen> {
  final _search = TextEditingController();
  final _searchFocus = FocusNode();
  Timer? _debounce;
  List<OpenFoodProduct> _foods = [];
  bool _loading = false;
  String? _error;
  int _added = 0;
  int _searchGeneration = 0;
  late String _mealType =
      const ['breakfast', 'lunch', 'dinner', 'snack'].contains(widget.mealType)
          ? widget.mealType
          : 'snack';

  @override
  void initState() {
    super.initState();
    _foods = OpenFoodFactsService.sampleFoods;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  Future<void> _searchOnline(String query) async {
    _debounce?.cancel();
    final generation = ++_searchGeneration;
    if (query.trim().isEmpty) {
      setState(() {
        _foods = OpenFoodFactsService.sampleFoods;
        _loading = false;
        _error = null;
      });
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 450), () async {
      if (!mounted || generation != _searchGeneration) {
        return;
      }
      final languageCode = context.read<LanguageProvider>().code;
      final offService = context.read<OpenFoodFactsService>();
      final l10n = context.l10n;
      setState(() {
        _loading = true;
        _error = null;
      });
      try {
        final results = await offService.search(
          query,
          languageCode: languageCode,
        );
        if (!mounted || generation != _searchGeneration) {
          return;
        }
        setState(() {
          _foods = results;
          _loading = false;
          if (results.isEmpty) {
            _error = l10n.noFoodFound;
          }
        });
      } catch (error) {
        if (mounted && generation == _searchGeneration) {
          setState(() {
            _loading = false;
            _foods = [];
            _error = L10nHelpers.apiError(l10n, error);
          });
        }
      }
    });
  }

  Future<void> _barcode() async {
    final controller = TextEditingController();
    final offService = context.read<OpenFoodFactsService>();
    final languageCode = context.read<LanguageProvider>().code;
    final l10n = context.l10n;
    String? code;
    try {
      code = await showDialog<String>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.barcodeLookupTitle),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l10n.barcodeInputLabel),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, controller.text.trim()),
              child: Text(l10n.lookupAction),
            ),
          ],
        ),
      );
    } finally {
      controller.dispose();
    }
    if (code == null || code.isEmpty || !mounted) {
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final food = await offService.lookupBarcode(
        code,
        languageCode: languageCode,
      );
      if (!mounted) {
        return;
      }
      if (food == null) {
        setState(() {
          _loading = false;
          _error = l10n.barcodeNotFound;
        });
        return;
      }
      setState(() {
        _foods = [food];
        _loading = false;
      });
    } catch (error) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = L10nHelpers.apiError(l10n, error);
        });
      }
    }
  }

  Future<void> _details(OpenFoodProduct food) async {
    final l10n = context.l10n;
    final amount = TextEditingController(text: '100');
    String? amountError;
    double? grams;
    try {
      grams = await showModalBottomSheet<double>(
        context: context,
        isScrollControlled: true,
        backgroundColor: context.palette.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (ctx) {
          final p = ctx.palette;
          return StatefulBuilder(
            builder: (ctx, setSheetState) => Padding(
              padding: EdgeInsets.fromLTRB(
                22,
                20,
                22,
                MediaQuery.viewInsetsOf(ctx).bottom + 22,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${foodEmoji(food.name)}  ${food.name}',
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.nutritionPer100g,
                    style: TextStyle(color: p.textSecondary),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    '${L10nHelpers.formatInt(ctx, food.kcal)} ${l10n.kcal}  ·  P ${L10nHelpers.formatDecimal(ctx, food.protein)} g  ·  C ${L10nHelpers.formatDecimal(ctx, food.carbs)} g  ·  F ${L10nHelpers.formatDecimal(ctx, food.fat)} g',
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: amount,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) {
                      if (amountError != null) {
                        setSheetState(() => amountError = null);
                      }
                    },
                    decoration: InputDecoration(
                      labelText: l10n.servingLabel,
                      suffixText: 'g',
                      errorText: amountError,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        final v = double.tryParse(
                          amount.text.replaceAll(',', '.'),
                        );
                        if (v != null && v > 0 && v <= 3000) {
                          Navigator.pop(ctx, v);
                        } else {
                          setSheetState(() {
                            amountError = l10n.servingRangeError;
                          });
                        }
                      },
                      child: Text(l10n.addToDiary),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    } finally {
      amount.dispose();
    }
    if (grams == null || !mounted) {
      return;
    }
    final result = food.toFoodResult(grams);
    await context.read<AppProvider>().logManualMeal(
          name: result.name,
          calories: result.calories,
          protein: result.protein,
          carbs: result.carbs,
          fat: result.fat,
          serving: result.serving,
          mealType: _mealType,
        );
    if (!mounted) {
      return;
    }
    setState(() => _added++);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          l10n.addedToMealToast(
            result.name,
            L10nHelpers.mealType(l10n, _mealType),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(
        title: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: _mealType,
            items: [
              DropdownMenuItem(value: 'breakfast', child: Text(l10n.breakfast)),
              DropdownMenuItem(value: 'lunch', child: Text(l10n.lunch)),
              DropdownMenuItem(value: 'dinner', child: Text(l10n.dinner)),
              DropdownMenuItem(value: 'snack', child: Text(l10n.snacks)),
            ],
            onChanged: (v) {
              if (v != null) {
                setState(() => _mealType = v);
              }
            },
          ),
        ),
        actions: [
          IconButton(
            tooltip: l10n.reset,
            onPressed: () => setState(() => _mealType = widget.mealType),
            icon: const Icon(Icons.restaurant_menu),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildToolsRow(context),
          _buildSearchBar(context),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _search.text.isEmpty
                        ? l10n.foodsHeading
                        : l10n.onlineResults,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                TextButton(onPressed: _barcode, child: Text(l10n.barcode)),
              ],
            ),
          ),
          if (_loading) const LinearProgressIndicator(minHeight: 2),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.all(18),
              child: Text(_error!, style: TextStyle(color: p.textSecondary)),
            ),
          Expanded(child: _buildFoodList(p)),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text(_added == 0 ? l10n.done : l10n.doneCount(_added)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildToolsRow(BuildContext context) {
    final l10n = context.l10n;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          _tool(
            '🔎',
            l10n.search,
            true,
            () => FocusScope.of(context).requestFocus(_searchFocus),
          ),
          _tool('📷', l10n.camera, false, () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => CameraScreen(mealType: _mealType),
              ),
            );
          }),
          _tool('▥', l10n.barcode, false, _barcode),
          _tool('🎙️', l10n.voiceText, false, () {
            FocusScope.of(context).requestFocus(_searchFocus);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.voiceInputTip)),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: TextField(
          controller: _search,
          focusNode: _searchFocus,
          onChanged: _searchOnline,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search),
            hintText: context.l10n.searchFoodOnline,
            suffixIcon: IconButton(
              tooltip: context.l10n.clearAll,
              onPressed: () {
                _search.clear();
                _searchOnline('');
                setState(() {});
              },
              icon: const Icon(Icons.close),
            ),
          ),
        ),
      );

  Widget _buildFoodList(AppPalette p) => ListView.separated(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 100),
        itemCount: _foods.length,
        separatorBuilder: (_, __) => Divider(color: p.outline),
        itemBuilder: (ctx, i) {
          final f = _foods[i];
          final l10n = ctx.l10n;
          return ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Text(
              foodEmoji(f.name),
              style: const TextStyle(fontSize: 28),
            ),
            title: Text(f.name, maxLines: 2, overflow: TextOverflow.ellipsis),
            subtitle: Text(
              '100 g · ${L10nHelpers.formatInt(ctx, f.kcal)} ${l10n.kcal} · P ${f.protein.round()} g · C ${f.carbs.round()} g · F ${f.fat.round()} g',
              style: TextStyle(color: p.textSecondary, fontSize: 12),
            ),
            trailing: IconButton(
              tooltip: l10n.addToDiary,
              onPressed: () => _details(f),
              icon: Icon(
                Icons.add_circle_outline,
                color: p.brand,
                size: 27,
              ),
            ),
            onTap: () => _details(f),
          );
        },
      );

  Widget _tool(String emoji, String title, bool selected, VoidCallback onTap) {
    final p = context.palette;
    return Semantics(
      button: true,
      selected: selected,
      label: title,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minWidth: 88, minHeight: 76),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          margin: const EdgeInsetsDirectional.only(end: 10),
          decoration: BoxDecoration(
            color: selected ? p.brandSoft : p.surface,
            border: Border.all(
              color: selected ? p.brand : p.outline,
              width: selected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 26)),
              const SizedBox(height: 5),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  color: selected ? p.brand : p.textSecondary,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String foodEmoji(String name) {
  final n = name.toLowerCase();
  if (n.contains('rice')) return '🍚';
  if (n.contains('chicken')) return '🐥';
  if (n.contains('banana')) return '🍌';
  if (n.contains('egg')) return '🥚';
  if (n.contains('oil')) return '🫒';
  if (n.contains('broccoli')) return '🥦';
  if (n.contains('avocado')) return '🥑';
  if (n.contains('strawber')) return '🍓';
  if (n.contains('apple')) return '🍎';
  if (n.contains('fish') || n.contains('salmon')) return '🐟';
  if (n.contains('bread')) return '🍞';
  if (n.contains('coffee')) return '☕';
  return '🍽️';
}
