import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../services/open_food_facts_service.dart';
import '../../theme/app_theme.dart';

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

class TrackFoodToolsRow extends StatelessWidget {
  const TrackFoodToolsRow({
    super.key,
    required this.voiceSupported,
    required this.listening,
    required this.onSearchTap,
    required this.onCameraTap,
    required this.onBarcodeTap,
    required this.onVoiceTap,
  });

  final bool voiceSupported;
  final bool listening;
  final VoidCallback onSearchTap;
  final VoidCallback onCameraTap;
  final VoidCallback onBarcodeTap;
  final VoidCallback onVoiceTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          _ToolTile(
            emoji: '🔎',
            title: l10n.search,
            selected: !listening,
            onTap: onSearchTap,
          ),
          _ToolTile(
            emoji: '📷',
            title: l10n.camera,
            selected: false,
            onTap: onCameraTap,
          ),
          _ToolTile(
            emoji: '▥',
            title: l10n.barcode,
            selected: false,
            onTap: onBarcodeTap,
          ),
          if (voiceSupported)
            _ToolTile(
              emoji: listening ? '🔴' : '🎙️',
              title: listening ? l10n.voiceStopAction : l10n.voiceText,
              selected: listening,
              onTap: onVoiceTap,
            ),
        ],
      ),
    );
  }
}

class _ToolTile extends StatelessWidget {
  const _ToolTile({
    required this.emoji,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  final String emoji;
  final String title;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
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

class TrackFoodListTile extends StatelessWidget {
  const TrackFoodListTile({
    super.key,
    required this.food,
    required this.onTap,
  });

  final OpenFoodProduct food;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final unit =
        food.hasPer100g ? '100 g' : (food.servingSizeLabel ?? food.serving);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Text(
        foodEmoji(food.name),
        style: const TextStyle(fontSize: 28),
      ),
      title: Text(food.name, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        '$unit · ${L10nHelpers.formatInt(context, food.kcal)} ${l10n.kcal} · P ${food.protein.round()} g · C ${food.carbs.round()} g · F ${food.fat.round()} g',
        style: TextStyle(color: p.textSecondary, fontSize: 12),
      ),
      trailing: IconButton(
        tooltip: l10n.addToDiary,
        onPressed: onTap,
        icon: Icon(Icons.add_circle_outline, color: p.brand, size: 27),
      ),
      onTap: onTap,
    );
  }
}

class TrackFoodSearchHeader extends StatelessWidget {
  const TrackFoodSearchHeader({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.listening,
    required this.showVoiceUnavailable,
    required this.loading,
    required this.error,
    required this.showManualFallback,
    required this.onChanged,
    required this.onClear,
    required this.onBarcode,
    required this.onManualFallback,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool listening;
  final bool showVoiceUnavailable;
  final bool loading;
  final String? error;
  final bool showManualFallback;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final VoidCallback onBarcode;
  final VoidCallback onManualFallback;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            onChanged: onChanged,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              hintText: listening ? l10n.voiceListening : l10n.searchFoodOnline,
              suffixIcon: IconButton(
                tooltip: l10n.clearAll,
                onPressed: onClear,
                icon: const Icon(Icons.close),
              ),
            ),
          ),
        ),
        if (showVoiceUnavailable)
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                l10n.voiceUnavailable,
                style: TextStyle(color: p.textSecondary, fontSize: 11),
              ),
            ),
          ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  controller.text.isEmpty
                      ? l10n.foodsHeading
                      : l10n.onlineResults,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              TextButton(onPressed: onBarcode, child: Text(l10n.barcode)),
            ],
          ),
        ),
        if (loading) const LinearProgressIndicator(minHeight: 2),
        if (error != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 6),
            child: Column(
              children: [
                Text(
                  error!,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: p.textSecondary),
                ),
                if (showManualFallback) ...[
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: onManualFallback,
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: Text(l10n.enterFoodManually),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}
