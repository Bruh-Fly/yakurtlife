import 'package:flutter/material.dart';

import '../services/app_text.dart';
import '../theme/app_theme.dart';
import 'settings/settings_detail_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const _sections = <(String, String, IconData)>[
    ('Account', 'Tài khoản', Icons.lock_rounded),
    ('Profile', 'Hồ sơ', Icons.account_circle_rounded),
    ('My goals', 'Mục tiêu của tôi', Icons.flag_rounded),
    ('Diary & Water Tracker', 'Nhật ký & nước', Icons.menu_book_rounded),
    ('Reminders', 'Nhắc nhở', Icons.notifications_active_rounded),
    ('Units', 'Đơn vị', Icons.straighten_rounded),
    ('Food Database Country', 'Quốc gia công thức', Icons.public_rounded),
    ('Language', 'Ngôn ngữ', Icons.language_rounded),
    ('Help & FAQ', 'Trợ giúp & FAQ', Icons.help_rounded),
    ('About YakurtLife', 'Về YakurtLife', Icons.info_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(title: Text(context.tr('Settings', 'Cài đặt'))),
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
                leading: Icon(section.$3, color: p.textPrimary, size: 23),
                title: Text(
                  context.tr(section.$1, section.$2),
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
