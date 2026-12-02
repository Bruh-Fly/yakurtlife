import 'package:flutter/material.dart';

import '../../constants/recipe_constants.dart';
import '../../models/recipe.dart';
import '../../services/app_text.dart';
import '../../services/recipe_filter.dart';
import '../../theme/app_theme.dart';

Future<Map<String, Set<String>>?> showRecipeFilterSheet(
  BuildContext context, {
  required List<Recipe> recipes,
  required Map<String, Set<String>> initialFilters,
}) async {
  final draft = <String, Set<String>>{
    for (final entry in initialFilters.entries) entry.key: {...entry.value},
  };
  return showModalBottomSheet<Map<String, Set<String>>>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheet) => StatefulBuilder(
      builder: (sheet, setSheet) {
        final matchCount = recipes
            .where((r) => RecipeFilter.matchesSelectedFilters(r, draft))
            .length;
        return FractionallySizedBox(
          heightFactor: .9,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        sheet.tr('Filter recipes', 'Lọc công thức'),
                        style: Theme.of(sheet).textTheme.titleLarge,
                      ),
                    ),
                    TextButton(
                      onPressed: () => setSheet(draft.clear),
                      child: Text(sheet.tr('Reset', 'Đặt lại')),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                  children: [
                    Text(
                      sheet.tr(
                        'Filters match available recipe titles, categories, and ingredients.',
                        'Bộ lọc dựa trên tên món, danh mục và nguyên liệu sẵn có.',
                      ),
                      style: TextStyle(
                        color: sheet.palette.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    for (final group
                        in RecipeConstants.filterOptions.entries) ...[
                      const Divider(height: 24),
                      Text(
                        sheet.tr(
                          group.key,
                          RecipeConstants.filterGroupVietnamese(group.key),
                        ),
                        style: Theme.of(sheet)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 2,
                        children: [
                          for (final option in group.value)
                            FilterChip(
                              avatar: Icon(
                                RecipeConstants.filterIcon(option),
                                size: 18,
                                color: draft[group.key]?.contains(option) ??
                                        false
                                    ? sheet.palette.onBrand
                                    : RecipeConstants.filterIconColor(option),
                              ),
                              label: Text(
                                sheet.tr(
                                  option,
                                  RecipeConstants.recipeVietnamese(option),
                                ),
                              ),
                              selected:
                                  draft[group.key]?.contains(option) ?? false,
                              onSelected: (selected) => setSheet(() {
                                final choices = draft.putIfAbsent(
                                  group.key,
                                  () => <String>{},
                                );
                                if (selected) {
                                  choices.add(option);
                                } else {
                                  choices.remove(option);
                                }
                              }),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(sheet, draft),
                      child: Text(
                        sheet.tr(
                          'See $matchCount recipes',
                          'Xem $matchCount công thức',
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}
