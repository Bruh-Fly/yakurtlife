import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/food_result.dart';
import '../providers/app_provider.dart';
import '../services/api_client.dart';
import '../services/share_card_service.dart';
import '../theme/app_theme.dart';
import 'result/result_edit_sheet.dart';
import 'result/result_widgets.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({
    super.key,
    required this.result,
    required this.imageFile,
    this.mealType,
  });

  final FoodResult result;
  final File imageFile;
  final String? mealType;

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with SingleTickerProviderStateMixin {
  late FoodResult _result = widget.result;
  late final AnimationController _countController;
  late Animation<int> _calorieCount;
  bool _saving = false;
  bool _sharing = false;
  bool _saved = false;
  bool _feedbackSaving = false;
  bool _feedbackSubmitted = false;
  late String _mealType = widget.mealType ?? _suggestMealType();

  bool _animationStarted = false;

  @override
  void initState() {
    super.initState();
    _countController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _calorieCount = IntTween(begin: 0, end: _result.calories).animate(
      CurvedAnimation(parent: _countController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_animationStarted) {
      _animationStarted = true;
      if (MediaQuery.disableAnimationsOf(context)) {
        _countController.value = 1.0;
      } else {
        _countController.forward();
      }
    }
  }

  @override
  void dispose() {
    _countController.dispose();
    super.dispose();
  }

  static String _suggestMealType() {
    final hour = DateTime.now().hour;
    if (hour < 10) return 'breakfast';
    if (hour < 14) return 'lunch';
    if (hour < 17) return 'snack';
    return 'dinner';
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: p.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          ResultSliverAppBar(imageFile: widget.imageFile),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _result.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(fontSize: 24),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              _result.serving,
                              style: TextStyle(
                                color: p.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton.filledTonal(
                        onPressed: _saved ? null : _editResult,
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        tooltip: l10n.editResultTooltip,
                      ),
                    ],
                  ),
                  if (_result.description?.isNotEmpty == true) ...[
                    const SizedBox(height: 10),
                    Text(
                      _result.description!,
                      style: TextStyle(
                        color: p.textSecondary,
                        fontSize: 13,
                        height: 1.45,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  Text(
                    l10n.mealSectionLabel,
                    style: TextStyle(
                      color: p.textSecondary,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ResultMealTypeSelector(
                    selected: _mealType,
                    onSelect: (value) => setState(() => _mealType = value),
                  ),
                  const SizedBox(height: 23),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.nutritionInfo,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontSize: 16),
                        ),
                      ),
                      TextButton(
                        onPressed: _saved ? null : _editResult,
                        child: Text(
                          l10n.edit,
                          style: TextStyle(
                            color: p.brand,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ResultNutritionGrid(
                    result: _result,
                    calorieCount: _calorieCount,
                  ),
                  const SizedBox(height: 14),
                  _buildDisclaimer(p, l10n),
                  if (_result.analysisId != null) ...[
                    const SizedBox(height: 14),
                    ResultFeedbackCard(
                      submitted: _feedbackSubmitted,
                      saving: _feedbackSaving,
                      onFeedback: _sendFeedback,
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SliverPadding(padding: EdgeInsets.only(bottom: 110)),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(l10n),
    );
  }

  Widget _buildDisclaimer(AppPalette p, AppLocalizations l10n) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: p.brandSoft.withValues(alpha: .65),
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline, color: p.brand, size: 18),
            const SizedBox(width: 9),
            Expanded(
              child: Text(
                l10n.resultDisclaimer,
                style: TextStyle(
                  color: p.textSecondary,
                  fontSize: 11,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      );

  Widget _buildBottomBar(AppLocalizations l10n) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton.icon(
                onPressed: _sharing ? null : _shareAnalysis,
                icon: const Icon(Icons.share_rounded),
                label: Text(_sharing ? l10n.preparingShare : l10n.share),
              ),
              const SizedBox(height: 5),
              SizedBox(
                height: 54,
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _saving || _saved ? null : _logMeal,
                  icon: Icon(
                    _saved ? Icons.check_rounded : Icons.bookmark_add_outlined,
                    size: 19,
                  ),
                  label: Text(
                    _saved
                        ? l10n.savedToDiary
                        : _saving
                            ? l10n.savingEllipsis
                            : l10n.saveToDiary,
                  ),
                ),
              ),
            ],
          ),
        ),
      );

  Future<void> _shareAnalysis() async {
    final l10n = context.l10n;
    setState(() => _sharing = true);
    try {
      await ShareCardService.shareFoodAnalysis(
        context: context,
        result: _result,
        imagePath: widget.imageFile.path,
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.sharePrepareFailed)),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _sharing = false);
      }
    }
  }

  Future<void> _sendFeedback(bool accurate) async {
    final l10n = context.l10n;
    String? reason;
    if (!accurate) {
      reason = await showModalBottomSheet<String>(
        context: context,
        builder: (sheetContext) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(18),
                child: Text(
                  l10n.whatWasWrong,
                  style: Theme.of(sheetContext).textTheme.titleMedium,
                ),
              ),
              for (final item in [
                ('wrong_food', l10n.reasonWrongFood),
                ('portion', l10n.reasonPortion),
                ('nutrition', l10n.reasonNutrition),
                ('other', l10n.other),
              ])
                ListTile(
                  leading: const Icon(Icons.edit_note_rounded),
                  title: Text(item.$2),
                  onTap: () => Navigator.pop(sheetContext, item.$1),
                ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      );
      if (reason == null || !mounted) {
        return;
      }
    }

    final api = context.read<ApiClient>();
    setState(() => _feedbackSaving = true);
    try {
      await api.submitFoodAnalysisFeedback(
        analysisId: _result.analysisId!,
        accurate: accurate,
        reason: reason,
      );
      if (mounted) {
        setState(() => _feedbackSubmitted = true);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.feedbackSendFailed)),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _feedbackSaving = false);
      }
    }
  }

  Future<void> _logMeal() async {
    HapticFeedback.mediumImpact();
    final l10n = context.l10n;
    setState(() => _saving = true);
    try {
      await context.read<AppProvider>().logMeal(
            _result,
            imagePath: widget.imageFile.path,
            mealType: _mealType,
          );
      if (!mounted) {
        return;
      }
      setState(() {
        _saving = false;
        _saved = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.mealSavedToast(_result.name))),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(L10nHelpers.apiError(l10n, error))),
      );
    }
  }

  Future<void> _editResult() async {
    final edited = await showResultEditSheet(context, current: _result);
    if (edited == null || !mounted) {
      return;
    }
    setState(() {
      _result = edited;
      _calorieCount =
          IntTween(begin: _calorieCount.value, end: edited.calories).animate(
        CurvedAnimation(parent: _countController, curve: Curves.easeOutCubic),
      );
      _countController.forward(from: 0);
    });
  }
}
