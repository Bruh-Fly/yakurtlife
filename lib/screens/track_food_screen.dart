import 'dart:async';

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/food_result.dart';
import '../providers/app_provider.dart';
import '../providers/language_provider.dart';
import '../services/open_food_facts_service.dart';
import '../services/voice_search_service.dart';
import '../theme/app_theme.dart';
import '../widgets/guest_sign_in_dialog.dart';
import 'camera_screen.dart';
import 'track_food/barcode_scanner_screen.dart';
import 'track_food/food_detail_sheet.dart';
import 'track_food/manual_food_sheet.dart';
import 'track_food/track_food_widgets.dart';

export 'track_food/track_food_widgets.dart' show foodEmoji;

class TrackFoodScreen extends StatefulWidget {
  const TrackFoodScreen({super.key, required this.mealType});

  final String mealType;

  @override
  State<TrackFoodScreen> createState() => _TrackFoodScreenState();
}

class _TrackFoodScreenState extends State<TrackFoodScreen> {
  final _search = TextEditingController();
  final _searchFocus = FocusNode();
  final _voiceService = VoiceSearchService();

  Timer? _debounce;
  List<OpenFoodProduct> _foods = [];
  bool _loading = false;
  bool _listening = false;
  bool _voiceSupported = false;
  bool _voiceChecked = false;
  String? _error;
  String? _manualFallbackName;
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
    WidgetsBinding.instance.addPostFrameCallback((_) => _initVoiceSupport());
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _voiceService.dispose();
    _search.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  Future<void> _initVoiceSupport() async {
    if (!mounted) {
      return;
    }
    final lang = context.read<LanguageProvider>().code;
    final availability = await _voiceService.checkAvailability(lang);
    if (!mounted) {
      return;
    }
    setState(() {
      _voiceSupported = availability.supported;
      _voiceChecked = true;
    });
  }

  Future<void> _searchOnline(String query) async {
    _debounce?.cancel();
    final generation = ++_searchGeneration;
    if (query.trim().isEmpty) {
      setState(() {
        _foods = OpenFoodFactsService.sampleFoods;
        _loading = false;
        _error = null;
        _manualFallbackName = null;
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
        _manualFallbackName = null;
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

  Future<void> _scanBarcode() async {
    final code = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(builder: (_) => const BarcodeScannerScreen()),
    );
    if (code == null || code.trim().isEmpty || !mounted) {
      return;
    }
    await _lookupBarcode(code.trim());
  }

  Future<void> _lookupBarcode(String code) async {
    final offService = context.read<OpenFoodFactsService>();
    final languageCode = context.read<LanguageProvider>().code;
    final l10n = context.l10n;
    setState(() {
      _loading = true;
      _error = null;
      _manualFallbackName = null;
    });
    try {
      final outcome = await offService.lookupBarcodeDetailed(
        code,
        languageCode: languageCode,
      );
      if (!mounted) {
        return;
      }
      if (outcome.status == BarcodeLookupStatus.found &&
          outcome.product != null) {
        setState(() {
          _foods = [outcome.product!];
          _loading = false;
        });
        await _openFoodDetail(outcome.product!);
        return;
      }
      if (outcome.status == BarcodeLookupStatus.missingNutrition) {
        final name = outcome.product?.name ?? '';
        setState(() {
          _foods = [];
          _loading = false;
          _error = l10n.barcodeMissingNutrition;
          _manualFallbackName = name == 'Food product' ? '' : name;
        });
        return;
      }
      setState(() {
        _foods = [];
        _loading = false;
        _error = l10n.barcodeNotFoundManualHint(code);
        _manualFallbackName = '';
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

  Future<void> _toggleVoiceSearch() async {
    final l10n = context.l10n;
    if (_listening) {
      await _voiceService.stop();
      if (mounted) {
        setState(() => _listening = false);
      }
      return;
    }
    final lang = context.read<LanguageProvider>().code;
    setState(() => _listening = true);
    final startError = await _voiceService.startListening(
      languageCode: lang,
      onRecognized: (text) {
        if (!mounted) {
          return;
        }
        _search.text = text;
        _search.selection = TextSelection.collapsed(offset: text.length);
        _searchOnline(text);
      },
      onDone: () {
        if (mounted && _listening) {
          setState(() => _listening = false);
        }
      },
      onError: (kind) {
        if (!mounted) {
          return;
        }
        setState(() => _listening = false);
        _showVoiceError(l10n, kind);
      },
    );
    if (startError != null && mounted) {
      setState(() {
        _listening = false;
        if (startError == VoiceErrorKind.unavailable) {
          _voiceSupported = false;
        }
      });
      _showVoiceError(l10n, startError);
    }
  }

  void _showVoiceError(AppLocalizations l10n, VoiceErrorKind kind) {
    final message = switch (kind) {
      VoiceErrorKind.unavailable => l10n.voiceUnavailable,
      VoiceErrorKind.permissionDenied => l10n.voiceMicDenied,
      VoiceErrorKind.permissionPermanentlyDenied =>
        l10n.voiceMicPermanentlyDenied,
      VoiceErrorKind.timeout => l10n.voiceTimeout,
      VoiceErrorKind.generic => l10n.voiceError,
    };
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        action: kind == VoiceErrorKind.permissionPermanentlyDenied
            ? SnackBarAction(
                label: l10n.openSettingsAction,
                onPressed: openAppSettings,
              )
            : null,
      ),
    );
  }

  Future<void> _openFoodDetail(OpenFoodProduct food) async {
    final result = await showFoodDetailSheet(context, food: food);
    if (result != null && mounted) {
      await _logResult(result);
    }
  }

  Future<void> _openManualFallback() async {
    final result = await showManualFoodSheet(
      context,
      initialName: _manualFallbackName ?? '',
      hintMessage: _error,
    );
    if (result != null && mounted) {
      await _logResult(result);
    }
  }

  Future<void> _logResult(FoodResult result) async {
    final l10n = context.l10n;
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
            tooltip: l10n.enterFoodManually,
            onPressed: _openManualFallback,
            icon: const Icon(Icons.edit_note_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          TrackFoodToolsRow(
            voiceSupported: _voiceSupported,
            listening: _listening,
            onSearchTap: () =>
                FocusScope.of(context).requestFocus(_searchFocus),
            onCameraTap: () {
              if (context.read<AppProvider>().isGuestMode) {
                showGuestSignInDialog(
                  context,
                  featureName: l10n.guestFeatureAiScan,
                );
                return;
              }
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => CameraScreen(mealType: _mealType),
                ),
              );
            },
            onBarcodeTap: _scanBarcode,
            onVoiceTap: _toggleVoiceSearch,
          ),
          TrackFoodSearchHeader(
            controller: _search,
            focusNode: _searchFocus,
            listening: _listening,
            showVoiceUnavailable: _voiceChecked && !_voiceSupported,
            loading: _loading,
            error: _error,
            showManualFallback: _manualFallbackName != null,
            onChanged: _searchOnline,
            onClear: () {
              _search.clear();
              _searchOnline('');
            },
            onBarcode: _scanBarcode,
            onManualFallback: _openManualFallback,
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 100),
              itemCount: _foods.length,
              separatorBuilder: (_, __) => Divider(color: p.outline),
              itemBuilder: (_, i) => TrackFoodListTile(
                food: _foods[i],
                onTap: () => _openFoodDetail(_foods[i]),
              ),
            ),
          ),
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
}
