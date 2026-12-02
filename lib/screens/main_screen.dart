import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import 'pro_screen.dart';
import 'profile_screen.dart';
import 'recipes_screen.dart';
import 'today_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;

  // Lazily instantiate tabs on first visit to avoid eager network calls at startup.
  final List<Widget?> _tabs = <Widget?>[
    const TodayScreen(),
    null,
    null,
    null,
  ];

  Widget _tabAt(int index) {
    final existing = _tabs[index];
    if (existing != null) {
      return existing;
    }
    return const SizedBox.shrink();
  }

  void _selectTab(int index) {
    if (_tabs[index] == null) {
      _tabs[index] = switch (index) {
        0 => const TodayScreen(),
        1 => const RecipesScreen(),
        2 => const ProfileScreen(),
        _ => const ProScreen(),
      };
    }
    setState(() => _index = index);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      backgroundColor: p.background,
      body: IndexedStack(
        index: _index,
        children: [
          for (var i = 0; i < _tabs.length; i++) _tabAt(i),
        ],
      ),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: p.surface,
          indicatorColor: p.brandSoft,
          surfaceTintColor: Colors.transparent,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              color: selected ? p.brand : p.textSecondary,
              fontSize: 12,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return IconThemeData(
              color: selected ? p.brand : p.textSecondary,
              size: 23,
            );
          }),
        ),
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _selectTab,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.bookmark_border),
              selectedIcon: const Icon(Icons.bookmark),
              label: context.l10n.navDiary,
            ),
            NavigationDestination(
              icon: const Icon(Icons.restaurant_menu_outlined),
              selectedIcon: const Icon(Icons.restaurant_menu),
              label: context.l10n.navRecipes,
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline),
              selectedIcon: const Icon(Icons.person),
              label: context.l10n.navProfile,
            ),
            NavigationDestination(
              icon: const Icon(Icons.workspace_premium_outlined),
              selectedIcon: const Icon(Icons.workspace_premium),
              label: context.l10n.navPro,
            ),
          ],
        ),
      ),
    );
  }
}
