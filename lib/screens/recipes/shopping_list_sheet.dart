import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/lifestyle_provider.dart';
import '../../services/app_text.dart';
import '../../theme/app_theme.dart';

void showShoppingListSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.palette.surface,
    builder: (sheet) => SafeArea(
      child: FractionallySizedBox(
        heightFactor: .78,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 10),
          child: Consumer<LifestyleProvider>(
            builder: (context, state, _) => _ShoppingListBody(state: state),
          ),
        ),
      ),
    ),
  );
}

class _ShoppingListBody extends StatelessWidget {
  const _ShoppingListBody({required this.state});

  final LifestyleProvider state;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final checkedCount = state.checkedShoppingItems.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                context.tr('Grocery list', 'Danh sách mua sắm'),
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            TextButton(
              onPressed:
                  state.shoppingList.isEmpty ? null : state.clearShoppingList,
              child: Text(context.tr('Clear all', 'Xóa tất cả')),
            ),
          ],
        ),
        if (state.shoppingList.isEmpty)
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.shopping_basket_outlined,
                    size: 42,
                    color: p.textSecondary,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.tr(
                      'Add ingredients from a recipe to see them here.',
                      'Thêm nguyên liệu từ công thức để xem chúng ở đây.',
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          )
        else ...[
          Text(
            context.tr(
              '$checkedCount of ${state.shoppingList.length} items checked',
              'Đã chọn $checkedCount/${state.shoppingList.length} món',
            ),
            style: TextStyle(color: p.textSecondary),
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: state.shoppingList.isEmpty
                ? 0
                : checkedCount / state.shoppingList.length,
            color: p.brand,
            backgroundColor: p.surfaceRaised,
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: state.shoppingList.length,
              itemBuilder: (context, index) {
                final item = state.shoppingList[index];
                final checked = state.checkedShoppingItems.contains(item);
                return Dismissible(
                  key: ValueKey(item),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) => state.removeShoppingItem(item),
                  background: Container(
                    alignment: AlignmentDirectional.centerEnd,
                    padding: const EdgeInsetsDirectional.only(end: 20),
                    color: p.error,
                    child: Icon(Icons.delete_outline, color: p.onBrand),
                  ),
                  child: CheckboxListTile(
                    value: checked,
                    onChanged: (value) =>
                        state.toggleShoppingItem(item, value ?? false),
                    title: Text(
                      item,
                      style: TextStyle(
                        decoration: checked ? TextDecoration.lineThrough : null,
                        color: checked ? p.textSecondary : p.textPrimary,
                      ),
                    ),
                    secondary: IconButton(
                      icon: const Icon(Icons.close_rounded),
                      tooltip: context.tr('Remove item', 'Xóa món'),
                      onPressed: () => state.removeShoppingItem(item),
                    ),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed:
                  checkedCount == 0 ? null : state.removeCheckedShoppingItems,
              icon: const Icon(Icons.done_all_rounded),
              label: Text(
                context.tr(
                  'Finish shopping · remove checked',
                  'Hoàn tất mua sắm · xóa món đã chọn',
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
