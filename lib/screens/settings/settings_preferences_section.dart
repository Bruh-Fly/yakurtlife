import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../../l10n/l10n.dart';
import '../../providers/app_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/lifestyle_provider.dart';
import '../../providers/theme_provider.dart';
import '../../services/reminder_schedule.dart';
import '../../services/reminder_service.dart';
import '../../theme/app_theme.dart';
import 'settings_widgets.dart';

class SettingsDiarySection extends StatelessWidget {
  const SettingsDiarySection({
    super.key,
    required this.units,
    required this.onEditWaterGoal,
  });

  final String units;
  final VoidCallback onEditWaterGoal;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        Consumer<AppProvider>(
          builder: (context, app, _) => SettingsValueCard(
            title: l10n.dailyCalorieGoal,
            value:
                '${L10nHelpers.formatInt(context, app.calorieGoal)} ${l10n.kcal}',
            icon: Icons.local_fire_department_outlined,
          ),
        ),
        const SizedBox(height: 10),
        Consumer<LifestyleProvider>(
          builder: (context, life, _) => SettingsValueCard(
            title: l10n.waterGoal,
            value: units == 'metric'
                ? '${L10nHelpers.formatInt(context, life.waterGoalMl)} ml · ${life.waterCupsGoal} ${l10n.cupsUnit}'
                : '${(life.waterGoalMl / 29.5735).round()} fl oz',
            icon: Icons.water_drop_outlined,
          ),
        ),
        const SizedBox(height: 18),
        SettingsActionCard(
          title: l10n.waterGoal,
          subtitle: l10n.waterGoalSub,
          icon: Icons.water_drop_rounded,
          onTap: onEditWaterGoal,
        ),
        const SizedBox(height: 10),
        SettingsActionCard(
          title: l10n.navDiary,
          subtitle: l10n.diarySub,
          icon: Icons.menu_book_rounded,
          onTap: () => Navigator.pop(context),
        ),
      ],
    );
  }
}

class SettingsRemindersSection extends StatelessWidget {
  const SettingsRemindersSection({
    super.key,
    required this.reminders,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
    required this.permissionStatus,
    required this.onToggleAll,
    required this.onToggleMeal,
  });

  final bool reminders;
  final bool breakfast;
  final bool lunch;
  final bool dinner;
  final ReminderPermissionStatus? permissionStatus;
  final ValueChanged<bool> onToggleAll;
  final void Function(String mealKey, String prefKey, bool value) onToggleMeal;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;
    final denied = permissionStatus == ReminderPermissionStatus.denied;
    final permanent =
        permissionStatus == ReminderPermissionStatus.permanentlyDenied;
    return Column(
      children: [
        SwitchListTile(
          title: Text(l10n.remindersEnabled),
          subtitle: Text(l10n.remindersMealsHint),
          value: reminders,
          onChanged: onToggleAll,
        ),
        if (denied || permanent) ...[
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: p.error.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: p.error.withValues(alpha: 0.35)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  permanent
                      ? l10n.reminderPermissionPermanentlyDenied
                      : l10n.reminderPermissionDenied,
                  style: TextStyle(color: p.textPrimary, fontSize: 13),
                ),
                if (permanent) ...[
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: openAppSettings,
                    icon: const Icon(Icons.settings_outlined, size: 18),
                    label: Text(l10n.openSettingsAction),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
        for (final entry in [
          (
            'Breakfast',
            l10n.breakfast,
            ReminderMealSlot.breakfast,
            breakfast,
          ),
          ('Lunch', l10n.lunch, ReminderMealSlot.lunch, lunch),
          ('Dinner', l10n.dinner, ReminderMealSlot.dinner, dinner),
        ])
          CheckboxListTile(
            title: Text(entry.$2),
            subtitle: Text(l10n.reminderTimeLabel(entry.$3.formattedTime)),
            value: entry.$4,
            onChanged: !reminders
                ? null
                : (value) =>
                    onToggleMeal(entry.$1, entry.$3.prefKey, value ?? true),
          ),
        const SizedBox(height: 8),
        SettingsInfoCard(
          icon: reminders
              ? Icons.notifications_active_outlined
              : Icons.notifications_none,
          title: l10n.reminderSchedule,
          subtitle:
              reminders ? l10n.reminderActiveSummary : l10n.reminderNotEnabled,
        ),
      ],
    );
  }
}

