import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/lifestyle_provider.dart';
import '../../services/app_text.dart';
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
  Widget build(BuildContext context) => Column(
        children: [
          Consumer<AppProvider>(
            builder: (context, app, _) => SettingsValueCard(
              title: 'Daily calorie goal',
              value: '${app.calorieGoal} kcal',
              icon: Icons.local_fire_department_outlined,
            ),
          ),
          const SizedBox(height: 10),
          Consumer<LifestyleProvider>(
            builder: (context, life, _) => SettingsValueCard(
              title: 'Water goal',
              value: units == 'metric'
                  ? '${life.waterGoalMl} ml · ${life.waterCupsGoal} cups'
                  : '${(life.waterGoalMl / 29.5735).round()} fl oz',
              icon: Icons.water_drop_outlined,
            ),
          ),
          const SizedBox(height: 18),
          SettingsActionCard(
            title: 'Water goal',
            subtitle: 'Change your daily hydration target',
            icon: Icons.water_drop_rounded,
            onTap: onEditWaterGoal,
          ),
          const SizedBox(height: 10),
          SettingsActionCard(
            title: 'Diary',
            subtitle: 'Meal history and daily nutrition totals',
            icon: Icons.menu_book_rounded,
            onTap: () => Navigator.pop(context),
          ),
        ],
      );
}

class SettingsRemindersSection extends StatelessWidget {
  const SettingsRemindersSection({
    super.key,
    required this.reminders,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
    required this.onToggleAll,
    required this.onToggleMeal,
  });

  final bool reminders;
  final bool breakfast;
  final bool lunch;
  final bool dinner;
  final ValueChanged<bool> onToggleAll;
  final void Function(String mealKey, String prefKey, bool value) onToggleMeal;

  @override
  Widget build(BuildContext context) => Column(
        children: [
          SwitchListTile(
            title: Text(context.tr('Reminders enabled', 'Bật nhắc nhở')),
            subtitle: Text(
              context.tr(
                'Choose the meals you want to remember',
                'Chọn bữa ăn bạn muốn được nhắc',
              ),
            ),
            value: reminders,
            onChanged: onToggleAll,
          ),
          for (final entry in [
            ('Breakfast', breakfast, 'yakurtlife_reminder_breakfast'),
            ('Lunch', lunch, 'yakurtlife_reminder_lunch'),
            ('Dinner', dinner, 'yakurtlife_reminder_dinner'),
          ])
            CheckboxListTile(
              title: Text(context.tr(entry.$1, settingsVietnamese(entry.$1))),
              value: entry.$2,
              onChanged: !reminders
                  ? null
                  : (value) => onToggleMeal(entry.$1, entry.$3, value ?? true),
            ),
          const SettingsInfoCard(
            icon: Icons.notifications_none,
            title: 'Reminder schedule',
            subtitle:
                'Notification scheduling is not enabled in this app build yet.',
          ),
        ],
      );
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
  Widget build(BuildContext context) => RadioGroup<String>(
        groupValue: units,
        onChanged: (value) {
          if (value != null && value != units) {
            onChanged(value);
          }
        },
        child: const Column(
          children: [
            RadioListTile<String>(
              title: Text('Metric · kg, cm, ml'),
              value: 'metric',
            ),
            RadioListTile<String>(
              title: Text('Imperial · lb, in, fl oz'),
              value: 'imperial',
            ),
          ],
        ),
      );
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
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr(
              'Choose the recipe database country used in Discover.',
              'Chọn quốc gia dùng làm nguồn công thức trong mục Khám phá.',
            ),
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
                    title: Text(
                      item == 'Vietnamese'
                          ? context.tr(item, 'Việt Nam')
                          : item,
                    ),
                    value: item,
                  ),
              ],
            ),
          ),
        ],
      );
}

class SettingsLanguageSection extends StatelessWidget {
  const SettingsLanguageSection({super.key});

  @override
  Widget build(BuildContext context) => Consumer<LanguageProvider>(
        builder: (context, language, _) => RadioGroup<String>(
          groupValue: language.code,
          onChanged: (value) {
            if (value != null) {
              language.setLanguage(value);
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

Future<void> showSettingsWaterGoalDialog(
  BuildContext context, {
  required String units,
}) async {
  final life = context.read<LifestyleProvider>();
  final isMetric = units == 'metric';
  final controller = TextEditingController(
    text:
        '${isMetric ? life.waterGoalMl : (life.waterGoalMl / 29.5735).round()}',
  );
  try {
    final value = await showDialog<int>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(
          context.tr(
            isMetric ? 'Water goal (ml)' : 'Water goal (fl oz)',
            isMetric ? 'Mục tiêu nước (ml)' : 'Mục tiêu nước (fl oz)',
          ),
        ),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog),
            child: Text(context.tr('Cancel', 'Hủy')),
          ),
          TextButton(
            onPressed: () =>
                Navigator.pop(dialog, int.tryParse(controller.text)),
            child: Text(context.tr('Save', 'Lưu')),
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
