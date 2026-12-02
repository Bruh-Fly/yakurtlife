import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import 'settings/settings_detail_screen.dart';
import 'settings/settings_widgets.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const _sections = <(String, IconData)>[
    ('Account', Icons.lock_rounded),
    ('Profile', Icons.account_circle_rounded),
    ('My goals', Icons.flag_rounded),
    ('Diary & Water Tracker', Icons.menu_book_rounded),
    ('Reminders', Icons.notifications_active_rounded),
    ('Units', Icons.straighten_rounded),
    ('Food Database Country', Icons.public_rounded),
    ('Language', Icons.language_rounded),
    ('Appearance', Icons.brightness_6_rounded),
    ('Help & FAQ', Icons.help_rounded),
    ('About YakurtLife', Icons.info_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(title: Text(l10n.settings)),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 32),
        itemCount: _sections.length,
        itemBuilder: (context, index) {
          final section = _sections[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: p.surface,
              borderRadius: BorderRadius.circular(18),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
                leading: Icon(section.$2, color: p.textPrimary, size: 23),
                title: Text(
                  settingsSectionTitle(l10n, section.$1),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => Navigator.push<void>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SettingsDetailScreen(section: section.$1),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