class SettingsUnitsSection extends StatelessWidget {
  const SettingsUnitsSection({
    super.key,
    required this.units,
    required this.onChanged,
  });

  final String units;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return RadioGroup<String>(
      groupValue: units,
      onChanged: (value) {
        if (value != null && value != units) {
          onChanged(value);
        }
      },
      child: Column(
        children: [
          RadioListTile<String>(
            title: Text(l10n.unitsMetric),
            value: 'metric',
          ),
          RadioListTile<String>(
            title: Text(l10n.unitsImperial),
            value: 'imperial',
          ),
        ],
      ),
    );
  }
}

class SettingsCountrySection extends StatelessWidget {
  const SettingsCountrySection({
    super.key,
    required this.country,
    required this.countries,
    required this.onChanged,
  });

  final String country;
  final List<String> countries;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.chooseRecipeCountry,
          style: TextStyle(color: context.palette.textSecondary),
        ),
        const SizedBox(height: 10),
        RadioGroup<String>(
          groupValue: country,
          onChanged: (value) {
            if (value != null) {
              onChanged(value);
            }
          },
          child: Column(
            children: [
              for (final item in countries)
                RadioListTile<String>(
                  title: Text(L10nHelpers.countryName(l10n, item)),
                  value: item,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class SettingsLanguageSection extends StatelessWidget {
  const SettingsLanguageSection({super.key});

  @override
  Widget build(BuildContext context) => Consumer<LanguageProvider>(
        builder: (context, language, _) => RadioGroup<String>(
          groupValue: language.code,
          onChanged: (value) async {
            if (value != null) {
              final reminders = context.read<ReminderService?>();
              await language.setLanguage(value);
              await reminders?.rescheduleIfNeeded(
                languageCode: value,
                force: true,
              );
            }
          },
          child: Column(
            children: [
              for (final option in LanguageProvider.options)
                RadioListTile<String>(
                  title: Text(option.nativeName),
                  subtitle: Text(option.name),
                  value: option.code,
                ),
            ],
          ),
        ),
      );
}

class SettingsAppearanceSection extends StatelessWidget {
  const SettingsAppearanceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Consumer<ThemeProvider>(
      builder: (context, theme, _) => RadioGroup<ThemeMode>(
        groupValue: theme.mode,
        onChanged: (value) {
          if (value != null) {
            theme.setMode(value);
          }
        },
        child: Column(
          children: [
            RadioListTile<ThemeMode>(
              title: Text(l10n.themeSystem),
              secondary: const Icon(Icons.brightness_auto_rounded),
              value: ThemeMode.system,
            ),
            RadioListTile<ThemeMode>(
              title: Text(l10n.themeLight),
              secondary: const Icon(Icons.light_mode_rounded),
              value: ThemeMode.light,
            ),
            RadioListTile<ThemeMode>(
              title: Text(l10n.themeDark),
              secondary: const Icon(Icons.dark_mode_rounded),
              value: ThemeMode.dark,
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> showSettingsWaterGoalDialog(
  BuildContext context, {
  required String units,
}) async {
  final life = context.read<LifestyleProvider>();
  final l10n = context.l10n;
  final isMetric = units == 'metric';
  final controller = TextEditingController(
    text:
        '${isMetric ? life.waterGoalMl : (life.waterGoalMl / 29.5735).round()}',
  );
  try {
    final value = await showDialog<int>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(isMetric ? l10n.waterGoalMl : l10n.waterGoalOz),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () =>
                Navigator.pop(dialog, int.tryParse(controller.text)),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    if (value != null) {
      await life.setWaterGoal(isMetric ? value : (value * 29.5735).round());
    }
  } finally {
    controller.dispose();
  }
}
