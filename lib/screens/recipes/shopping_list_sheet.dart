import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/l10n.dart';
import '../../providers/lifestyle_provider.dart';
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
    final l10n = context.l10n;
    final checkedCount = state.checkedShoppingItems.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.groceryList,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            TextButton(
              onPressed:
                  state.shoppingList.isEmpty ? null : state.clearShoppingList,
              child: Text(l10n.clearAll),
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
                  Text(l10n.emptyGroceryHint, textAlign: TextAlign.center),
                ],
              ),
            ),
          )
        else ...[
          Text(
            l10n.itemsCheckedCount(checkedCount, state.shoppingList.length),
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
                      tooltip: l10n.removeItem,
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
              label: Text(l10n.finishShopping),
            ),
          ),
        ],
      ],
    );
  }
}
