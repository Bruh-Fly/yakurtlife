import 'dart:convert';

import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';

String settingsSectionTitle(AppLocalizations l10n, String section) =>
    switch (section) {
      'Account' => l10n.settingsAccount,
      'Profile' => l10n.navProfile,
      'My goals' => l10n.settingsMyGoals,
      'Diary & Water Tracker' => l10n.settingsDiaryWater,
      'Reminders' => l10n.settingsReminders,
      'Units' => l10n.settingsUnits,
      'Food Database Country' => l10n.settingsFoodCountry,
      'Language' => l10n.settingsLanguage,
      'Appearance' => l10n.settingsAppearance,
      'Help & FAQ' => l10n.settingsHelpFaq,
      'About YakurtLife' => l10n.aboutYakurtLife,
      _ => section,
    };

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
          title: Text(title),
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
          title,
          style: destructive ? TextStyle(color: p.error) : null,
        ),
        subtitle: Text(subtitle),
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
          title: Text(title),
          subtitle: Text(subtitle),
        ),
      );
}

class SettingsTextField extends StatelessWidget {
  const SettingsTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    this.suffix,
    this.numeric = false,
    this.onChanged,
  });

  final TextEditingController controller;
  final String label;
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
            labelText: label,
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
    required this.value,
    required this.choices,
    required this.onChanged,
  });

  final String label;
  final String value;
  final Map<String, String> choices;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: DropdownButtonFormField<String>(
          initialValue: choices.containsKey(value) ? value : choices.keys.first,
          decoration: InputDecoration(
            labelText: label,
            filled: true,
            fillColor: context.palette.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
          items: [
            for (final entry in choices.entries)
              DropdownMenuItem(value: entry.key, child: Text(entry.value)),
          ],
          onChanged: (next) {
            if (next != null) {
              onChanged(next);
            }
          },
        ),
      );
}

class SettingsAvatar extends StatefulWidget {
  const SettingsAvatar({super.key, required this.photoUrl});

  final String? photoUrl;

  @override
  State<SettingsAvatar> createState() => _SettingsAvatarState();
}

class _SettingsAvatarState extends State<SettingsAvatar> {
  ImageProvider? _image;

  @override
  void initState() {
    super.initState();
    _image = _decode(widget.photoUrl);
  }

  @override
  void didUpdateWidget(covariant SettingsAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.photoUrl != widget.photoUrl) {
      _image = _decode(widget.photoUrl);
    }
  }

  ImageProvider? _decode(String? photo) {
    if (photo == null || photo.isEmpty) {
      return null;
    }
    if (photo.startsWith('data:image/') && photo.contains(',')) {
      try {
        return MemoryImage(
          base64Decode(photo.substring(photo.indexOf(',') + 1)),
        );
      } catch (_) {
        return null;
      }
    }
    return NetworkImage(photo);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return CircleAvatar(
      radius: 48,
      backgroundColor: p.brandSoft,
      backgroundImage: _image,
      child: _image == null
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
}) async {
  final l10n = context.l10n;
  return await showDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialog, false),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialog, true),
              child: Text(
                l10n.confirm,
                style: TextStyle(
                  color: danger ? context.palette.error : context.palette.brand,
                ),
              ),
            ),
          ],
        ),
      ) ??
      false;
}
