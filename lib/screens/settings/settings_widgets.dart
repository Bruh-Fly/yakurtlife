import 'dart:convert';

import 'package:flutter/material.dart';

import '../../services/app_text.dart';
import '../../theme/app_theme.dart';

String settingsVietnamese(String text) =>
    const {
      'Account': 'Tài khoản',
      'Profile': 'Hồ sơ',
      'My goals': 'Mục tiêu của tôi',
      'Diary & Water Tracker': 'Nhật ký & nước',
      'Reminders': 'Nhắc nhở',
      'Units': 'Đơn vị',
      'Food Database Country': 'Quốc gia công thức',
      'Language': 'Ngôn ngữ',
      'Help & FAQ': 'Trợ giúp & FAQ',
      'About YakurtLife': 'Về YakurtLife',
      'Breakfast': 'Bữa sáng',
      'Lunch': 'Bữa trưa',
      'Dinner': 'Bữa tối',
      'Metric': 'Hệ mét',
      'Female': 'Nữ',
      'Male': 'Nam',
      'No preference': 'Không yêu cầu',
      'Vegetarian': 'Ăn chay',
      'Vegan': 'Thuần chay',
      'Gluten free': 'Không gluten',
      'Dairy free': 'Không sữa',
    }[text] ??
    text;

class SettingsValueCard extends StatelessWidget {
  const SettingsValueCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.selectable = false,
  });

  final String title;
  final String value;
  final IconData icon;
  final bool selectable;

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          leading: Icon(icon, color: context.palette.brand),
          title: Text(context.tr(title, settingsVietnamese(title))),
          subtitle: selectable ? SelectableText(value) : Text(value),
        ),
      );
}

class SettingsActionCard extends StatelessWidget {
  const SettingsActionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    this.destructive = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Card(
      child: ListTile(
        leading: Icon(icon, color: destructive ? p.error : p.brand),
        title: Text(
          context.tr(title, settingsVietnamese(title)),
          style: destructive ? TextStyle(color: p.error) : null,
        ),
        subtitle: Text(context.tr(subtitle, settingsVietnamese(subtitle))),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}

class SettingsInfoCard extends StatelessWidget {
  const SettingsInfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          leading: Icon(icon, color: context.palette.brand),
          title: Text(context.tr(title, settingsVietnamese(title))),
          subtitle: Text(context.tr(subtitle, settingsVietnamese(subtitle))),
        ),
      );
}

class SettingsTextField extends StatelessWidget {
  const SettingsTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.vi,
    required this.icon,
    this.suffix,
    this.numeric = false,
    this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final String vi;
  final IconData icon;
  final String? suffix;
  final bool numeric;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: TextField(
          controller: controller,
          keyboardType: numeric
              ? const TextInputType.numberWithOptions(decimal: true)
              : TextInputType.text,
          decoration: InputDecoration(
            labelText: context.tr(label, vi),
            prefixIcon: Icon(icon, size: 19),
            suffixText: suffix,
            filled: true,
            fillColor: context.palette.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
          onChanged: onChanged,
        ),
      );
}

class SettingsDropdownField extends StatelessWidget {
  const SettingsDropdownField({
    super.key,
    required this.label,
    required this.vi,
    required this.value,
    required this.choices,
    required this.onChanged,
  });

  final String label;
  final String vi;
  final String value;
  final Map<String, String> choices;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: DropdownButtonFormField<String>(
          initialValue: choices.containsKey(value) ? value : choices.keys.first,
          decoration: InputDecoration(
            labelText: context.tr(label, vi),
            filled: true,
            fillColor: context.palette.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
          items: [
            for (final entry in choices.entries)
              DropdownMenuItem(
                value: entry.key,
                child: Text(
                    context.tr(entry.value, settingsVietnamese(entry.value))),
              ),
          ],
          onChanged: (next) {
            if (next != null) {
              onChanged(next);
            }
          },
        ),
      );
}

class SettingsAvatar extends StatelessWidget {
  const SettingsAvatar({super.key, required this.photoUrl});

  final String? photoUrl;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    ImageProvider? image;
    final photo = photoUrl;
    if (photo != null &&
        photo.startsWith('data:image/') &&
        photo.contains(',')) {
      try {
        image =
            MemoryImage(base64Decode(photo.substring(photo.indexOf(',') + 1)));
      } catch (_) {}
    } else if (photo != null && photo.isNotEmpty) {
      image = NetworkImage(photo);
    }
    return CircleAvatar(
      radius: 48,
      backgroundColor: p.brandSoft,
      backgroundImage: image,
      child: image == null
          ? Icon(Icons.person_rounded, size: 44, color: p.brand)
          : null,
    );
  }
}

Future<bool> showSettingsConfirmDialog(
  BuildContext context,
  String title,
  String message, {
  bool danger = false,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(context.tr(title, settingsVietnamese(title))),
        content: Text(context.tr(message, message)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(context.tr('Cancel', 'Hủy')),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(
              context.tr('Confirm', 'Xác nhận'),
              style: TextStyle(
                color: danger ? context.palette.error : context.palette.brand,
              ),
            ),
          ),
        ],
      ),
    ) ??
    false;
